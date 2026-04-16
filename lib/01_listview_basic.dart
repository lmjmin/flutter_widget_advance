
import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(ListViewBasic());
}

class ListViewBasic extends StatelessWidget{

  const ListViewBasic({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('LiveView 기본 실습'),
        ),
        body: const  _ListViewBasic(),
      ),
    );
  }

}

class _ListViewBasic extends StatelessWidget{

  const _ListViewBasic({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView( // 기본 리스뷰임 
      children: [
        Text('ListView 실습'),
        for(int i=0; i<10; i++)
          Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.all(10),
            height: 100,
            decoration: BoxDecoration(
              color: Colors.blue[100],
              border: Border.all(
                width: 1,
                color: Colors.black
              )
            ),
          ),
          
          ListTile(
            leading: const Icon(Icons.sunny),
            title: const Text('ListTitle 제목'),
            subtitle: const Text('ListTitle 내용'),
            trailing: const Icon(Icons.cloud),
          ),

          for(int i = 0; i<10; i++)
            ListTile(
              leading: CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage('https://picsum.photos/id/237/200/300.jpg'),
              ),
              title: const Text('ListTitle 제목'),
               subtitle: const Text('ListTitle 내용'),
               trailing: const Icon(Icons.menu),
               onTap: () => print('클릭'),
            )
      ],
    );
  }

}