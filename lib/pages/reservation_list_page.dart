import 'package:flutter/material.dart';

/// Author: Avin Malik
/// Topic: Reservation list page (Stub for git workflow)
class ReservationListPage extends StatelessWidget {
  final bool isFrench;
  const ReservationListPage({super.key, this.isFrench = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isFrench ? 'Liste des réservations (Avin)' : 'Reservation List (Avin Malik)'),
        backgroundColor: Colors.orange.shade100,
      ),
      body: Center(
        child: Text(isFrench ? 'Page des réservations d\'Avin (À pousser par Avin)' : 'Avin\'s Reservation Page (To be pushed by Avin)'),
      ),
    );
  }
}
