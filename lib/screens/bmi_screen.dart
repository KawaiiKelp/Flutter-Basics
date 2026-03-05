import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  // 신장 컨트롤러
  final TextEditingController heightController = TextEditingController();

  // 체중 컨트롤러
  final TextEditingController weightController = TextEditingController();

  // 신장 데이터
  double height = 0;

  // 체중 데이터
  double weight = 0;

  // BMI 계산 결과값
  double bmiResult = 0;

  // 비만 여부
  String areYouFat = '';
  Color bmiColor = Colors.black;

  // 계산 완료 여부
  bool isCalculated = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff4483bd),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.balance),
            SizedBox(width: 8),
            Text('BMI 계산기')
          ],
        ),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: TextField(
              controller: heightController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
              ],
              decoration: InputDecoration(
                labelText: '키 입력',
                labelStyle: TextStyle(color: Colors.black),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff4483bd)),
                  borderRadius: BorderRadius.circular(5),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff8da3bd)),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
          SizedBox(height: 40),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: TextField(
              controller: weightController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
              ],
              decoration: InputDecoration(
                labelText: '몸무게 입력',
                labelStyle: TextStyle(color: Colors.black),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff4483bd)),
                  borderRadius: BorderRadius.circular(5),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff8da3bd)),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              FocusScope.of(context).unfocus();

              // 안전장치
              // 둘 중 하나라도 비어있으면 계산 중지
              if (heightController.text.isEmpty || weightController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('키와 몸무게를 모두 입력해주세요!'),)
                );
                return;
              }

              setState(() {
                // 각각의 컨트롤러에 입력된 값을 저장
                height = double.parse(heightController.text);
                weight = double.parse(weightController.text);

                // 키 미터 변환
                double heightMeter = height / 100;

                // BMI 계산
                double bmi = weight / (heightMeter * heightMeter);
                bmiResult = ((bmi * 100).floor() / 100);

                areYouFat = switch (bmiResult) {
                  <= 18.5 => '저체중',
                  >= 18.5 && <= 23 => '정상',
                  > 23 && <= 24.9 => '과체중',
                  >= 25 && <= 34.9 => '비만',
                  >= 35 => '고도비만',
                  _ => '',
                };

                bmiColor = switch (bmiResult) {
                  <= 18.5 => Color(0xff2c96e0),
                  >= 18.5 && <= 23 => Color(0xff5a88ba),
                  > 23 && <= 24.9 => Color(0xff857b96),
                  >= 25 && <= 29.9 => Color(0xffa86f78),
                  >= 30 && <= 34.9 => Color(0xffd26055),
                  >= 35 => Color(0xfff65739),
                  _ => Colors.black,
                };

                isCalculated = true;
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xff4483bd),
              minimumSize: Size.zero,
              fixedSize: Size(120, 40),
            ),
            child: Text('계산하기', style: TextStyle(color: Colors.white)),
          ),
          SizedBox(height: 10),
          if (isCalculated)
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('당신의 신체질량지수(BMI)는 ', style: TextStyle(fontSize: 20)),
                  Text('$bmiResult으로,', style: TextStyle(fontSize: 20)),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: SizedBox(),
                  ),
                  Text(
                    '$areYouFat',
                    style: TextStyle(color: bmiColor, fontSize: 30),
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text('입니다.', style: TextStyle(fontSize: 20)),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20,),
              // 초기화 버튼
              ElevatedButton(onPressed: () {
                heightController.clear();
                weightController.clear();

                setState(() {
                  isCalculated = false;
                });
              },
                  style: ElevatedButton.styleFrom(
                      foregroundColor: Color(0xff4483bd),
                      minimumSize: Size(120, 40)
                  ),
                  child: Text('다시 계산하기'))
            ],
          ),
        ],
      ),
    );
  }
}
