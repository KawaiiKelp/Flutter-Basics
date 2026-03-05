import 'dart:math';

import 'package:flutter/material.dart';

import '../models/quote.dart';

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  // 명언 리스트
  List<Quote> quotesList = [
    Quote(content: '삶이 있는 한 희망은 있다.', author: '키케로'),
    Quote(content: '산다는 것 그것은 치열한 전투이다.', author: '로맹 롤랑'),
    Quote(content: '먼저 자신을 비웃어라. 다른 사람이 당신을 비웃기 전에.', author: '엘사 맥스웰'),
    Quote(
      content: '절대 어제를 후회하지 마라. 인생은 오늘의 나 안에 있고 내일은 스스로 만드는 것이다.',
      author: 'L. 론 허바드',
    ),
  ];
  Quote currentQuoteItem = Quote(content: '');

  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    currentQuoteItem = quotesList[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.book),
            SizedBox(width: 8),
            Text('명언 모음집')
          ],
        ),
        backgroundColor: Color(0xff7544bd),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Align(
            alignment: Alignment(0, -0.2),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Center(
                child: Text(
                  currentQuoteItem.content,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment(0, 0.2),
            child: SizedBox(
              height: 60, // 버튼 영역 확보
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // 2. 버튼은 Stack의 중앙으로! (좌우 여백 고려 안 함)
                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size.zero,
                        fixedSize: const Size(120, 40),
                        backgroundColor: Color(0xff7544bd),
                        foregroundColor: Colors.white
                      ),
                      onPressed: () {
                        setState(() {
                          int random;
                          do {
                            random = Random().nextInt(quotesList.length);
                          } while (random == currentIndex);
                          currentIndex = random;
                          currentQuoteItem = quotesList[currentIndex];
                        });
                      },
                      child: Text('다음 명언'),
                    ),
                  ),

                  // 3. 저자는 오른쪽 끝으로! (버튼 위치와 겹치지 않게 '오른쪽 정렬' 강제)
                  Positioned(
                    right: 15, // 오른쪽 끝에서 15만큼만 띄우기
                    child: Text(
                      '- ${currentQuoteItem.author ?? '미상'}',
                      style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
