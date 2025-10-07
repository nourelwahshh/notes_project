import 'package:flutter/material.dart';
import 'package:notes_project/const.dart';

class NoteScreen extends StatefulWidget {
  const NoteScreen({super.key});

  @override
  State<NoteScreen> createState() => _NoteScreenState();
}

class _NoteScreenState extends State<NoteScreen> {
  @override
  List <String> MyNotes =[];
  final _textFieldController = TextEditingController();

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.black, 
      floatingActionButton: floating(context),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: appbar(),
          ),
          line_container(),
          SizedBox(height: 25,),
          all_imp_todo(),

          Expanded(
            child: ListView.builder(
              itemBuilder: (context,index)=>notesContainer(index),
              itemCount:MyNotes.length ,
            ),
          )
        ],
      ),
      
      );
      

}

  Container line_container() {
    return Container(
          margin: EdgeInsets.only(right: 5,left: 5,top:10),
          height: 1,
          width: double.infinity,
          decoration: BoxDecoration(color: const Color.fromARGB(93, 158, 158, 158)),
         );
  }

  AppBar appbar() {
    return AppBar(
            backgroundColor: Colors.black,
                  leading: CircleAvatar(backgroundImage: NetworkImage(avatar1),
                 // backgroundColor: Colors.black,
                  radius: 10,
                  ),
                  title: Row(
          children: [
            Text("morning,",style: TextStyle(color: const Color.fromARGB(140, 255, 255, 255),fontSize: 15),),
            SizedBox(width: 5,),
            Text("Nour",style: TextStyle(color: Colors.white,fontSize: 16),)
          ],
                  ),
                  actions: [
                    Icon(Icons.search,color: const Color.fromARGB(201, 255, 255, 255),),
                    SizedBox(width: 15,),
                    Icon(Icons.settings,color:const Color.fromARGB(201, 255, 255, 255),),
                  ],
          );
  }



  Widget notesContainer(
    int index,
  ) {
    return Stack(
      children: [
        InkWell(
          onTap: ()async{
            _textFieldController.text=MyNotes[index];
            await showDialog(context :context,
                 builder: (context) {
                   return  AlertDialog(
                title: Text('Update Your Note'),
                content: TextField(
                  onChanged: (value) {
                    setState(() {
                    });
                  },
                  controller: _textFieldController,
                  autofocus: true,
                  decoration: InputDecoration(hintText: "Write your content here"),
                ),
                actions: <Widget>[
                  MaterialButton(
                    color: Colors.green,
                    textColor: Colors.white,
                    child: Text('Update'),
                    onPressed: () {
                      MyNotes[index]=_textFieldController.text;
                      _textFieldController.text="";
                      setState(() {
            
                        Navigator.pop(context);
                      });
                    },
                  ),
                   MaterialButton(
                    color: Colors.red,
                    textColor: Colors.white,
                    child: Text('Cancel'),
                    onPressed: () { 
                      _textFieldController.text="";
                      setState(() {
            
                        Navigator.pop(context);
                      });
                    },
                  ),
                ],
            );});
          },
          child: Container(
                      margin: EdgeInsets.only(top: 20,right:20,left: 20),
                      height: 150,
                      width:double.infinity ,
                      child: Center(child: Text(MyNotes[index],style: TextStyle(color: Colors.white,fontSize: 18),)),
                      decoration: BoxDecoration(
                        color:Colors.white.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(20),
                      ),
          ),
        ),
        Positioned(
          right: 30,
          top: 30,
          child: InkWell(
            onTap: (){
              MyNotes.removeAt(index);
              setState(() {});
            },
            child: Icon(Icons.delete,color: Colors.black,)))
      ],
    );;
  }


  Widget floating(BuildContext context) {
    return Expanded(
      child: Container(
        width: 120,
        decoration: BoxDecoration(
          color: Colors.transparent
        ),
        child: Row(
          children: [
            FloatingActionButton(
              onPressed: () async{
                await showDialog(context :context,
                 builder: (context) {
                   return  AlertDialog(
                title: Text('Add a new Note'),
                content: TextField(
                  onChanged: (value) {
                    setState(() {
                    });
                  },
                  controller: _textFieldController,
                  autofocus: true,
                  decoration: InputDecoration(hintText: "Write your content here"),
                ),
                actions: <Widget>[
                  MaterialButton(
                    color: Colors.green,
                    textColor: Colors.white,
                    child: Text('Add'),
                    onPressed: () {
                      MyNotes.add(_textFieldController.text);
                      _textFieldController.text="";
                      setState(() {
            
                        Navigator.pop(context);
                      });
                    },
                  ),
                   MaterialButton(
                    color: Colors.red,
                    textColor: Colors.white,
                    child: Text('Cancel'),
                    onPressed: () { 
                      _textFieldController.text="";
                      setState(() {
            
                        Navigator.pop(context);
                      });
                    },
                  ),
                ],
            );});
              },
              child: Icon(Icons.add,color: Colors.black,),
            ),
            SizedBox(width: 8,),
            
            FloatingActionButton(
              onPressed: ()async{
                await showDialog(
                  context: context
                , builder: (context){
                  return AlertDialog(
                    title: Text('Delete All Notes'),
                    actions:<Widget> [
                      MaterialButton(
                        color: Colors.red,
                        textColor: Colors.white,
                        child: Text("Cancel"),
                        onPressed: (){
                           Navigator.pop(context);
                           setState(() {});
                        }
                      ),
                      MaterialButton(
                        color: Colors.green,
    
                        child: Icon(Icons.delete),
                        onPressed: (){
                          MyNotes.clear();
                           Navigator.pop(context);
                          setState(() { });
                        }
                      ),
                    ],
                  );
                }
                );
              },
              child: Icon(Icons.delete,color: Colors.black,),
              )
          ],
        ),
      ),
    );
  }


  Row all_imp_todo() {
    return Row(
          children: [
            Expanded(
               flex:2,
              child: Container(
                height: 30,
                width:50 ,
                child: Center(child: 
                Text("All",style: TextStyle(color: Colors.white),)),
                decoration: BoxDecoration(
                  color: Colors.black,
                  border: Border.all(
                    color: Colors.white ),
                  borderRadius: BorderRadius.circular(20)            
                ),
              ),
            ),
            
            Expanded(
              flex:3,
              child: Container(
                height: 30,
                width:50 ,
                child: Center(child: 
                Text("Important",style: TextStyle(color: Colors.white),)),
                decoration: BoxDecoration(
                  color: Colors.black,
                  border: Border.all(
                    color: Colors.transparent ),
                  borderRadius: BorderRadius.circular(20)            
                ),
              ),
            ),
            Expanded(
               flex:3,
              child: Container(
                height: 30,
                width:50 ,
                child: Center(child: 
                Text("To_Do",style: TextStyle(color: Colors.white),)),
                decoration: BoxDecoration(
                  color: Colors.black,
                  border: Border.all(
                    color: Colors.transparent ),
                  borderRadius: BorderRadius.circular(20)            
                ),
              ),
            ),
          ],
        );
  }


  }
