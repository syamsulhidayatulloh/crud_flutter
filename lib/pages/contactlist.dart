import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ContactListPage extends StatelessWidget {
  getData() async { 
    var res =await http.get(Uri.parse("https://reqres.in/api/users/1"),
      headers: {
        "x-api-key":"reqres_0ab120d087bb4bdebbf21d6c03e74391"
      });
    var data = jsonDecode(res.body);
    List<Map<String, dynamic>> contacts = List<Map<String, dynamic>>.from(data['data']);
    print("data: $contacts");}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contact List'),
      ),
      body: FutureBuilder(future: future, builder: builder)
    );
  }
}