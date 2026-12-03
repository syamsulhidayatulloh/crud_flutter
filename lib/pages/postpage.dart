import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PostPage extends StatefulWidget {

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
 TextEditingController nameController = TextEditingController();
 TextEditingController jobController = TextEditingController();
 String text = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Post Data'),
      ),
      body: Center(
        child: Column(
          children: [
            Text(text),
            TextField(
              decoration: InputDecoration(
                labelText: 'Name',
              ),
              controller: nameController,
            ),
            TextField(
              decoration: InputDecoration(
                labelText: 'Job',
              ),
              controller: jobController,
            ),
            ElevatedButton(
              onPressed: () async {
                var res =await http.post(Uri.parse("https://reqres.in/api/users/"),
                headers: {
                  "x-api-key":"reqres_0ab120d087bb4bdebbf21d6c03e74391",
                  "content-type":"application/json"
                },
                body: jsonEncode ({
                  "name": nameController.text,
                  "job": jobController.text
                })
                );
                var data = jsonDecode(res.body);
                setState(() {
                  text = "${data['id']} - ${data['name']} - ${data['job']} - ${data['createdAt']}";
                });
              },
              child: Text('Post Data')
            ),
            
          ],
        ),
      ),
    );
  }
}