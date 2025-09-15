import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text('Malang', style: TextStyle(fontSize: 50)),
              Text('25\u00B0', style: TextStyle(fontSize: 120)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  cuaca('Minggu', Icons.sunny, '20\u00B0C'),
                  cuaca('Senin', Icons.cloudy_snowing, '23\u00B0C'),
                  cuaca('Selasa', Icons.cloud, '22\u00B0C'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Container cuaca(String hari, IconData icon, String suhu) {
  return Container(
    child: Column(
      children: [
        Text(hari, style: TextStyle(fontSize: 20)),
        SizedBox(height: 10),
        Icon(icon, size: 40),
        SizedBox(height: 10),
        Text(suhu, style: TextStyle(fontSize: 20)),
      ],
    ),
  );
}
