import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:edsurance_app/controller/quiz_controller.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../controller/assessment_controller.dart';
import '../../service_class/assessment_service.dart';

class QuizView extends StatefulWidget {
  final String title;
  final String id;
  final int duration;
  final String description;
  final String moduleName;
  final String reQuiz;
  const QuizView({
    super.key,
    required this.title,
    required this.id,
    required this.duration,
    required this.description,
    required this.moduleName,
    required this.reQuiz,
  });

  @override
  State<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<QuizView> {
  final CountDownController _controller = CountDownController();
  final ValueNotifier<Color> fillColorNotifier = ValueNotifier<Color>(
    Colors.green,
  );
  Map<String, String> questionResults = {};
  late int _duration;
  int currentIndex = 0;
  int questionNumber = 1;
  late String section;

  @override
  void initState() {
    super.initState();
    _duration = widget.duration * 60;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final quizController = context.read<QuizController>();
      quizController.clearQuiz();

      quizController.quizList(widget.id, widget.reQuiz);
    });
  }

  void _submitQuiz() async {
    try {
      Map<String, String> answers = questionResults.map((key, value) {
        String option = value.split(':').first.trim();
        return MapEntry(key, option);
      });

      print(answers);
      await AssessmentService.submitService(widget.id, answers);
      context.read<AssessmentController>().completed();

      if (!mounted) return;
      context.pop();
    } catch (e) {
      print("Error submitting quiz: $e");
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Submission failed: $e")));
      }
    }
  }

  @override
  void dispose() {
    fillColorNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final quizData = context.watch<QuizController>().quiz;

    return SafeArea(
      child: Scaffold(

        appBar: AppBar(
          title: Text(widget.title),
          leading: BackButton(
            onPressed: () async {
              final shouldLeave = await showDialog<bool>(
                context: context,
                builder:
                    (context) => AlertDialog(
                      backgroundColor: Colors.white,
                      title: const Text('Are you sure?'),
                      content: const Text(
                        'Going back will restart the quiz. Do you want to exit?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(false),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(true),
                          child: const Text('Exit'),
                        ),
                      ],
                    ),
              );

              if (shouldLeave == true) {
                // Go back safely
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go(
                    '/assessmentContent/${widget.title}/${widget.moduleName}',
                  );
                }
              }
            },
          ),
        ),
        body:
            quizData.isNotEmpty
                ? Column(
                  children: [
                    if (!widget.moduleName.toLowerCase().startsWith('self'))
                      ValueListenableBuilder<Color>(
                        valueListenable: fillColorNotifier,
                        builder: (context, color, _) {
                          return CircularCountDownTimer(
                            duration: _duration,
                            initialDuration: 0,
                            controller: _controller,
                            width: width * 0.12,
                            height: height * 0.12,
                            ringColor: Colors.grey[300]!,
                            fillColor: color,
                            backgroundColor: Colors.white,
                            strokeWidth: 8.0,
                            strokeCap: StrokeCap.round,
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            isReverse: true,
                            isReverseAnimation: true,
                            autoStart: true,
                            onComplete: _submitQuiz,
                            onChange: (String timeText) {
                              final parts = timeText.split(":");
                              if (parts.length == 2) {
                                final sec =
                                    int.tryParse(parts[0])! * 60 +
                                    int.tryParse(parts[1])!;
                                if (sec < 60) {
                                  fillColorNotifier.value = Colors.red;
                                } else if (sec < 5 * 60) {
                                  fillColorNotifier.value = Colors.orange;
                                } else {
                                  fillColorNotifier.value = Colors.green;
                                }
                              }
                            },
                          );
                        },
                      ),
                    if (currentIndex == 0)
                      Align(
                        alignment: Alignment.topLeft,
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: 16.0,
                            top:
                                widget.moduleName.toLowerCase().startsWith(
                                      'self',
                                    )
                                    ? height * 0.03
                                    : 0,
                          ),
                          child: Text.rich(
                            TextSpan(
                              children: [
                                const TextSpan(
                                  text: 'Description : ',
                                  style: TextStyle(
                                    fontWeight:
                                        FontWeight
                                            .bold, // Only this part is bold
                                    fontSize: 16,
                                  ),
                                ),
                                TextSpan(
                                  text: widget.description,
                                  style: TextStyle(fontSize: 15),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    const Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(left: 16.0, top: 15.0),
                        child: Text(
                          'Questions :',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${questionNumber}. ${quizData[currentIndex].Question}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ...quizData[currentIndex].options.map((option) {
                            final id = quizData[currentIndex].id.toString();
                            final data = quizData[currentIndex].options;
                            final index = data.indexOf(option);
                            switch (index) {
                              case 0:
                                section = 'a: $option';
                                break;
                              case 1:
                                section = 'b: $option';
                                break;
                              case 2:
                                section = 'c: $option';
                                break;
                              case 3:
                                section = 'd: $option';
                                break;
                            }

                            return ListTile(
                              title: Text(section),
                              leading: Radio<String>(
                                value: section,
                                groupValue: questionResults['question_$id'],
                                onChanged: (value) {
                                  setState(() {
                                    questionResults['question_$id'] = value!;
                                    print(questionResults);
                                  });
                                },
                              ),
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (currentIndex > 0)
                          Padding(
                            padding: EdgeInsets.only(left: width * 0.08),
                            child: ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  currentIndex--;
                                  questionNumber--;
                                });
                              },
                              child: const Text('Previous'),
                            ),
                          ),
                        if (currentIndex < quizData.length - 1)
                          Padding(
                            padding: EdgeInsets.only(
                              left: width * 0.08,
                              right: width * 0.08,
                            ),
                            child: ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  print(quizData.length);
                                  currentIndex++;
                                  questionNumber++;
                                });
                              },
                              child: const Text('Next'),
                            ),
                          ),
                      ],
                    ),
                    if (quizData.length == currentIndex + 1)
                      Padding(
                        padding: EdgeInsets.only(
                          top: height * 0.02,
                          bottom: height * 0.02,
                          right: width * 0.08,
                          left: width * 0.08,
                        ),
                        child: ElevatedButton(
                          onPressed: _submitQuiz,
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            minimumSize: Size(width, height * 0.05),
                            backgroundColor: Colors.purple[900],
                          ),
                          child: const Text(
                            'Submit',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                  ],
                )
                : const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
