import 'package:flutter/material.dart';
import 'l10n/app_localizations.dart';
import 'pages/customer_list_page.dart';
import 'pages/airplane_list_page.dart';
import 'pages/reservation_list_page.dart';
import 'pages/flight_list_page.dart';

void main() {
  runApp(const FlightBookingApp());
}

/// CST2335 Final Project: Flight Booking & Management System
class FlightBookingApp extends StatefulWidget {
  const FlightBookingApp({super.key});

  @override
  State<FlightBookingApp> createState() => _FlightBookingAppState();
}

class _FlightBookingAppState extends State<FlightBookingApp> {
  bool _isFrench = false;

  void _toggleLanguage() {
    setState(() {
      _isFrench = !_isFrench;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CST2335 Flight Booking System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: DashboardPage(
        isFrench: _isFrench,
        onToggleLanguage: _toggleLanguage,
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  final bool isFrench;
  final VoidCallback onToggleLanguage;

  const DashboardPage({
    super.key,
    required this.isFrench,
    required this.onToggleLanguage,
  });

  void _showGlobalHelpDialog(BuildContext context) {
    final l10n = AppLocalizations(isFrench: isFrench);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.aboutProject),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Project: Flight Booking & Management System\n'),
              const Text('Team Members & Assigned Topics:'),
              const Text('• Mahmoud Abou Salem: Customer list page'),
              const Text('• Michael Muliro: Airplane List page'),
              const Text('• Avin Malik: Reservation list page'),
              const Text('• Nissen Sandigu: Flight list page\n'),
              const Text('Instructions:'),
              Text(isFrench
                  ? 'Appuyez sur une carte pour ouvrir la page de gestion. Chaque page utilise des bases de données / SQL régulier, Ajout/Modification/Suppression, recherche et aide personnalisée.'
                  : 'Tap any card on the dashboard to open the respective management page. Each page features regular SQL database storage, Add/Edit/Delete, search filtering, and custom help.'),
              if (isFrench) ...[
                const SizedBox(height: 10),
                const Text('Prise en charge du français activée !'),
              ]
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations(isFrench: isFrench);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.dashboardTitle),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          TextButton.icon(
            onPressed: onToggleLanguage,
            icon: const Icon(Icons.language),
            label: Text(isFrench ? 'EN' : 'FR', style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          IconButton(
            icon: const Icon(Icons.help),
            onPressed: () => _showGlobalHelpDialog(context),
            tooltip: l10n.aboutProject,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.systemTitle,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.selectModule,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.7,
                children: [
                  _DashboardCard(
                    title: l10n.customers,
                    icon: Icons.people,
                    color: Colors.blue.shade100,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CustomerListPage(isFrench: isFrench)),
                      );
                    },
                  ),
                  _DashboardCard(
                    title: l10n.airplanes,
                    icon: Icons.airplanemode_active,
                    color: Colors.green.shade100,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AirplaneListPage(isFrench: isFrench)),
                      );
                    },
                  ),
                  _DashboardCard(
                    title: l10n.reservations,
                    icon: Icons.book_online,
                    color: Colors.orange.shade100,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ReservationListPage(isFrench: isFrench)),
                      );
                    },
                  ),
                  _DashboardCard(
                    title: l10n.flights,
                    icon: Icons.flight_takeoff,
                    color: Colors.purple.shade100,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => FlightListPage(isFrench: isFrench)),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _DashboardCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.indigo.shade800),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
