import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: AddListTest()));
}

class AddListTest extends StatefulWidget {
  const AddListTest({super.key});

  @override
  State<AddListTest> createState() => _AddListTestState();
}

class _AddListTestState extends State<AddListTest> {
  // 가변적인 리스트 준비
  List<String> items = ['플러터 공부 시작!'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('리스트 추가하기'), // 제목
        backgroundColor: Colors.blue, // 배경색
        actions: [
          IconButton(
              onPressed: () {},
              icon: Icon(Icons.settings) // 오른쪽 설정 버튼
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(title: Text(items[index]));
        },
      ),
      // 누르면 항목이 추가되는 버튼
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // 리스트에 아이템을 추가하고 화면을 다시 그림
          setState(() {
            items.add('새로운 항목 ${items.length + 1}');
          });
        },
        child: Icon(Icons.add),
      ),
    );
  }
}