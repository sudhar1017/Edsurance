import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../config/api_endpoints.dart';
import '../../controller/topic_controller.dart';
import '../../core/utils/network_handler.dart';
import '../../dio_image_download/image_download.dart';
import '../../widgets/network_lottie.dart';

class MotivationalQuotes extends StatefulWidget {
  final String page;
  final String name;
  final String type;
  const MotivationalQuotes({super.key, required this.page, required this.name, required this.type});

  @override
  State<MotivationalQuotes> createState() => _MotivationalQuotesState();
}

class _MotivationalQuotesState extends State<MotivationalQuotes> {
  final NetworkHandler _networkHandler = NetworkHandler();
  bool _hasFetchedData = false;
  bool _isConnected = true;
  bool _isLoading = true;
  @override
  void initState() {
    _initConnectivity();

    super.initState();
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
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final topicData = context.watch<TopicController>();
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              context.pop();
            },
            icon: Icon(Icons.arrow_back_outlined),
          ),
          title: Text(widget.name, maxLines: 2, textAlign: TextAlign.center),
        ),
        body:
            _isConnected
                ? (_isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : topicData.isData
                    ? ListView.builder(
                      itemCount: topicData.topicList.length,
                      itemBuilder: (BuildContext context, int index) {
                        var data = topicData.topicList[index];
                        return Container(
                          margin: EdgeInsets.symmetric(
                            vertical: height * 0.015,
                            horizontal: width * 0.04,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(50),
                                spreadRadius: 1,
                                blurRadius: 5,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Column(
                              mainAxisSize:
                                  MainAxisSize.min, // ✅ shrink-wraps the Column
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder:
                                          (_) => Dialog(
                                            backgroundColor: Colors.transparent,
                                            insetPadding: EdgeInsets.zero,
                                            child: GestureDetector(
                                              onTap:
                                                  () => Navigator.pop(context),
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: width * 0.04,
                                                ),
                                                child: InteractiveViewer(
                                                  child: Center(
                                                    child: Image.network(
                                                      '${ApiEndPoints.baseUrl}/${data.url}',
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                    );
                                  },
                                  child: Container(
                                    height: height * 0.24, // ✅ this is fine
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      image: DecorationImage(
                                        image: NetworkImage(
                                          '${ApiEndPoints.baseUrl}/${data.url}',
                                        ),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: height * 0.009),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        data.topicTitle,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        saveImageFromUrl(
                                          '${ApiEndPoints.baseUrl}/${data.url}',
                                          context,
                                        );
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          left: 8.0,
                                        ),
                                        child: Icon(Icons.download),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    )
                    : const Center(child: Text('No Posters available...')))
                : NetworkError(),
      ),
    );
  }
}
