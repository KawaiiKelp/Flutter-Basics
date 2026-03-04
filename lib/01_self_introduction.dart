import 'package:flutter/material.dart';

void main() {
  runApp(const Introduction());
}

class Introduction extends StatelessWidget {
  const Introduction({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('안녕하세요!', style: TextStyle(fontSize: 24)),
                SizedBox(height: 20,),
                Text('저는 플러터 개발자입니다.', style: TextStyle(fontSize: 20, color: Colors.grey)),
                Padding(
                    padding: EdgeInsets.only(top: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('홍길동', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                        SizedBox(width: 10),
                        Text('💻', style: TextStyle(fontSize: 30)),
                      ],
                    )
                ),
                SizedBox(height: 40),
                ElevatedButton(
                    onPressed: () {
                      print('버튼이 눌렸어요!');
                    },
                    child: Text('자기소개 완료'))
              ],
            )
          /*
          // Row: 자식 위젯들을 가로 방향으로 나열하는 바구니
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center, // 가로 방향으로 중앙 정렬
            children: [
              Text('왼쪽', style: TextStyle(fontSize: 20)),
              SizedBox(width: 20), // 위젯들 사이에 간격을 주는 투명한 상자
              Text('가운데', style: TextStyle(fontSize: 20, color: Colors.blue)),
              SizedBox(width: 20),
              Text('오른쪽', style: TextStyle(fontSize: 20)),
            ],
          )
          */
          /*
          // Column: 여러 위젯을 세로 방향으로 줄 세우는 바구니
          // children: 여러 위젯을 담기 위해 대괄호 [] 사용
          child:
            Column(
              mainAxisAlignment: MainAxisAlignment.center, // 세로 방향으로 중앙 정렬
              children: [
                // Padding: 위젯 주위에 여백을 만드는 블록
                // padding: EdgeInsets.all(20)은 사방으로 20만큼의 여백을 줆
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    '알록달록 예쁜 글씨',
                    // style: 글씨의 색상, 크기, 굵기 등을 정해주는 꾸미기 설정
                    // TextStyle: 글씨 모양을 구체적을 결정하는 위젯
                    style: TextStyle(
                      fontSize: 20, // 글씨 크기를 30으로 설정
                      color: Colors.blue, // 글씨 색상을 파란색으로 설정
                      fontWeight: FontWeight.bold, // 글씨를 굵게 만듦
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: 30), // 아래쪽에만 30만큼 여백 추가
                  child: Text(
                    '두 번째 글씨',
                    style: TextStyle(fontSize: 30, color: Colors.red),
                  ),
                ),
                Text(
                  '세 번째 글씨',
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          */
        ),
      ),
    );
  }
}
