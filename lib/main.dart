import 'package:evently_app/eventDetails.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Evently());
}

class Evently extends StatelessWidget {
  const Evently({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Eventdetails(
        event: Event(id: 1, title: '', description: '', date: DateTime.now()),
      ),
    );
  }
}

class Event {
  int id;
  String title;
  String description;
  DateTime date;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
  });
}
