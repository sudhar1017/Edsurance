import 'package:edsurance_app/config/api_endpoints.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../controller/topic_controller.dart';
import '../../core/utils/network_handler.dart';
import '../../theme_colors/colors.dart';

import '../../widgets/allmodule_search_custom.dart';
import '../../widgets/network_lottie.dart';

class PowerTalksScreen extends StatefulWidget {
  final String page;
  final String name;
  final String type;
  const PowerTalksScreen({
    super.key,
    required this.page,
    required this.name,
    required this.type,
  });

  @override
  State<PowerTalksScreen> createState() => _PowerTalksScreenState();
}

class _PowerTalksScreenState extends State<PowerTalksScreen> {
  int? videoIndex;

  late final WebViewController webViewController;
  bool shouldAutoplayAfterLoad = false;
  bool isPlaying = false;
  final NetworkHandler _networkHandler = NetworkHandler();
  bool _hasFetchedData = false;
  bool _isConnected = true;
  bool _isLoading = true;
  bool _isSearch = false;
  String title = 'Unlock Powerful Insights in Minutes';
  String description = 'Short, impactful talks to inspire your journey.';
  bool _expanded = false;
  bool _isOverflowing = false;
  String _trimmedText = '';

  void _checkTextOverflow() {
    final boxWidth = MediaQuery.of(context).size.width - 32; // Adjust if padded
    final defaultStyle = const TextStyle(fontSize: 14);
    final linkText = ' See more';
    final span = TextSpan(text: description, style: defaultStyle);
    final tp = TextPainter(
      text: span,
      textDirection: TextDirection.ltr,
      maxLines: 3,
    )..layout(maxWidth: boxWidth); // Use adjusted width

    if (tp.didExceedMaxLines) {
      setState(() {
        _isOverflowing = true;
        _trimmedText = _getTrimmedText(
          description,
          defaultStyle,
          boxWidth,
          3,
          linkText,
        );
        print('overflow: $_isOverflowing, trimmed: $_trimmedText');
      });
    } else {
      setState(() {
        _isOverflowing = false;
        _trimmedText = '';
      });
    }
  }

  String _getTrimmedText(
    String text,
    TextStyle style,
    double maxWidth,
    int maxLines,
    String linkText,
  ) {
    final tp = TextPainter(textDirection: TextDirection.ltr);
    String result = text;

    for (int i = text.length - 1; i > 0; i--) {
      final currentText = text.substring(0, i).trim() + '...';
      tp.text = TextSpan(text: currentText + linkText, style: style);
      tp.layout(maxWidth: maxWidth);
      if (tp.computeLineMetrics().length <= maxLines) {
        result = currentText;
        break;
      }
    }

    return result;
  }

  Icon _iconForIndex(int index) {
    if (videoIndex == index) {
      return isPlaying
          ? Icon(Icons.pause_circle_outline)
          : Icon(Icons.play_circle_outline);
    }
    return Icon(Icons.play_circle_outline);
  }

  void togglePlayback(bool isCurrentlyPlaying) async {
    if (isCurrentlyPlaying) {
      await webViewController.runJavaScript(
        '''document.querySelector("video")?.pause();''',
      );
    } else {
      await webViewController.runJavaScript(
        '''document.querySelector("video")?.play();''',
      );
    }

    setState(() {
      isPlaying = !isCurrentlyPlaying;
    });
  }

  @override
  void initState() {
    super.initState();
    _initConnectivity();

    webViewController =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..addJavaScriptChannel(
            'VideoEvents',
            onMessageReceived: (JavaScriptMessage message) {
              if (message.message == 'playing') {
                setState(() {
                  isPlaying = true;
                });
              } else if (message.message == 'paused') {
                setState(() {
                  isPlaying = false;
                });
              }
            },
          )
          ..setNavigationDelegate(
            NavigationDelegate(
              onPageFinished: (url) async {
                if (shouldAutoplayAfterLoad) {
                  await webViewController.runJavaScript('''
            setTimeout(() => {
              const video = document.querySelector("video");
              if (video) {
                video.muted = true;
                video.autoplay = true;
                video.play().catch(err => console.log("Autoplay failed", err));
              }
            }, 500);
          ''');
                  setState(() {
                    isPlaying = true;
                    shouldAutoplayAfterLoad = false;
                  });
                }

                // 👇 Inject JS listeners to detect user interaction
                await webViewController.runJavaScript('''
          const video = document.querySelector("video");
          if (video) {
            video.addEventListener("play", () => {
              VideoEvents.postMessage("playing");
            });
            video.addEventListener("pause", () => {
              VideoEvents.postMessage("paused");
            });
          }
        ''');
              },
            ),
          );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _checkTextOverflow();
  }

  void _initConnectivity() async {
    _isConnected = await _networkHandler.checkInitialConnection();
    if (_isConnected) {
      await _fetchData();
    } else {
      setState(() {
        _isConnected = false;
      });
    }

    _networkHandler.listenToConnectivity(
      onConnected: () async {
        if (!_hasFetchedData) {
          setState(() {
            _isConnected = true;
            _isLoading = true;
          });
          await _fetchData();
        }
      },
      shouldFetch: !_hasFetchedData,
    );
  }

