import 'package:flutter/foundation.dart';
import '../model_class/assessment_result_model.dart';
import '../model_class/quiz_model.dart';
import '../service_class/assessment_service.dart';

class QuizController extends ChangeNotifier {
  List<QuizModel> _quiz = [];
  List<QuizResultModel> _result = [];
  bool _isResult = false;
  List<QuizModel> get quiz => _quiz;
  List<QuizResultModel> get result => _result;
  bool get isResult => _isResult;

  Future<void> quizList(String id, reQuiz) async {
    try {
      if (reQuiz == 'reQuiz') {
        await AssessmentService.reQuizService(id);
        _quiz = await AssessmentService.quizService(id);
      } else {
        _quiz = await AssessmentService.quizService(id);
      }
      if (_quiz.isNotEmpty) {
        print(_quiz);
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  Future<void> quizResult(int id) async {
    try {
      _result = await AssessmentService.quizResultService(id);
      if (result.isEmpty) {
        print(_result);
        _isResult = true;
      }
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  void clearQuiz() {
    _quiz = [];
    notifyListeners();
  }

  void clearResult() {
    _result = [];
    _isResult = false;
    notifyListeners();
  }
}
