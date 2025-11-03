import 'dart:io';

class Question {
  String que;
  List<String> options;
  int correct;

  Question(this.que, this.options, this.correct);

  void ask() {
    print(que);
    for (int i = 0; i < options.length; i++) {
      print('${i + 1}. ${options[i]}');
    }
    stdout.write('Your answer: ');
    int? answer = int.tryParse(stdin.readLineSync() ?? '');
    if (answer == correct + 1) {
      print('Correct!\n');
      Quiz.score++;
    } else {
      print('Wrong!\n');
    }
  }
}

class Quiz {
  static int score = 0;

  void start(List<Question> questions) {
    for (var q in questions) {
      q.ask();
    }
    print('Final Score: $score/${questions.length}');
  }
}

void main() {
  List<Question> questions = [
    Question('Capital of Italy?', ['Paris', 'Rome', 'Berlin', 'Madrid'], 1),
    Question('2 + 2 = ?', ['3', '4', '5', '6'], 1),
    Question('Color of the sky?', ['Green', 'Blue', 'Red', 'Yellow'], 1),
  ];

  Quiz quiz = Quiz();
  quiz.start(questions);
}
