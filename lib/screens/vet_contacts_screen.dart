import 'package:flutter/material.dart'; //importting tools so dart can recognise syntax like Scaoffold, Text...

import '../data/vet_contacts_data.dart';

class VetContactsScreen extends StatelessWidget {
  //creating the blueprint for the screen and stateless means the screen can not be change once it's drawn
  const VetContactsScreen({super.key}); //we have the contructor, thid tell us how the screen is suppose to be created from the blueprint

  @override //there is already a build in method for screen blueprint and i'm just replacing it with my own version
  Widget build(BuildContext context) {
    // basically setting up the building process of the widget
    return Scaffold(
      // scaffold id the frame of the page it gives you ready-made spots to fil in
      appBar: AppBar(
        title: const Text('Find a Vet'),
      ), //this is to set the heading of the page, thats the main title
      body: ListView.builder(
        itemCount: vetContacts.length,
        itemBuilder: (context, index) {
          final vet = vetContacts[index];
          return ListTile(title: Text(vet.name), subtitle: Text(vet.area));
        },
      ),
    );
  }
}
