import 'package:flutter/material.dart';
void main(List<String> args) {
  runApp(ListViewAdvanced());
}

class ListViewAdvanced extends StatelessWidget{

  const ListViewAdvanced({super.key});

  @override
    Widget build(BuildContext context) {
      return MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            title: const Text('ListView 고급 실습'),
          ),
          body: _ListViewAdvanced(),
        ),
      );
    }
}

class _ListViewAdvanced extends StatelessWidget{

  List<UserDto> dtoList =[
    UserDto('a101', '유리', '2003-08-30', 25,'https://picsum.photos/id/237/200/300.jpg'),
    UserDto('a102', '짱구', '2003-08-30', 25,'https://picsum.photos/id/237/200/300.jpg'),
    UserDto('a103', '수지', '2003-08-30', 25,'https://picsum.photos/id/237/200/300.jpg'),
    UserDto('a104', '철수', '2003-08-30', 25,'https://picsum.photos/id/237/200/300.jpg'),
    UserDto('a105', '맹구', '2003-08-30', 25,'https://picsum.photos/id/237/200/300.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated( 
      itemCount: dtoList.length, // 목록에 출력할 아이템 갯수
      itemBuilder: (context,index){ //출력할 데이터 인덱스를 기반으로 목록에 출력할 목록 아이템구성
        return ListTile(
          leading: CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(dtoList[index].avatar),
          ),
          title: Text('${dtoList[index].name}(${dtoList[index].userId})'),
          subtitle: Text('${dtoList[index].age}세(${dtoList[index].birth})'),
          trailing: const Icon(Icons.more_vert),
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
      },
      separatorBuilder: (BuildContext context,int index) { //목록 아이템 구분 선
        return Divider(height: 1, color: Colors.red,);
      },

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