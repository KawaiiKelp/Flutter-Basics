import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: MyProfile()));
}

class MyProfile extends StatefulWidget {
  const MyProfile({super.key});

  @override
  State<MyProfile> createState() => _MyProfileState();
}

class _MyProfileState extends State<MyProfile> {
  // 화면에 보여줄 텍스트를 담을 변수
  String message = '저는 플러터 개발자입니다.';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('안녕하세요!', style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),

            // 변수 'message'를 여기에 넣으면 나중에 값이 바뀔 때 텍스트도 바뀜
            Text(message, style: TextStyle(fontSize: 20, color: Colors.grey)),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  message = '이제 앱 개발을 시작했습니다!';
                });
              },
              child: Text('자기소개 완료'),
            ),
          ],
        ),
      ),
    );
  }
}
