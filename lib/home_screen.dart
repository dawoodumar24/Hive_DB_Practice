import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:hive_notes_app/Boxes/box.dart';
import 'package:hive_notes_app/Model/notes_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final titleController = TextEditingController();
  final descpController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Notes App'),
        centerTitle: true,),
      body: ValueListenableBuilder<Box<NotesModel>>(
          valueListenable: Boxes.getData().listenable(),
          builder: (context, box, _){
         var data = box.values.toList().cast<NotesModel>();
         return ListView.builder(itemCount: box.length,itemBuilder: (context, index){
           return Card(
             child: Padding(
               padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 14),
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 mainAxisAlignment: MainAxisAlignment.start,
                 children: [
                   Text(data[index].title.toString()),
                   Text(data[index].description.toString())
                 ],
               ),
             ),
           );
         });
         
      }),
      floatingActionButton: FloatingActionButton(onPressed: (){
        _showMyDialog();
      },child: Icon(Icons.add),),

    );
  }

  Future<void> _showMyDialog() async {
    return showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Text('Add Notes'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                controller: titleController,
                decoration: InputDecoration(
                    hintText: 'Enter title',
                  border: OutlineInputBorder()
                ),
              ),
              SizedBox(height: 10,),
              TextFormField(
                controller: descpController,
                decoration: InputDecoration(
                    hintText: 'Enter description',
                    border: OutlineInputBorder()
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text('Cancel')),

          TextButton(onPressed: (){
            final data = NotesModel(title: titleController.text, description: descpController.text);

            var box = Boxes.getData();
            box.add(data);
            data.save();
            print(box);
            titleController.clear();
            descpController.clear();
            Navigator.pop(context);
          }, child: Text('Add')),
        ],
      );
    });
  }

}














