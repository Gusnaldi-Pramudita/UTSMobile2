import 'package:flutter/material.dart';

void main() {
  runApp(const MyWowo());
}

class MyWowo extends StatelessWidget {
  const MyWowo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('My Wowo')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 200,
                height: 200,
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: const Center(
                  child: Text(
                    'Kamu Gila',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Column(
                children: List.generate(
                  3,
                  (i) => Padding(
                    padding: const EdgeInsets.all(4),
                    child: Text('Kamu Yang Gila ${i + 1}'),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.star, color: Colors.pink),
                  SizedBox(width: 11),
                  Text('Kamu Gila Banget', style: TextStyle(fontSize: 20)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
