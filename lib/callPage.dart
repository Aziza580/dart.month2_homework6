import 'package:flutter/material.dart';

class CallPage extends StatelessWidget {
  const CallPage({super.key});

  @override
  Widget build(BuildContext context) {
    final calls = [
      {'name': 'Mom', 'time': '15:38'},//'icon': Icons.call_received
      {'name': 'Dodo Pizza', 'time': '20:09'},//'icon': Icons.call_received
      {'name': 'Amir', 'time': 'yesterday'},//'icon': Icons.call_received
      {'name': 'Monkey', 'time': '28 september'},//'icon': Icons.call_missed
    ];

   return Scaffold(
    appBar: AppBar(
      title: const Text('Calls'),
    ),
    body: ListView.builder(
      itemCount: calls.length,
      itemBuilder: (context, index) {
        final call = calls[index];

      return ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color.fromARGB(255, 113, 187, 248),
          child: Text(call['name']![0],//Первая буква имени
          style: const TextStyle(color: Color.fromARGB(255, 4, 75, 169)),
          ), 
        ),
        //Имя
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(call['name']!, style: const TextStyle(color: Color.fromARGB(255, 62, 62, 62)),
            ),
            Text(call['time']!, style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
        trailing: Icon(Icons.call_received, color: Colors.green,
        ),
      );
      },
      ),
   );
  }
  }