import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: TodoListApp()));
}

class TodoListApp extends StatefulWidget {
  const TodoListApp({super.key});

  @override
  State<TodoListApp> createState() => _TodoListAppState();
}

class TodoItem {
  String content;
  bool isDone;
  TodoItem({required this.content, this.isDone = false});
}

class _TodoListAppState extends State<TodoListApp> {
  // 입력창의 내용을 가져올 컨트롤러
  final TextEditingController myController = TextEditingController();

  // 할 일 목록을 담을 리스트
  List<TodoItem> todoList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('나의 할 일 목록'),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Column(
        children: [
          // 입력창 영역
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              controller: myController,
              decoration: InputDecoration(labelText: '할 일을 입력하세요'),
            ),
          ),

          // 할 일 목록이 나올 영역 (ListView는 남은 공간을 다 차지해야 함)
          Expanded(
            child: ListView.builder(
              itemCount: todoList.length,
              itemBuilder: (context, index) {
                return ListTile(
                    title: Text(
                        todoList[index].content,
                        style: TextStyle(
                          decoration: todoList[index].isDone
                              ? TextDecoration.lineThrough // true면 줄 긋기
                              : TextDecoration.none, // false면 아무것도 안함
                        )),
                    trailing: Checkbox(
                        value: todoList[index].isDone,
                        onChanged: (bool? newValue) {
                          setState(() {
                            todoList[index].isDone = newValue!;
                          });
                        }),
                    leading: IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () {
                        if (todoList[index].isDone) {
                          setState(() {
                            todoList.removeAt(index);
                          });
                        } else {
                          // 체크가 안되어있다면 SnackBar 띄우기
                          ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('완료한 항목만 삭제할 수 있습니다.'),
                                duration: Duration(seconds: 2), // 2초동안 보여줌
                              )
                          );
                        }
                      },
                    )
                );
              },
            ),
          ),
        ],
      ),
      // 버튼을 누르면 리스트에 추가
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            // 입력창에 글자가 있을 때만 추가
            if (myController.text.isNotEmpty) {
              todoList.add(TodoItem(content: myController.text));
              myController.clear(); // 입력 후 입력창 비우기
            }
          });
        },
        child: Icon(Icons.add),
      ),
    );
  }
}