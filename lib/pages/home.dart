// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:session6/items/main_text_form_field.dart';
import 'package:session6/pages/edit_task.dart';
import 'package:session6/services/sql_lite_data.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  GlobalKey<FormState> formstate = GlobalKey();
  TextEditingController title = TextEditingController();
  TextEditingController about = TextEditingController();

  SqlLiteData sqldata = SqlLiteData();

  Future<List<Map>> readData() async {
    List<Map> response = await sqldata.getData("SELECT * FROM notes");
    return response;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1B1A17),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 180,
            decoration: BoxDecoration(color: Color(0xff1B1A17)),
            child: Column(
              children: [
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: formstate,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              MainTextFormField(
                                controller: title,
                                title: 'Title',
                              ),
                              SizedBox(height: 10),
                              MainTextFormField(
                                controller: about,
                                title: 'About',
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: MaterialButton(
                            onPressed: () async {
                              int addResponse = await sqldata.insertData(
                                "INSERT INTO notes ('title','about') VALUES ('${title.text}','${about.text}')",
                              );
                              setState(() {});
                            },
                            color: Color(0xff1B1A17),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(10),
                              side: BorderSide(color: Color(0xffA35709)),
                            ),
                            height: 100,
                            minWidth: 100,
                            child: Icon(
                              Icons.add,
                              color: Color(0xffA35709),
                              size: 40,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder(
              future: readData(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  if (snapshot.data!.isEmpty) {
                    return Expanded(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 1,
                              width: 60,
                              color: Color(0xffA35709),
                            ),
                          ),
                          Text(
                            "No tasks",
                            style: TextStyle(color: Colors.white, fontSize: 25),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 1,
                              width: 60,
                              color: Color(0xffA35709),
                            ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    return ListView.builder(
                      itemCount: snapshot.data!.length,
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 20,
                      ),
                      shrinkWrap: false,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 20.0),
                          child: ListTile(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => EditTask(
                                    taskId: snapshot.data![index]['id']
                                        .toString(),
                                    tasktitle: snapshot.data![index]['title'],
                                    taskAbout: snapshot.data![index]['about'],
                                  ),
                                ),
                              );
                            },
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 25,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(10),
                              side: BorderSide(color: Color(0xffA35709)),
                            ),
                            title: Text(
                              "${snapshot.data![index]['title']}",
                              style: TextStyle(color: Color(0xffF0E3CA)),
                            ),
                            subtitle: Text(
                              "${snapshot.data![index]['about']}",
                              style: TextStyle(color: Color(0xffF0E3CA)),
                            ),
                            trailing: MaterialButton(
                              onPressed: () async {
                                int deleteResponse = await sqldata.deleteData(
                                  "DELETE FROM notes WHERE id = ${snapshot.data![index]['id']}",
                                );
                                setState(() {});
                              },
                              color: Colors.black38,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(10),
                                side: BorderSide(color: Color(0xffA35709)),
                              ),
                              height: 45,
                              minWidth: 1,

                              child: Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 15,
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }
                }
                return Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ],
      ),
    );
  }
}
