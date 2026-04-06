import 'package:edsurance_app/config/api_endpoints.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../controller/topic_controller.dart';
import '../../model_class/topic_list_model.dart';

class AssessmentTopicView extends StatefulWidget {
  final String moduleName;
  final String page;

  const AssessmentTopicView({
    super.key,
    required this.moduleName,
    required this.page,

  });

  @override
  State<AssessmentTopicView> createState() => _AssessmentTopicViewState();
}

class _AssessmentTopicViewState extends State<AssessmentTopicView> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TopicController>().clear();
      context.read<TopicController>().fetchTopicList(
        name: widget.moduleName
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.moduleName),
          leading: BackButton(
            onPressed: () {
              context.pop();
            },
          ),
        ),
        body: Selector<
          TopicController,
          ({List<TopicListModel> topicList, bool isData})
        >(
          selector:
              (BuildContext, value) => (
                topicList: value.topicList,
                isData: value.isData,
              ),
          builder: (BuildContext context, data, Widget? child) {
            return data.topicList.isNotEmpty
                ? Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: GridView.builder(
                    itemCount: data.topicList.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisSpacing: 15.0,
                      crossAxisCount: 3,
                      mainAxisExtent: height * 0.15,
                    ),
                    itemBuilder: (context, index) {
                      var topicListData = data.topicList[index];
                      return GestureDetector(
                        onTap: () {
                          context.push(
                            '/assessmentContent/${topicListData.topicTitle}/${widget.moduleName}',
                          );
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              height: height * 0.08,
                              width: width * 0.3,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.0),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(
                                      alpha: 0.1,
                                    ), // Light shadow
                                    spreadRadius: 1,
                                    blurRadius: 1,
                                    offset: Offset(2, 3), // Shadow position
                                  ),
                                ],
                              ),
                              child: Image.network(
                                '${ApiEndPoints.baseUrl}/${topicListData.thumbNail}',
                                fit: BoxFit.fill,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 4.0),
                              child: Text(
                                topicListData.topicTitle,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                )
                : data.isData
                ? const Center(child: CircularProgressIndicator())
                : const Center(child: Text('No Assessment Available'));
          },
        ),
      ),
    );
  }
}
