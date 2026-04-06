import 'dart:async';

import 'package:edsurance_app/controller/topic_controller.dart';
import 'package:edsurance_app/view/typesof_modules_view/pdf_view/pdf_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../config/api_endpoints.dart';
import '../../core/utils/network_handler.dart';
import '../../theme_colors/colors.dart';

import '../../widgets/allmodule_search_custom.dart';
import '../../widgets/network_lottie.dart';

class EbookView extends StatefulWidget {
  final String page;
  final String name;
  final String type;
  final String? complementary;
  const EbookView({
    super.key,
    required this.name,
    required this.page,
    this.complementary,
    required this.type,
  });

  @override
  State<EbookView> createState() => _EbookViewState();
}

class _EbookViewState extends State<EbookView> {
  final NetworkHandler _networkHandler = NetworkHandler();
  late TextEditingController searchController;
  bool _hasFetchedData = false;
  bool _isConnected = true;
  bool _isLoading = true;
  bool _isSearch = false;

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    _initConnectivity();
    print(widget.name);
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
      complementary: widget.complementary,
      type: widget.type,
    );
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
    final topicData = context.watch<TopicController>().topicList;
    final topic = context.watch<TopicController>();
    final complementaryTopicData =
        context.watch<TopicController>().complementaryTopicList;
    final searchData = context.watch<TopicController>().searchTopicList;
    final isTopic = context.watch<TopicController>().isTopic;
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_outlined),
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
                    : topic.isData
                    ? Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.02,
                        vertical: height * 0.02,
                      ),
                      child:
                          topic.isSearch
                              ? Center(child: Text('No Results found...'))
                              : ListView.builder(
                                itemCount:
                                    isTopic
                                        ? searchData.isEmpty
                                            ? topicData.length
                                            : searchData.length
                                        : complementaryTopicData.length,
                                itemBuilder: (BuildContext context, int index) {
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
                                  return GestureDetector(
                                    onTap: () async {
                                      print(widget.name);

                                      if (data.moduleType.toLowerCase() ==
                                          'url') {
                                        final url = data.ebookUrl;
                                        print(url);
                                        if (await canLaunchUrlString(url)) {
                                          await launchUrlString(
                                            url,
                                            mode:
                                                LaunchMode.externalApplication,
                                          );
                                        } else {
                                          if (!context.mounted) return;
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Could not open the link',
                                              ),
                                            ),
                                          );
                                        }
                                      } else {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (_) => PdfViewerScreen(
                                                  pdfUrl: data.url!,
                                                  pdfName: data.topicTitle,
                                                ),
                                          ),
                                        );
                                      }
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.only(bottom: 10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: Themes.borderColor,
                                        ),
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: 100,
                                            height: 100,
                                            margin: EdgeInsets.only(
                                              left: width * 0.02,
                                              top: height * 0.01,
                                              bottom: height * 0.01,
                                            ),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              image: DecorationImage(
                                                image: NetworkImage(
                                                  '${ApiEndPoints.baseUrl}/${data.image}',
                                                ),
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                12.0,
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    data.topicTitle,
                                                    style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Themes.themeColor,
                                                    ),
                                                  ),
                                                  Text(
                                                    data.description ?? '',
                                                    maxLines: 3,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                    )
                    : Center(child: Text('No books available...')))
                : NetworkError(),
      ),
    );
  }
}
