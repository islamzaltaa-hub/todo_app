import 'package:flutter/material.dart';

// ignore: strict_top_level_inference
mainDalog(BuildContext context) async {
  // ignore: unused_local_variable
  var result = await showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) => AlertDialog(
      title: Text("Logout"),
      icon: Icon(Icons.exit_to_app),
      content: Text("Are u sure to logout"),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("concel"),
        ),
        ElevatedButton(onPressed: () {}, child: Text("logout")),
      ],
    ),
  );
}
