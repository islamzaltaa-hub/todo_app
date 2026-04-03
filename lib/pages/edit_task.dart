// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:session6/items/main_text_form_field.dart';
import 'package:session6/pages/home.dart';
import 'package:session6/services/sql_lite_data.dart';

// ignore: must_be_immutable
class EditTask extends StatefulWidget {
  final String taskId;
  final String tasktitle;
  final String taskAbout;
  EditTask({
    super.key,
    required this.taskId,
    required this.tasktitle,
    required this.taskAbout,
  });

  SqlLiteData sqldata = SqlLiteData();

  @override
  State<EditTask> createState() => _EditTaskState();
}

class _EditTaskState extends State<EditTask> {
  TextEditingController editTitle = TextEditingController();
  TextEditingController editAbou = TextEditingController();
  SqlLiteData sqldata = SqlLiteData();

  @override
  void initState() {
    editTitle.text = widget.tasktitle;
    editAbou.text = widget.taskAbout;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back),
          color: Color(0xffF0E3CA),
        ),
        shadowColor: Color(0xffA35709),
        elevation: 1,
        backgroundColor: Color(0xff1B1A17),
        title: Text("Edit Task", style: TextStyle(color: Color(0xffF0E3CA))),
      ),
      backgroundColor: Color(0xff1B1A17),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MainTextFormField(controller: editTitle, title: "Title"),
              SizedBox(height: 10),
              MainTextFormField(controller: editAbou, title: "About"),
              SizedBox(height: 20),
              MaterialButton(
                onPressed: () async {
                  int editResponse = await sqldata.updateData('''
                                UPDATE notes SET 
                                title = "${editTitle.text}", 
                                about = "${editAbou.text}" 
                                WHERE id = ${widget.taskId}
                                ''');

                  // ignore: use_build_context_synchronously
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => const Home()),
                    (route) => false,
                  );
                },
                color: Color(0xff1B1A17),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10),
                  side: BorderSide(color: Color(0xffA35709)),
                ),
                child: Container(
                  height: 50,
                  width: 150,
                  alignment: Alignment.center,
                  child: Text(
                    "Edit Task",
                    style: TextStyle(color: Color(0xffF0E3CA)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
