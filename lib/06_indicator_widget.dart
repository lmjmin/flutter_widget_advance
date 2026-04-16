import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(IndicatorBasic());
}

class IndicatorBasic extends StatelessWidget{
  const IndicatorBasic({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Indicator 위젯 실습'),
        ),
        body: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('원형'),
              const SizedBox(height: 18,),
              CircularProgressIndicator(), //원형 인디케이터

              const SizedBox(height: 10,),
              CircularProgressIndicator(
                strokeWidth: 10,
                valueColor: AlwaysStoppedAnimation(Colors.red),
                value: 0.5, // 진행률(없으면 무한 회전)
              ),

              const SizedBox(height: 20,), // height  하는 이유는 간격을 띄우기 위해 사용
              const Text('선형'),
              const SizedBox(height: 10,),
              LinearProgressIndicator(),
              const SizedBox(height: 10,),
              LinearProgressIndicator(
                backgroundColor: Colors.green,
                color: Colors.yellow,
                minHeight: 10,
                value: 0.6,// 진행률 없으면 무한 진행
              )
            ],
          ),
          ),
      ),
    );
  }
}