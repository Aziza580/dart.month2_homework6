import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final contacts = [
      {'name': 'Omurbek'},
      {'name': 'Ademi'},
      {'name': 'Flutter teacher'},
      {'name': 'Aizada'},
      {'name': 'Akylai'},
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text('Contacts'),
      ),
      body: ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        final contact = contacts[index];

      return ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color.fromARGB(255, 113, 187, 248),
          child: Text(contact['name']![0],//Первая буква имени
          style: const TextStyle(color: Color.fromARGB(255, 4, 75, 169)),
          ), 
        ),
        //Имя
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(contact['name']!, style: const TextStyle(color: Color.fromARGB(255, 27, 27, 27)),
            ),
            Text('online', style: const TextStyle(color: Color(0xFF2AABEE),),
            ),
          ],
        ),
      );
      },
      ),
    );
  }
}