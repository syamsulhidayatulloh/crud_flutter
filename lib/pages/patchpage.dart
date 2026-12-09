import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PatchPage extends StatefulWidget {
  const PatchPage({super.key});

  @override
  State<PatchPage> createState() => _PatchPageState();
}

class _PatchPageState extends State<PatchPage> {
  TextEditingController jobController = TextEditingController();
  String text = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Patch Data'),
      ),
      body: Center(
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Job',
              ),
              controller: jobController,
            ),
            ElevatedButton(
              onPressed: () async {
                var res = await http.patch(
                  Uri.parse("https://reqres.in/api/users/1"),
                  headers: {
                    "x-api-key": "reqres_0ab120d087bb4bdebbf21d6c03e74391", 
                    "content-type": "application/json",
                  },
                  body: jsonEncode({
                    "job": jobController.text,
                  }),
                );
                var data = jsonDecode(res.body);
                setState(() {
                  text = "${data['job']} - ${data['updatedAt']}";
                });
              },
              child: Text('Patch Data'),
            ),
            Text(text),
          ],
        ),
      ),
    );
  }
}