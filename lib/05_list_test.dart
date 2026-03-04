import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: ListTest()));
}

class ListTest extends StatelessWidget {
  const ListTest({super.key});

  @override
  Widget build(BuildContext context) {
    // 예시로 보여줄 100개의 숫자 리스트
    final List<String> entries = List.generate(100, (index) => '항목 ${index + 1}');

    return Scaffold(
        appBar: AppBar(title: Text('리스트 뷰 실습')),
        body: ListView.builder(
          itemCount: entries.length, // 리스트에 몇 개의 아이템이 있는지 알려줌
          itemBuilder: (context, index) {
            // index는 0부터 시작해서 99까지 자동으로 증가함
            return ListTile(
              leading: Icon(Icons.star),
              title: Text(entries[index]),
            );
          },
        )
    );
  }
}