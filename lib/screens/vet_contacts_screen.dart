import 'package:flutter/material.dart'; //importting tools so dart can recognise syntax like Scaoffold, Text...

import '../models/vet_contact.dart';
import '../data/vet_contacts_data.dart';

class VetContactsScreen extends StatefulWidget {
  //creating the blueprint for the screen and stateless means the screen can not be change once it's drawn
  const VetContactsScreen({super.key}); //we have the contructor, thid tell us how the screen is suppose to be created from the blueprint

  @override //there is already a build in method for screen blueprint and i'm just replacing it with my own version
  State<VetContactsScreen> createState() => _VetContactsScreenState();
}

class _VetContactsScreenState extends State<VetContactsScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final query = _query.trim().toLowerCase();
    final results = vetContacts.where((vet) {
      return vet.name.toLowerCase().contains(query) ||
          vet.description.toLowerCase().contains(query) ||
          vet.area.toLowerCase().contains(query) ||
          _roleLabel(vet.role).toLowerCase().contains(query);
    }).toList();
    // basically setting up the building process of the widget
    return Scaffold(
      // scaffold id the frame of the page it gives you ready-made spots to fil in
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAF8F3),
        toolbarHeight: 76,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Find a vet',
              style: TextStyle(
                color: Color(0xFF1B5E20),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Local veterinary & extension services',
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),
          ],
        ),
      ), //this is to set the heading of the page, thats the main title
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _query = value;
                });
              },
              decoration: const InputDecoration(
                hintText: 'Search vets, clinics or towns',
                prefixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(14)),
                ),
              ),
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? const Center(
                    child: Text(
                      'No vets match your search.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black54, fontSize: 15),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final vet = results[index];
                      return VetCard(vet: vet);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class VetCard extends StatelessWidget {
  const VetCard({
    super.key,
    required this.vet,
  }); //showing the card what a vet must contain

  final VetContact vet;

  @override
  Widget build(BuildContext context) {
    return Container(
      // container is the box widget contaning the vetcard
      margin: const EdgeInsets.only(bottom: 12), // the space between each card
      padding: const EdgeInsets.all(14), //Padding is space inside the box, between the border and the text. .all(14) adds 14 pixels on every side
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            vet.name,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(_roleLabel(vet.role)),

          const SizedBox(height: 8),
          Text(vet.description),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 16),
              const SizedBox(width: 4),
              Text(vet.area),
            ],
          ),
        ],
      ),
    );
  }
}

String _roleLabel(VetRole role) {
  switch (role) {
    case VetRole.vet:
      return 'Vet';
    case VetRole.clinic:
      return 'Clinic';
    case VetRole.extensionOfficer:
      return 'Extension officer';
    case VetRole.agrovet:
      return 'Agrovet';
  }
}
