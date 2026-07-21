import 'package:flutter/material.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key, required this.email});
  final String email;
  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final nameController = TextEditingController();
  String typedText = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          SizedBox(height: 12),
          TextField(
            controller: nameController,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Enter YOur Name',
              labelText: 'Name',
            ),
            onChanged: (value) {
              setState(() {
                typedText = value;
              });
            },
          ),
          SizedBox(height: 12),

          Text('Your Typed Text is $typedText'),
          Text('Your email is ${widget.email}'),
        ],
      ),
    );
  }
}
