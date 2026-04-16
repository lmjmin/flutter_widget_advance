import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(PageViewBasic());
}

class PageViewBasic extends StatelessWidget{
  const PageViewBasic({super.key});

  @override
  Widget build(BuildContext context) {
  List<UserDto> dtoList =[
    UserDto('a101', '유리', '2003-08-30', 25,'https://picsum.photos/id/237/200/300.jpg'),
    UserDto('a102', '짱구', '2003-08-30', 25,'https://picsum.photos/seed/picsum/200/300'),
    UserDto('a103', '수지', '2003-08-30', 25,'https://picsum.photos/200/300?grayscale'),
    UserDto('a104', '철수', '2003-08-30', 25,'https://picsum.photos/200/300/?blur'),
    UserDto('a105', '맹구', '2003-08-30', 25,'https://picsum.photos/id/870/200/300?grayscale&blur=2'),
  ];
    
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('PageView 위젯 실습'),
        ),
        body: PageView.builder(
          itemCount: 5,
          itemBuilder: (context, index) {
            final user = dtoList[index];
            return Container(
              decoration: BoxDecoration(
                border: Border.all(width: 1)
              ),
              child: Center( 
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: NetworkImage(user.avatar),
                      ),
                      Text('아이디 : ${user.userId}'),
                      Text('이름 : ${user.name}'),
                      Text('나이 : ${user.age}'),
                      Text('생년월일 : ${user.birth}'),
                    ],
                  ),
              )
            );
          },
        ),
      ),
    );
  }
}


class UserDto{

  String userId;
  String name;
  String birth;
  int age;
  String avatar;

  UserDto(this.userId,this.name,this.birth,this.age,this.avatar);

}