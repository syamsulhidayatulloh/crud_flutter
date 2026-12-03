import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/getpage');
              },
              child:Text('Pindah keGet Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/postpage');
              },
              child:Text('Pindah ke Post Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/putpage');
              },
              child:Text('Pindah ke Put Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/patchpage');
              },
              child:Text('Pindah ke Patch Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/deletepage');
              },
              child:Text('Pindah ke Delete Page'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/contactlist');
              },
              child:Text('Pindah ke Contact List Page'),
            ),
          ],
        ),
      ),
    );
  }
}