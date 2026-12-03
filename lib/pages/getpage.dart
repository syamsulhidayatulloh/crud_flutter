import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GetPage extends StatefulWidget {

  @override
  State<GetPage> createState() => _GetPageState();
}

class _GetPageState extends State<GetPage> {
  String? text;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Get Data'),
      ),
      body: Center(
        child: Column(
          children : [
            Text(text ?? 'Data'),
            ElevatedButton(
              onPressed: () async {
                var res =await http.get(Uri.parse("https://reqres.in/api/users/1"),
                headers: {
                  "x-api-key":"reqres_0ab120d087bb4bdebbf21d6c03e74391"
                });
                var data = jsonDecode(res.body);
                setState(() {
                  text = "${data['data']['first_name']} - ${data['data']['email']}";
                });
              },
              child: Text('Get Data'),
            ),
          ]
        )
      ),
    );
  }
}