import 'package:flutter/material.dart';
import 'package:flutterbasics/screens/quiz_screen.dart';
import 'package:flutterbasics/screens/quote_screen.dart';
import 'package:flutterbasics/screens/bmi_screen.dart';

void main() {
  runApp(
    MaterialApp(
      home: AppHub(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Pretendard', useMaterial3: true),
    ),
  );
}

class AppHub extends StatelessWidget {
  const AppHub({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Flutter Basics Hub',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            Text(
              '재미있(없)는 세 가지 앱을 모아놓은 허브입니다.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            Text(
              '아래 버튼들을 눌러 앱으로 이동할 수 있어요!',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 180),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(200, 40),
                backgroundColor: Color(0xff7544bd),
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const QuoteScreen()),
                );
              },
              child: Text('명언 모음집 앱으로 이동'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(200, 40),
                backgroundColor: Color(0xff4483bd),
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const BmiScreen()),
                );
              },
              child: Text('BMI 계산기 앱으로 이동'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(200, 40),
                backgroundColor: Color(0xff42bcbd),
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const QuizScreen()),
                );
              },
              child: Text('재밌는 퀴즈 앱으로 이동'),
            ),
          ],
        ),
      ),
    );
  }
}
