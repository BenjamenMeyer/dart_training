import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class GamePageProvider extends ChangeNotifier {
  final Dio _dio = Dio();
  final int _maxQuestions = 10;
  final String _questionType = "boolean";
  //final String _questionDifficulty = "easy";
  final String _questionCategory = "";

  List? questionData;
  int _currentQuestionCount = 0;
  int _correctCount = 0;
  int _incorrectCount = 0;

  BuildContext context;
  int totalRounds;
  String difficulty;
  GamePageProvider(
    {
      required this.context,
      required this.totalRounds,
      required this.difficulty,
    }
  ) {
    _dio.options.baseUrl = 'https://opentdb.com/api.php';
    _getQuestionsFromAPI();
  }

  Future<void> _getQuestionsFromAPI() async {
    print("Sending API request");
    var path = "";
    var _response = await _dio.get(
      "",
      queryParameters: {
        "amount": _maxQuestions,
        "type": _questionType,
        "difficulty": difficulty,
        // category
        // encoding
      },
      options: Options(
        headers: {
          HttpHeaders.acceptHeader: "application/json",
        },
      ),
    );
    print("Received API Response");
    var responseData = _response.data;
    questionData =   responseData["results"];
    notifyListeners();
  }

  String getCurrentQuestionText() {
    return questionData![_currentQuestionCount]["question"];
  }

  int getCurrentRound() {
    return _incorrectCount + _correctCount;
  }

  Future<void> _nextQuestion() async {
    int qLen = 0;
    if (questionData != null) {
      qLen = questionData!.length - 1;
    }
    // print("QLength: $qLen  Current: $_currentQuestionCount");
    if (_currentQuestionCount >= qLen) {
      _currentQuestionCount = 0;
      await _getQuestionsFromAPI();
    } else {
      _currentQuestionCount++;
    }
    // print("New Position: $_currentQuestionCount");
  }

  void answerQuestion(String _answer) async {
    String correctAnswer = questionData![_currentQuestionCount]["correct_answer"];
    bool isCorrect = correctAnswer == _answer;
    isCorrect ? _correctCount++ : _incorrectCount++;
    // print("$_answer is ${isCorrect.toString()} --   ${correctAnswer}");
    showDialog(
      context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            backgroundColor: isCorrect ? Colors.green : Colors.red,
            title: Icon(
              isCorrect ? Icons.check_circle : Icons.cancel_sharp,
              color: Colors.white,
            ),
          );
        },
    );
    print("Correct: $_correctCount -- Incorrect: $_incorrectCount");
    await Future.delayed(
      Duration(seconds: 1),
    );
    Navigator.pop(context);
    await _nextQuestion();
    int sumAnswer = _correctCount + _incorrectCount;
    print("Total Games: $sumAnswer");
    if (sumAnswer >= totalRounds) {
      print("Game over");
      endGame();
    }
    notifyListeners();
  }

  void endGame() async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.blue,
          title: Text(
            "End Game!",
            style: TextStyle(
              fontSize: 25,
              color: Colors.white,
            ),
          ),
          content: Column(
            children: [
              const Text("Score"),
              Text("Correct: $_correctCount"),
              Text("Incorrect: $_incorrectCount"),
            ],
          ),
        );
      },
    );
    Future.delayed(
      const Duration(seconds: 15),
    );
    Navigator.pop(context);
    Navigator.pop(context);
  }
}