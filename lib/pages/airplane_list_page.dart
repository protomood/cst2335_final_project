import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../database/database_helper.dart';
import '../l10n/app_localizations.dart';

/// Author: Michael Muliro
/// Topic: Airplane List page
class AirplaneListPage extends StatefulWidget {
  final bool isFrench;
  const AirplaneListPage({super.key, this.isFrench = false});

  @override
  State<AirplaneListPage> createState() => _AirplaneListPageState();
}

class _AirplaneListPageState extends State<AirplaneListPage> {
  final DatabaseHelper _dbHelper = DatabaseHelper();
  List<Map<String, dynamic>> _airplanes = [];
  List<Map<String, dynamic>> _filteredAirplanes = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAirplanes();
    _searchController.addListener(_filterAirplanes);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadAirplanes() async {
    final data = await _dbHelper.queryAllRows('airplanes');
    setState(() {
      _airplanes = data;
      _filteredAirplanes = data;
    });
  }

  void _filterAirplanes() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredAirplanes = _airplanes.where((plane) {
        final model = plane['model']?.toString().toLowerCase() ?? '';
        final airline = plane['airline']?.toString().toLowerCase() ?? '';
        return model.contains(query) || airline.contains(query);
      }).toList();
    });
  }

  Future<void> _onAddPressed() async {
    final prefs = await SharedPreferences.getInstance();
    final lastModel = prefs.getString('last_airplane_model');

    if (lastModel != null && lastModel.isNotEmpty) {
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(widget.isFrench ? 'Options d\'ajout d\'avion' : 'Add Airplane Options'),
          content: Text(widget.isFrench ? 'Souhaitez-vous copier les champs de l\'avion précédent ou commencer avec une page vide ?' : 'Would you like to copy the fields from the previous airplane or start with a blank page?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _showAirplaneDialog(prefill: {
                  'model': prefs.getString('last_airplane_model') ?? '',
                  'capacity': prefs.getInt('last_airplane_capacity') ?? 0,
                  'airline': prefs.getString('last_airplane_airline') ?? '',
                  'registrationNumber': prefs.getString('last_airplane_reg') ?? '',
                });
              },
              child: Text(widget.isFrench ? 'Copier le précédent' : 'Copy Previous'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _showAirplaneDialog();
              },
              child: Text(widget.isFrench ? 'Commencer vide' : 'Start Blank'),
            ),
          ],
        ),
      );
    } else {
      _showAirplaneDialog();
    }
  }

  void _showAirplaneDialog({Map<String, dynamic>? airplane, Map<String, dynamic>? prefill}) {
    final l10n = AppLocalizations(isFrench: widget.isFrench);
    final modelController = TextEditingController(text: airplane?['model'] ?? prefill?['model'] ?? '');
    final capacityController = TextEditingController(text: airplane?['capacity']?.toString() ?? prefill?['capacity']?.toString() ?? '');
    final airlineController = TextEditingController(text: airplane?['airline'] ?? prefill?['airline'] ?? '');
    final regController = TextEditingController(text: airplane?['registrationNumber'] ?? prefill?['registrationNumber'] ?? '');
    String? errorMessage;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(airplane == null ? l10n.addAirplane : (widget.isFrench ? 'Modifier l\'avion' : 'Edit Airplane')),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (errorMessage != null) ...[
                  Text(errorMessage!, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                ],
                TextField(controller: modelController, decoration: InputDecoration(labelText: l10n.airplaneModel)),
                TextField(controller: capacityController, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l10n.airplaneCapacity)),
                TextField(controller: airlineController, decoration: InputDecoration(labelText: l10n.airplaneAirline)),
                TextField(controller: regController, decoration: InputDecoration(labelText: l10n.airplaneReg)),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
            ElevatedButton(
              onPressed: () async {
                if (modelController.text.trim().isEmpty ||
                    capacityController.text.trim().isEmpty ||
                    airlineController.text.trim().isEmpty ||
                    regController.text.trim().isEmpty) {
                  setState(() {
                    errorMessage = l10n.errorAllFields;
                  });
                  return;
                }
                final row = {
                  'model': modelController.text.trim(),
                  'capacity': int.tryParse(capacityController.text.trim()) ?? 0,
                  'airline': airlineController.text.trim(),
                  'registrationNumber': regController.text.trim(),
                };
                if (airplane == null) {
                  await _dbHelper.insert('airplanes', row);
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setString('last_airplane_model', row['model'] as String);
                  await prefs.setInt('last_airplane_capacity', row['capacity'] as int);
                  await prefs.setString('last_airplane_airline', row['airline'] as String);
                  await prefs.setString('last_airplane_reg', row['registrationNumber'] as String);
                } else {
                  row['id'] = airplane['id'];
                  await _dbHelper.update('airplanes', 'id', row);
                }
                if (!context.mounted) return;
                Navigator.pop(context);
                _loadAirplanes();
              },
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteAirplane(int id) async {
    await _dbHelper.delete('airplanes', 'id', id);
    _loadAirplanes();
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(widget.isFrench ? 'Aide - Page Avions' : 'Airplane Page Help (Michael Muliro)'),
        content: Text(
          widget.isFrench
              ? 'Bienvenue sur la page des avions !\n\n• Consultez tous les avions disponibles.\n• Recherchez par modèle ou compagnie.\n• Ajoutez de nouveaux avions.\n• Modifiez ou supprimez des enregistrements.'
              : 'Welcome to the Airplane List Page!\n\n• View all available airplanes.\n• Use search to filter by model or airline.\n• Add new airplanes using the add button.\n• Edit or delete existing airplane records.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(widget.isFrench ? 'Compris' : 'Got it'))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations(isFrench: widget.isFrench);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.airplaneList),
        backgroundColor: Colors.green.shade100,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: _showHelpDialog,
            tooltip: l10n.help,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: l10n.searchAirplanes,
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: _filteredAirplanes.isEmpty
                ? Center(child: Text(widget.isFrench ? 'Aucun avion trouvé. Ajoutez-en un !' : 'No airplanes found. Add one!'))
                : ListView.builder(
              itemCount: _filteredAirplanes.length,
              itemBuilder: (context, index) {
                final p = _filteredAirplanes[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.airplanemode_active)),
                    title: Text('${p['model']} (${p['airline']})'),
                    subtitle: Text('Capacity: ${p['capacity']} | Reg: ${p['registrationNumber']}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _showAirplaneDialog(airplane: p),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteAirplane(p['id']),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _onAddPressed,
        icon: const Icon(Icons.add),
        label: Text(l10n.addAirplane),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
