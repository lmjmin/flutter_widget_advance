import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MyTabBarView());
}

class MyTabBarView extends StatelessWidget{

  const MyTabBarView({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('TabBar 실습'),
            bottom: TabBar(
              tabs: [Tab(icon: Icon(Icons.home),text: '홈',),
              Tab(icon: Icon(Icons.star),text: '즐겨찾기',),
              Tab(icon: Icon(Icons.person),text: '프로필',),
              Tab(icon: Icon(Icons.query_builder),text: '프로필',)
                ]
              ),
            ),
            bottomNavigationBar: Material(
              child: TabBar(
                tabs: [
                  Tab(icon: Icon(Icons.home),text: '홈',),
                  Tab(icon: Icon(Icons.star),text: '즐겨찾기',),
                  Tab(icon: Icon(Icons.person),text: '프로필',),
                  Tab(icon: Icon(Icons.query_builder),text: '프로필',)
                ]
              ),
            ),
          body: TabBarView(
            children: [
              Center(
                child: Text('탭 화면 1'),
              ),
              Center(
                child: Text('탭 화면 2'),
              ),
              Center(
                child: Text('탭 화면 3'),
              ),
            ]
          ),
        ),
      ),
    );
  }

}