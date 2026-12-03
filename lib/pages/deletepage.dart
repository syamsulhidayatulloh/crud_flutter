import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DeletePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Delete Data'),
      ),
      body: Center(
        child: Column(
          children: [
            Text('Delete Data'),
            ElevatedButton(
              onPressed: () async {
                var res =await http.delete(Uri.parse("https://reqres.in/api/users/1"),
                headers: {
                  "x-api-key":"reqres_0ab120d087bb4bdebbf21d6c03e74391"
                });
                if (res.statusCode == 204) {
                  print('Data deleted successfully');
                } else {
                  print('Failed to delete data');
                }
                print(res.body);
              },
              child: Text('Delete Data')
            ),
          ],
        ),
      ),
    );
  }
}