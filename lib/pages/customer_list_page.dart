import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../database/database_helper.dart';
import '../l10n/app_localizations.dart';

/// Author: Mahmoud Abou Salem
/// Topic: Customer list page
class CustomerListPage extends StatefulWidget {
  final bool isFrench;
  const CustomerListPage({super.key, this.isFrench = false});

  @override
  State<CustomerListPage> createState() => _CustomerListPageState();
}

class _CustomerListPageState extends State<CustomerListPage> {
  final DatabaseHelper _dbHelper = DatabaseHelper();
  List<Map<String, dynamic>> _customers = [];
  List<Map<String, dynamic>> _filteredCustomers = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadCustomers();
    _searchController.addListener(_filterCustomers);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadCustomers() async {
    final data = await _dbHelper.queryAllRows('customers');
    setState(() {
      _customers = data;
      _filteredCustomers = data;
    });
  }

  void _filterCustomers() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredCustomers = _customers.where((customer) {
        final name = customer['name']?.toString().toLowerCase() ?? '';
        final email = customer['email']?.toString().toLowerCase() ?? '';
        return name.contains(query) || email.contains(query);
      }).toList();
    });
  }

  Future<void> _onAddPressed() async {
    final prefs = await SharedPreferences.getInstance();
    final lastName = prefs.getString('last_customer_name');

    if (lastName != null && lastName.isNotEmpty) {
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(widget.isFrench ? 'Options d\'ajout de client' : 'Add Customer Options'),
          content: Text(widget.isFrench ? 'Souhaitez-vous copier les champs du client précédent ou commencer avec une page vide ?' : 'Would you like to copy the fields from the previous customer or start with a blank page?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _showCustomerDialog(prefill: {
                  'name': prefs.getString('last_customer_name') ?? '',
                  'email': prefs.getString('last_customer_email') ?? '',
                  'phone': prefs.getString('last_customer_phone') ?? '',
                  'address': prefs.getString('last_customer_address') ?? '',
                });
              },
              child: Text(widget.isFrench ? 'Copier le précédent' : 'Copy Previous'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _showCustomerDialog();
              },
              child: Text(widget.isFrench ? 'Commencer vide' : 'Start Blank'),
            ),
          ],
        ),
      );
    } else {
      _showCustomerDialog();
    }
  }

  void _showCustomerDialog({Map<String, dynamic>? customer, Map<String, dynamic>? prefill}) {
    final l10n = AppLocalizations(isFrench: widget.isFrench);
    final nameController = TextEditingController(text: customer?['name'] ?? prefill?['name'] ?? '');
    final emailController = TextEditingController(text: customer?['email'] ?? prefill?['email'] ?? '');
    final phoneController = TextEditingController(text: customer?['phone'] ?? prefill?['phone'] ?? '');
    final addressController = TextEditingController(text: customer?['address'] ?? prefill?['address'] ?? '');
    String? errorMessage;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(customer == null ? l10n.addCustomer : (widget.isFrench ? 'Modifier le client' : 'Edit Customer')),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (errorMessage != null) ...[
                  Text(errorMessage!, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                ],
                TextField(controller: nameController, decoration: InputDecoration(labelText: l10n.customerName)),
                TextField(controller: emailController, decoration: InputDecoration(labelText: l10n.customerEmail)),
                TextField(controller: phoneController, decoration: InputDecoration(labelText: l10n.customerPhone)),
                TextField(controller: addressController, decoration: InputDecoration(labelText: l10n.customerAddress)),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
            ElevatedButton(
              onPressed: () async {
                if (nameController.text.trim().isEmpty ||
                    emailController.text.trim().isEmpty ||
                    phoneController.text.trim().isEmpty ||
                    addressController.text.trim().isEmpty) {
                  setState(() {
                    errorMessage = l10n.errorAllFields;
                  });
                  return;
                }
                final row = {
                  'name': nameController.text.trim(),
                  'email': emailController.text.trim(),
                  'phone': phoneController.text.trim(),
                  'address': addressController.text.trim(),
                };
                if (customer == null) {
                  await _dbHelper.insert('customers', row);
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setString('last_customer_name', row['name'] as String);
                  await prefs.setString('last_customer_email', row['email'] as String);
                  await prefs.setString('last_customer_phone', row['phone'] as String);
                  await prefs.setString('last_customer_address', row['address'] as String);
                } else {
                  row['id'] = customer['id'];
                  await _dbHelper.update('customers', 'id', row);
                }
                if (!context.mounted) return;
                Navigator.pop(context);
                _loadCustomers();
              },
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteCustomer(int id) async {
    await _dbHelper.delete('customers', 'id', id);
    _loadCustomers();
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(widget.isFrench ? 'Aide - Page Clients' : 'Customer Page Help (Mahmoud Abou Salem)'),
        content: Text(
          widget.isFrench
              ? 'Bienvenue sur la page de gestion des clients !\n\n• Affichez tous les clients enregistrés.\n• Utilisez la barre de recherche pour filtrer.\n• Appuyez sur "Ajouter un client" pour en créer un.\n• Modifiez ou supprimez des clients existants.'
              : 'Welcome to the Customer Management Page!\n\n• View all registered customers in the list.\n• Use the search bar to filter by name or email.\n• Tap the add button to add a new customer.\n• Tap any customer to edit their details.\n• Use the delete icon to remove a customer.',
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
        title: Text(l10n.customerList),
        backgroundColor: Colors.blue.shade100,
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
                labelText: l10n.searchCustomers,
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: _filteredCustomers.isEmpty
                ? Center(child: Text(widget.isFrench ? 'Aucun client trouvé. Ajoutez-en un !' : 'No customers found. Add one!'))
                : ListView.builder(
                    itemCount: _filteredCustomers.length,
                    itemBuilder: (context, index) {
                      final c = _filteredCustomers[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: ListTile(
                          leading: const CircleAvatar(child: Icon(Icons.person)),
                          title: Text(c['name'] ?? ''),
                          subtitle: Text('Email: ${c['email']} | Phone: ${c['phone']}\nAddress: ${c['address']}'),
                          isThreeLine: true,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () => _showCustomerDialog(customer: c),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _deleteCustomer(c['id']),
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
        label: Text(l10n.addCustomer),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