  Future<void> _fetchData() async {
    final controller = context.read<TopicController>();
    await controller.fetchTopicList(name: widget.name, type: widget.type);
    setState(() {
      _hasFetchedData = true;
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _networkHandler.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final topicData = context.watch<TopicController>();
    final titleStyle = const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
    );
    final descriptionStyle = Theme.of(context).textTheme.bodyMedium;
    final linkStyle = const TextStyle(color: Colors.blue);

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () async {
              await webViewController.runJavaScript(
                '''document.querySelector("video")?.pause();''',
              );
              context.pop();
            },
            icon: Icon(Icons.arrow_back_outlined),
          ),
          title:
              _isSearch
                  ? AllModuleSearch(
                    text: 'Search...',
                    onChanged: (value) async {
                      if (value.isNotEmpty) {
                        context.read<TopicController>().searchTopic(value);
                      } else {
                        context.read<TopicController>().searchClear();
                      }
                    },
                  )
                  : Text(
                    widget.name,
                    style: const TextStyle(color: Colors.white),
                  ),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: width * 0.02),
              child: IconButton(
                onPressed: () {
                  if (_isSearch) {
                    context.read<TopicController>().searchClear();
                  }
                  setState(() {
                    _isSearch = !_isSearch;
                  });
                },
                icon: Icon(
                  _isSearch ? Icons.close : Icons.search,
                  color: Colors.white,
                ),
              ),
            ),
          ],
          centerTitle: true,
          backgroundColor: Themes.themeColor,
        ),
        body:
            _isConnected
                ? (_isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Banner
                          videoIndex == null
                              ? Container(
                                height: height * 0.2,
                                width: width,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF9C27B0),
                                      Color(0xFF673AB7),
                                    ], // Purple gradient
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Row(
                                  children: [
                                    // LEFT SIDE: Text content
                                    Expanded(
                                      flex: 2,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "Unlock Powerful Insights\nin Minutes",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: width * 0.045,
                                              fontWeight: FontWeight.bold,
                                              height: 1.3,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            "Short, impactful talks to inspire\nyour journey.",
                                            style: TextStyle(
                                              color: Colors.white70,
                                              fontSize: width * 0.032,
                                              height: 1.4,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // RIGHT SIDE: Illustration
                                    Expanded(
                                      flex: 1,
                                      child: Align(
                                        alignment: Alignment.bottomRight,
                                        child: SvgPicture.asset(
                                          'assets/icons/25_Power_talk.svg', // Replace with your actual asset
                                          height: height * 0.2,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                              : Container(
                                margin: EdgeInsets.only(top: 10),
                                height: height * 0.2,
                                width: width,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15.0),
                                ),
                                clipBehavior: Clip.hardEdge,
                                child: WebViewWidget(
                                  controller: webViewController,
                                ),
                              ),

                          Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(title, style: titleStyle),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 5.0),
                            child:
                                _isOverflowing
                                    ? RichText(
                                      text: TextSpan(
                                        style: descriptionStyle,
                                        children: [
                                          TextSpan(
                                            text:
                                                _expanded
                                                    ? description
                                                    : (_trimmedText.isNotEmpty
                                                        ? _trimmedText
                                                        : description),
                                          ),
                                          TextSpan(
                                            text:
                                                _expanded
                                                    ? ' See less'
                                                    : ' See more',
                                            style: linkStyle,
                                            recognizer:
                                                TapGestureRecognizer()
                                                  ..onTap = () {
                                                    setState(() {
                                                      _expanded = !_expanded;
                                                    });
                                                  },
                                          ),
                                        ],
                                      ),
                                    )
                                    : Text(
                                      description,
                                      style: descriptionStyle,
                                    ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 15.0),
                              child:
                                  topicData.isSearch
                                      ? Center(
                                        child: Text('No Results found...'),
                                      )
                                      : ListView.builder(
                                        itemCount:
                                            topicData.searchTopicList.isEmpty
                                                ? topicData.topicList.length
                                                : topicData
                                                    .searchTopicList
                                                    .length,
                                        shrinkWrap: true,
                                        itemBuilder: (
                                          BuildContext context,
                                          int index,
                                        ) {
                                          var data =
                                              topicData.searchTopicList.isEmpty
                                                  ? topicData.topicList[index]
                                                  : topicData
                                                      .searchTopicList[index];
                                          return InkWell(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            onTap: () async {
                                              if (videoIndex != index) {
                                                setState(() {
                                                  videoIndex = index;
                                                  isPlaying = true;
                                                  title = data.topicTitle;

                                                  shouldAutoplayAfterLoad =
                                                      true; // Trigger autoplay once loaded
                                                });
                                                await Future.delayed(
                                                  Duration(milliseconds: 2),
                                                );
                                                _expanded = false;
                                                _isOverflowing = false;
                                                _trimmedText = '';
                                                description =
                                                    data.description ?? 'N/A';
                                                _checkTextOverflow();

                                                await webViewController
                                                    .loadRequest(
                                                      Uri.parse(data.videoUrl!),
                                                    );
                                              } else {
                                                togglePlayback(isPlaying);
                                              }
                                            },
                                            child: Container(
                                              margin: EdgeInsets.only(
                                                bottom: height * 0.01,
                                              ),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                border: Border.all(
                                                  color: Themes.borderColor,
                                                ),
                                              ),
                                              child: Center(
                                                child: ListTile(
                                                  leading: Image.network(
                                                    '${ApiEndPoints.baseUrl}/${data.image}',
                                                    height: height * 0.08,
                                                    width: width * 0.2,
                                                    fit: BoxFit.fill,
                                                  ),
                                                  title: Text(
                                                    data.topicTitle,
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  subtitle: Text(
                                                    data.shortDescription!,
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                  trailing: _iconForIndex(
                                                    index,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                            ),
                          ),
                        ],
                      ),
                    ))
                : NetworkError(),
      ),
    );
  }
}
