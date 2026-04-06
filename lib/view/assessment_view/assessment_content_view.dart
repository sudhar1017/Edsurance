import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../controller/assessment_controller.dart';
import '../../model_class/assessment_model.dart';
import '../../theme_colors/colors.dart';

class AssessmentContentView extends StatefulWidget {
  final String topic;
  final String moduleName;

  const AssessmentContentView({
    super.key,
    required this.topic,
    required this.moduleName,
  });

  @override
  State<AssessmentContentView> createState() => _AssessmentContentViewState();
}

class _AssessmentContentViewState extends State<AssessmentContentView> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AssessmentController>().clear();
      context.read<AssessmentController>().assessmentContentList(
        widget.topic,
        widget.moduleName,
      );
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.topic),
          leading: BackButton(
            onPressed: () {
              context.pop();
            },
          ),
        ),
        body: Selector<
          AssessmentController,
          ({List<AssessmentModel> assessmentContent, bool isAssessment})
        >(
          selector:
              (BuildContext, value) => (
                assessmentContent: value.assessmentContent,
                isAssessment: value.isAssessment,
              ),
          builder: (BuildContext context, data, Widget? child) {
            return data.assessmentContent.isNotEmpty
                ? GridView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25.0,
                    vertical: 25.0,
                  ),
                  itemCount: data.assessmentContent.length,
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisSpacing: 15.0,
                    mainAxisSpacing: 25.0,
                    crossAxisCount: 1,
                    mainAxisExtent: height * 0.22,
                  ),
                  itemBuilder: (context, index) {
                    var assessmentData = data.assessmentContent[index];
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(
                              alpha: 0.1,
                            ), // Light shadow
                            spreadRadius: 2,
                            blurRadius: 3,
                            offset: Offset(0, 3), // Shadow position
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(
                          top: 10.0,
                          left: 10.0,
                          bottom: 5.0,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              assessmentData.title,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: height * 0.01),
                              child: Text(
                                'Questions : ${assessmentData.question}',
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: height * 0.01),
                              child: Text(
                                'Total Marks : ${assessmentData.totalMarks}',
                              ),
                            ),
                            if (!widget.moduleName.toLowerCase().startsWith(
                              'self',
                            ))
                              Padding(
                                padding: EdgeInsets.only(top: height * 0.01),
                                child: Text(
                                  'Duration : ${assessmentData.duration} minutes',
                                ),
                              ),
                            Selector<AssessmentController, bool>(
                              selector:
                                  (BuildContext, value) => value.isCompleted,
                              builder: (
                                BuildContext context,
                                isCompleted,
                                Widget? child,
                              ) {
                                return isCompleted
                                    ? Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(
                                            top: height * 0.01,
                                            right: 5,
                                          ),
                                          child: Icon(
                                            Icons.check,
                                            color: Colors.green,
                                            size: 35.0,
                                          ),
                                        ),

                                        if (widget.moduleName
                                            .toLowerCase()
                                            .startsWith('self'))
                                          Padding(
                                            padding: EdgeInsets.only(
                                              top: height * 0.01,
                                              right: 6,
                                            ),
                                            child: ElevatedButton(
                                              onPressed: () {
                                                context.push(
                                                  '/quiz/${assessmentData.title}/${assessmentData.id}/${assessmentData.duration}/${assessmentData.description}/${widget.moduleName}/reQuiz',
                                                );
                                              },
                                              style: ElevatedButton.styleFrom(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        10.0,
                                                      ),
                                                ),
                                                minimumSize: Size(
                                                  0,
                                                  height * 0.04,
                                                ),
                                                backgroundColor:
                                                    Themes.themeColor,
                                              ),
                                              child: const Text(
                                                'Re_Test',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ),
                                          ),

                                        Padding(
                                          padding: EdgeInsets.only(
                                            top: height * 0.01,
                                            right: 6,
                                          ),
                                          child: ElevatedButton(
                                            onPressed: () {
                                              context.push(
                                                '/assessmentResult/${assessmentData.id}/${assessmentData.title}',
                                              );
                                            },
                                            style: ElevatedButton.styleFrom(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              minimumSize: Size(
                                                0,
                                                height * 0.04,
                                              ),
                                              backgroundColor:
                                                  Themes.themeColor,
                                            ),
                                            child: const Text(
                                              'Result',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    )
                                    : Padding(
                                      padding: EdgeInsets.only(
                                        top: height * 0.01,
                                        right: 10.0,
                                      ),
                                      child: ElevatedButton(
                                        onPressed: () {
                                          print(assessmentData.id);
                                          context.push(
                                            '/quiz/${assessmentData.title}/${assessmentData.id}/${assessmentData.duration}/${assessmentData.description}/${widget.moduleName}/assessment',
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              10.0,
                                            ),
                                          ),
                                          minimumSize: Size(
                                            width,
                                            height * 0.04,
                                          ),
                                          backgroundColor: Colors.purple[900],
                                        ),
                                        child: Text(
                                          textAlign: TextAlign.center,

                                          'Assessment',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                )
                : data.isAssessment
                ? const Center(child: Text('No Assessment available...'))
                : const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
