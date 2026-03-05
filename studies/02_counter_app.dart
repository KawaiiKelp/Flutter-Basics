import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: CounterApp()));
}

// 1. StatefulWidget은 위젯 클래스, 상태를 관리하는 클래스 두 개가 세트
class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

// 2. 실제 화면이 그려지는 곳은 여기 (밑줄(_)이 붙은 이름은 '이 파일 안에서만 쓰겠다'라는 뜻)
class _CounterAppState extends State<CounterApp> {
  int count = 0; // 변하는 숫자값

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('버튼을 누른 횟수', style: TextStyle(fontSize: 20)),
                Text('$count', style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold)),
                SizedBox(height: 20,),
                ElevatedButton(
                  onPressed: () {
                    // 3. 마법의 주문
                    setState(() {
                      count++; // count 값을 1 증가
                    });
                  },
                  child: Text('숫자 올리기'),
                ),
              ],
            )
        )
    );
  }
}