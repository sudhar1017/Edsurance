import 'package:edsurance_app/controller/quiz_controller.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class AssessmentResultView extends StatefulWidget {
  final int id;
  final String topic;
  const AssessmentResultView({
    super.key,
    required this.id,
    required this.topic,
  });

  @override
  State<AssessmentResultView> createState() => _AssessmentResultViewState();
}

class _AssessmentResultViewState extends State<AssessmentResultView> {
  List<String> _gradeContent = [
    'You have performed excellently in this assessment.',
    'There is room for improvement. Review the material and try again.',
    'You didn’t pass this time, but keep practicing and you will improve!',
  ];
  List<String> _congrats = [
    'Congratulations! ',
    'Good effort! ',
    'Don’t be discouraged! ',
  ];
  late String _basedOnGrade;
  late String _basedOnResult;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<QuizController>().clearResult();
      context.read<QuizController>().quizResult(widget.id);
    });
    super.initState();
  }

  Color _color(String grade) {
    switch (grade) {
      case 'A' || 'A+':
        _basedOnResult = _congrats[0];
        _basedOnGrade = _gradeContent[0];

        return Colors.green;
      case 'D':
        _basedOnResult = _congrats[1];
        _basedOnGrade = _gradeContent[1];

        return Colors.deepOrange;

      default:
        _basedOnResult = _congrats[2];
        _basedOnGrade = _gradeContent[2];

        return Colors.red;
    }
  }

  Color _bgColor(String grade) {
    switch (grade) {
      case 'A' || 'A+':
        return Color(0xFFE8F5E9);
      case 'D':
        return Color(0xFFFFF3E0);

      default:
        return Color(0xFFFFEBEE);
    }
  }

  @override
  Widget build(BuildContext context) {
    final resultData = context.watch<QuizController>();
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('Assessment Result'),
          leading: BackButton(
            onPressed: () {
              context.pop();
            },
          ),
        ),
        body:
            resultData.result.isNotEmpty
                ? Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 20.0,
                  ),
                  child: Column(
                    children: [
                      // Score Box
                      Text(
                        widget.topic,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 30),
                        margin: EdgeInsets.only(top: 10),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF4E00C2), Color(0xFF9C27B0)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          children: [
                            Text(
                              '${resultData.result[0].percentage}%',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Your Score',
                              style: TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              '${resultData.result[0].marksScored} out of ${resultData.result[0].total_marks} marks',
                              style: TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Score Stats
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _StatCard(
                            label: "Marks Scored",
                            value: resultData.result[0].marksScored.toString(),
                            bgColor: Color(0xFFE8F5E9),
                            textColor: Colors.green,
                          ),
                          _StatCard(
                            label: "Marks Lost",
                            value: resultData.result[0].marksLost.toString(),
                            bgColor: Color(0xFFFFEBEE),
                            textColor: Colors.red,
                          ),
                          _StatCard(
                            label: "Total Questions",
                            value:
                                resultData.result[0].totalQuestions.toString(),
                            bgColor: Color(0xFFE3F2FD),
                            textColor: Colors.blue,
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // Grade Card
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: _color(resultData.result[0].grade),
                          ),
                          borderRadius: BorderRadius.circular(10),
                          color: _bgColor(resultData.result[0].grade),
                        ),
                        child: Column(
                          children: [
                            Text(
                              "Grade: ${resultData.result[0].grade}",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: _color(resultData.result[0].grade),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              resultData.result[0].status.toString(),
                              style: TextStyle(
                                color: _color(resultData.result[0].grade),
                              ),
                            ),
                          ],
                        ),
                      ),

                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 30),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _bgColor(resultData.result[0].grade),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: _basedOnResult,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: _color(resultData.result[0].grade),
                                  fontSize: 14,
                                ),
                              ),
                              TextSpan(
                                text: _basedOnGrade,
                                style: TextStyle(
                                  color: _color(resultData.result[0].grade),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                )
                : resultData.isResult
                ? const Center(child: Text('No Results...'))
                : const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color bgColor;
  final Color textColor;

  const _StatCard({
    required this.label,
    required this.value,
    required this.bgColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: textColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black87, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
