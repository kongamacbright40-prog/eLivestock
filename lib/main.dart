import 'package:flutter/material.dart';

import 'screens/vet_contacts_screen.dart'; //helps main.dart to know that vet_contact_screen exist

void main() {
  runApp(const MyApp()); //this is what helps the app to start
}

class MyApp extends StatelessWidget {
  //this isthe blueprint for the overall app
  const MyApp({super.key}); // it's constructor

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: VetContactsScreen());
  }
}
