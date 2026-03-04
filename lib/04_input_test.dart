import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: InputTest()));
}

class InputTest extends StatefulWidget {
  const InputTest({super.key});

  @override
  State<InputTest> createState() => _InputTestState();
}

class _InputTestState extends State<InputTest> {
  // 입력창의 내용을 관리할 심부름꾼 컨트롤러
  final TextEditingController myController = TextEditingController();
  String resultText = '입력창에 글자를 써보세요!';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(resultText, style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),

            // 입력창 위젯
            // controller 속성에 위에서 만든 심부름꾼을 연결
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: TextField(
                controller: myController,
                decoration: InputDecoration(hintText: '여기에 입력하세요'),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // 컨트롤러가 가진 .text 속성을 읽으면 사용자가 쓴 글자를 알 수 있음
                setState(() {
                  if (myController.text == '안녕') {
                    resultText = '반가워요! 안녕이라고 하셨군요.';
                  } else if (myController.text == '뭐해?' || myController.text == '뭐해') {
                    resultText = '플러터를 공부하고 있어요.';
                  } else {
                    resultText = '입력하신 내용은 ${myController.text}';
                  }
                });
              },
              child: Text('확인'),
            ),
          ],
        ),
      ),
    );
  }
}