import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(GridViewBasic());
}

class GridViewBasic extends StatelessWidget{
  const GridViewBasic({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('GridView 기본 실습'),
        ),
        body: _GridViewBasic(),
      ),
    );
  }
}

class _GridViewBasic extends StatelessWidget{
  List<UserDto> dtoList =[
    UserDto('a101', '유리', '2003-08-30', 25,'https://picsum.photos/id/237/200/300.jpg'),
    UserDto('a102', '짱구', '2003-08-30', 25,'https://picsum.photos/seed/picsum/200/300'),
    UserDto('a103', '수지', '2003-08-30', 25,'https://picsum.photos/200/300?grayscale'),
    UserDto('a104', '철수', '2003-08-30', 25,'https://picsum.photos/200/300/?blur'),
    UserDto('a105', '맹구', '2003-08-30', 25,'https://picsum.photos/id/870/200/300?grayscale&blur=2'),
  ];
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4, //GridView 에 한줄에 나올 아이템 갯수
        crossAxisSpacing: 10, // 아이템 가로 간격
        mainAxisSpacing: 10, // 아이템 세로 간격
        childAspectRatio: 1/1, // 가로세로 비율
        ), 
      itemCount: dtoList.length,
      itemBuilder: (context, index){
        final avatar = dtoList[index].avatar;
        return InkWell( //GestureDetector 대신 InkWell 사용 권장
          child: Card(
            child: Image.network(avatar,fit: BoxFit.cover,),
          ),
          onTap: () {
            final user = dtoList[index];
            // print('${dtoList[index].name}님을 클릭!');
            showDialog(
              context: context, 
              builder: (context){
                return AlertDialog(
                  title: Text('${user.name} 정보'),
                  content: Column(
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
                  actions: [
                    TextButton(
                      onPressed: (){
                        Navigator.pop(context);
                      },
                      child: const Text('닫기'),
                    )
                  ],
                );
              }
              );
            },
        );
      }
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