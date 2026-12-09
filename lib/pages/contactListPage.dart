import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'contact_model.dart';

class Contactlistpage extends StatelessWidget {
  const Contactlistpage({super.key});

  Future<List<ContactModel>> getData() async {
    var res = await http.get(
      Uri.parse("https://reqres.in/api/users"),
      headers: {"x-api-key": "reqres_0ab120d087bb4bdebbf21d6c03e74391"}, 
    );
    var data = jsonDecode(res.body);
    List list = data['data'];
    return list.map((e) => ContactModel.fromJson(e)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contact List'),
      ),
      body: FutureBuilder<List<ContactModel>>(
        future: getData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error : ${snapshot.error}'));
          } else {
            var contacts = snapshot.data!;
            return ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                var contact = contacts[index];
                return ListTile(
                  title: Text('${contact.firstName} ${contact.lastName}'),
                  subtitle: Text(contact.email),
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(contact.avatar),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}