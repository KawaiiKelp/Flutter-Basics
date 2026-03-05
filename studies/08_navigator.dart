import 'package:flutter/material.dart';
import 'package:flutterbasics/models/gradient_text.dart';

void main() {
  runApp(const MaterialApp(home: FirstPage()));
}

// 첫 번째 화면
class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('첫 번째 화면')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GradientText(
              '첫 번째 화면 with 그라데이션~',
              style: const TextStyle(fontSize: 30),
              gradient: LinearGradient(
                colors: [
                  Colors.red,
                  Colors.orange,
                  Colors.yellow,
                  Colors.greenAccent,
                  Colors.green,
                  Colors.lightBlue,
                  Colors.blue,
                  Colors.purple,
                ],
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // 다음 화면으로 이동하기
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SecondPage()),
                );
              },
              child: Text('두 번째 화면으로'),
            ),
          ],
        ),
      ),
    );
  }
}

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('두 번째 화면')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GradientText(
              '반갑습니다',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 50),
              gradient: LinearGradient(
                colors: [
                  Colors.orange.shade300,
                  Colors.red.shade500,
                  Colors.orange.shade300,
                ],
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  fixedSize: const Size(300, 50),
                  minimumSize: Size.zero,
                  padding: EdgeInsets.all(15),
                  backgroundColor: Colors.grey.shade400,
                  foregroundColor: Colors.black87
              ),
              onPressed: () {
                // 현재 화면 닫고 이전 화면으로 돌아가기
                Navigator.pop(context);
              },
              child: Text('뒤로가기'),
            ),
          ],
        ),
      ),
    );
  }
}
