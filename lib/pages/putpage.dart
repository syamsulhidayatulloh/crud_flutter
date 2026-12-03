import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PutPage extends StatefulWidget {

  @override
  State<PutPage> createState() => _PutPageState();
}

class _PutPageState extends State<PutPage> {
 TextEditingController nameController = TextEditingController();
 TextEditingController jobController = TextEditingController();
 String text = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Put Data'),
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
                var res =await http.put(Uri.parse("https://reqres.in/api/users/1"),
                headers: {
                  "x-api-key":"reqres_0ab120d087bb4bdebbf21d6c03e74391",
                  "content-type":"application/json"
                },
                body: jsonEncode ({
                  "name": nameController.text,
                  "job": jobController.text
                }),
                );
                var data = jsonDecode(res.body);
                setState(() {
                  text = "${data['name']} - ${data['job']} - ${data['updatedAt']}";
                });
              },
              child: Text('Put Data')
            ),
            Text(text),
          ],
        ),
      ),
    );
  }
}