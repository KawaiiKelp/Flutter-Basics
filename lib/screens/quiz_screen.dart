import 'package:flutter/material.dart';

class QuizQuestion {
  String question; // 문제 내용
  List<String> options; // 보기 4개
  int correctAnswerIndex; // 정답 인덱스 번호

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<QuizQuestion> quizList = [
    QuizQuestion(
      question: '플러터(Flutter)를 만든 회사는 어디일까요?',
      options: ['애플', '마이크로소프트', '구글', '삼성'],
      correctAnswerIndex: 2,
    ), // '구글'은 리스트의 3번째에 있으니 인덱스는 2가 됨)
    QuizQuestion(
      question: '플러터에서 쓸 수 있는 아이콘 세트의 이름은 뭘까요?',
      options: ['머티리얼 디자인', '머티리얼 심볼', '머리티얼 아이콘', '머티리얼 아이콘'],
      correctAnswerIndex: 3,
    ),
    QuizQuestion(
      question: '이 퀴즈는 어떤 LLM의 도움으로 만들어졌을까요?',
      options: ['Gemini 3.1', 'ChatGPT 5.3', 'Grok 4.1', 'Sonnet 4.6'],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      question: 'Flutter는 어떤 프로그래밍 언어를 사용할까요?',
      options: ['Java', 'Python', 'Dart', 'C++'],
      correctAnswerIndex: 2, // 정답은 Dart (0, 1, 2번째)
    ),
  ];

  // 현재 몇 번째 문제인지 기억하는 변수 (처음엔 0번부터)
  int currentQuestionIndex = 0;

  // 점수
  int score = 0;

  void checkAnswer(int selectedIndex) {
    QuizQuestion currentQuestion = quizList[currentQuestionIndex];
    if (selectedIndex == currentQuestion.correctAnswerIndex) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('정답입니다!'),
          duration: Duration(milliseconds: 500),
          backgroundColor: Color(0xff42bcbd),
        ),
      );
      score++;
    } else {
      String correctAnswerText =
      currentQuestion.options[currentQuestion.correctAnswerIndex];

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('틀렸습니다! 정답은 ${correctAnswerText}입니다.'),
          duration: Duration(milliseconds: 500),
          backgroundColor: Color(0xffbd4242),
        ),
      );
    }
    Future.delayed(Duration(milliseconds: 1000), () {
      setState(() {
        // 마지막 문제인가?
        if (currentQuestionIndex < quizList.length - 1) {
          currentQuestionIndex++;
        } else {
          showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) {
                return AlertDialog(
                  title: Text('퀴즈 종료!'),
                  content: Text(
                      '모든 문제를 풀었습니다! 수고하셨습니다.\n당신의 점수는 $score / ${quizList
                          .length} 점입니다!'),
                  actions: [
                    TextButton(onPressed: () {
                      Navigator.pop(context);

                      setState(() {
                        currentQuestionIndex = 0;
                        score = 0;
                      });
                    },
                        child: Text('다시 풀기')),
                    TextButton(onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    }, child: Text('앱 허브로 나가기'))
                  ],
                );
              }
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [Icon(Icons.quiz), SizedBox(width: 8), Text('재밌는 퀴즈')],
        ),
        centerTitle: true,
        backgroundColor: Color(0xff42bcbd),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 리스트에서 현재 번호에 해당하는 문제를 가져옴
            Text(
              quizList[currentQuestionIndex].question,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 40),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff42bcbd),
                foregroundColor: Colors.white
              ),
              onPressed: () {
                checkAnswer(0);
              },
              child: Text(quizList[currentQuestionIndex].options[0]),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff42bcbd),
                  foregroundColor: Colors.white
              ),
              onPressed: () {
                checkAnswer(1);
              },
              child: Text(quizList[currentQuestionIndex].options[1]),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff42bcbd),
                  foregroundColor: Colors.white
              ),
              onPressed: () {
                checkAnswer(2);
              },
              child: Text(quizList[currentQuestionIndex].options[2]),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff42bcbd),
                  foregroundColor: Colors.white
              ),
              onPressed: () {
                checkAnswer(3);
              },
              child: Text(quizList[currentQuestionIndex].options[3]),
            ),
          ],
        ),
      ),
    );
  }
}
