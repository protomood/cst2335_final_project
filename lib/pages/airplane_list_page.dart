import 'package:flutter/material.dart';

/// Author: Michael Muliro
/// Topic: Airplane List page (Stub for git workflow)
class AirplaneListPage extends StatelessWidget {
  final bool isFrench;
  const AirplaneListPage({super.key, this.isFrench = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isFrench ? 'Liste des avions (Michael)' : 'Airplane List (Michael Muliro)'),
        backgroundColor: Colors.green.shade100,
      ),
      body: Center(
        child: Text(isFrench ? 'Page des avions de Michael (À pousser par Michael)' : 'Michael\'s Airplane Page (To be pushed by Michael)'),
      ),
    );
  }
}
