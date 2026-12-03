import 'package:flutter/material.dart';

/// Author: Nissen Sandigu
/// Topic: Flight list page (Stub for git workflow)
class FlightListPage extends StatelessWidget {
  final bool isFrench;
  const FlightListPage({super.key, this.isFrench = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isFrench ? 'Liste des vols (Nissen)' : 'Flight List (Nissen Sandigu)'),
        backgroundColor: Colors.purple.shade100,
      ),
      body: Center(
        child: Text(isFrench ? 'Page des vols de Nissen (À pousser par Nissen)' : 'Nissen\'s Flight Page (To be pushed by Nissen)'),
      ),
    );
  }
}
