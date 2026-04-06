import 'package:edsurance_app/theme_colors/colors.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../config/api_endpoints.dart';
import '../../controller/topic_controller.dart';
import '../../core/utils/network_handler.dart';
import '../../widgets/allmodule_search_custom.dart';
import '../../widgets/network_lottie.dart';

class ArtOfParentingView extends StatefulWidget {
  final String name;
  final String page;
  final String type;
  final String? complementary;
  const ArtOfParentingView({
    super.key,
    required this.page,
    required this.name,
    this.complementary, required this.type,
  });

  @override
  State<ArtOfParentingView> createState() => _ArtOfParentingViewState();
}

class _ArtOfParentingViewState extends State<ArtOfParentingView> {
  int? videoIndex;
  late final WebViewController webViewController;
  bool isPlaying = false;
  late String title;
  String description = 'Every content is useful for you.';
  bool shouldAutoplayAfterLoad = false;
  final NetworkHandler _networkHandler = NetworkHandler();
  bool _hasFetchedData = false;
  bool _isConnected = true;
  bool _isLoading = true;
  bool _isSearch = false;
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

  @override
  void initState() {
    title = widget.name;
    _initConnectivity();

    super.initState();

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
    await controller.fetchTopicList(
      name: widget.name,
      type: widget.type,
      complementary: widget.complementary,
    );
    setState(() {
      _hasFetchedData = true;
      _isLoading = false;
    });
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
  void dispose() {
    _networkHandler.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final topicData = context.watch<TopicController>().topicList;
    final topic = context.watch<TopicController>();
    final complementaryTopicData =
        context.watch<TopicController>().complementaryTopicList;
    final searchData = context.watch<TopicController>().searchTopicList;
    final isTopic = context.watch<TopicController>().isTopic;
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
            if (widget.complementary == null)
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
        ),
        body:
            _isConnected
                ? (_isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.02,
                        vertical: width * 0.02,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          videoIndex == null
                              ? Container(
                                height: height * 0.25,
                                width: width,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.0),
                                  image: DecorationImage(
                                    image: AssetImage(
                                      'assets/images/edsurance2.png',
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              )
                              : Container(
                                margin: EdgeInsets.only(top: 10),
                                height: height * 0.25,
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
                                  topic.isSearch
                                      ? Center(
                                        child: Text('No Results found...'),
                                      )
                                      : ListView.builder(
                                        itemCount:
                                            isTopic
                                                ? searchData.isEmpty
                                                    ? topicData.length
                                                    : searchData.length
                                                : complementaryTopicData.length,
                                        shrinkWrap: true,
                                        itemBuilder: (
                                          BuildContext context,
                                          int index,
                                        ) {
                                          late var data;
                                          if (isTopic) {
                                            data =
                                                searchData.isEmpty
                                                    ? topicData[index]
                                                    : searchData[index]; // Already TopicListModel
                                          } else {
                                            data =
                                                complementaryTopicData[index]; // Already ComplementaryTopicModel
                                          }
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
                                                      true;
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
                                                      Uri.parse(
                                                        isTopic
                                                            ? data.videoUrl!
                                                            : data.url,
                                                      ),
                                                    );
                                              } else {
                                                togglePlayback(isPlaying);
                                              }
                                            },
                                            child: Container(
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 10,
                                                  ),
                                              padding: EdgeInsets.symmetric(
                                                vertical: height * 0.01,
                                              ),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                border: Border.all(
                                                  color: Themes.borderColor,
                                                ),
                                              ),
                                              child: Center(
                                                // Center everything vertically
                                                child: ListTile(
                                                  contentPadding:
                                                      EdgeInsets.symmetric(
                                                        horizontal: 10,
                                                      ),
                                                  leading:
                                                      isTopic
                                                          ? data.url == null
                                                              ? ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      10.0,
                                                                    ),
                                                                child: Image.asset(
                                                                  'assets/images/edsurance2.png',
                                                                  alignment:
                                                                      Alignment
                                                                          .center,
                                                                ),
                                                              )
                                                              : ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      10.0,
                                                                    ),
                                                                child: Image.network(
                                                                  '${ApiEndPoints.baseUrl}/${data.url}',
                                                                  alignment:
                                                                      Alignment
                                                                          .center,
                                                                ),
                                                              )
                                                          : data.image == null
                                                          ? ClipRRect(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  10.0,
                                                                ),
                                                            child: Image.asset(
                                                              'assets/images/edsurance2.png',
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                            ),
                                                          )
                                                          : ClipRRect(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  10.0,
                                                                ),
                                                            child: Image.network(
                                                              '${ApiEndPoints.baseUrl}/${data.image}',

                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                            ),
                                                          ),
                                                  title: Text(
                                                    data.topicTitle,
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  subtitle: Text(
                                                    data.shortDescription,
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
