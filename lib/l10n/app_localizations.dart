/// Localization helper for English and French support in CST2335 Final Project
class AppLocalizations {
  final bool isFrench;

  AppLocalizations({required this.isFrench});

  // Dashboard
  String get dashboardTitle => isFrench ? 'Tableau de bord CST2335' : 'CST2335 Dashboard';
  String get systemTitle => isFrench ? 'Système de gestion des vols' : 'Flight Management System';
  String get selectModule => isFrench ? 'Sélectionnez un module pour gérer les enregistrements :' : 'Select a module below to manage records:';
  String get customers => isFrench ? 'Clients\n(Mahmoud Abou Salem)' : 'Customers\n(Mahmoud Abou Salem)';
  String get airplanes => isFrench ? 'Avions\n(Michael Muliro)' : 'Airplanes\n(Michael Muliro)';
  String get reservations => isFrench ? 'Réservations\n(Avin Malik)' : 'Reservations\n(Avin Malik)';
  String get flights => isFrench ? 'Vols\n(Nissen Sandigu)' : 'Flights\n(Nissen Sandigu)';
  String get aboutProject => isFrench ? 'À propos du projet' : 'About Project';

  // Common actions & fields
  String get search => isFrench ? 'Rechercher' : 'Search';
  String get add => isFrench ? 'Ajouter' : 'Add';
  String get edit => isFrench ? 'Modifier' : 'Edit';
  String get delete => isFrench ? 'Supprimer' : 'Delete';
  String get save => isFrench ? 'Enregistrer' : 'Save';
  String get cancel => isFrench ? 'Annuler' : 'Cancel';
  String get help => isFrench ? 'Aide' : 'Help';
  String get close => isFrench ? 'Fermer' : 'Close';
  String get errorAllFields => isFrench ? 'Erreur : Tous les champs sont obligatoires !' : 'Error: All fields are required!';

  // Customer Page
  String get customerList => isFrench ? 'Liste des clients (Mahmoud)' : 'Customer List (Mahmoud Abou Salem)';
  String get searchCustomers => isFrench ? 'Rechercher des clients' : 'Search Customers';
  String get addCustomer => isFrench ? 'Ajouter un client' : 'Add Customer';
  String get customerName => isFrench ? 'Nom' : 'Name';
  String get customerEmail => isFrench ? 'Courriel' : 'Email';
  String get customerPhone => isFrench ? 'Téléphone' : 'Phone';
  String get customerAddress => isFrench ? 'Adresse' : 'Address';

  // Airplane Page
  String get airplaneList => isFrench ? 'Liste des avions (Michael)' : 'Airplane List (Michael Muliro)';
  String get searchAirplanes => isFrench ? 'Rechercher des avions' : 'Search Airplanes';
  String get addAirplane => isFrench ? 'Ajouter un avion' : 'Add Airplane';
  String get airplaneModel => isFrench ? 'Modèle (ex. Boeing 737)' : 'Model (e.g. Boeing 737)';
  String get airplaneCapacity => isFrench ? 'Capacité' : 'Capacity';
  String get airplaneAirline => isFrench ? 'Compagnie aérienne' : 'Airline';
  String get airplaneReg => isFrench ? 'Numéro d\'immatriculation' : 'Registration Number';

  // Reservation Page
  String get reservationList => isFrench ? 'Liste des réservations (Avin)' : 'Reservation List (Avin Malik)';
  String get searchReservations => isFrench ? 'Rechercher des réservations' : 'Search Reservations';
  String get addReservation => isFrench ? 'Ajouter une réservation' : 'Add Reservation';
  String get reservationName => isFrench ? 'Nom de la réservation' : 'Reservation Name';
  String get seatNumber => isFrench ? 'Numéro de siège (ex. 12A)' : 'Seat Number (e.g. 12A)';
  String get bookingDate => isFrench ? 'Date de réservation (AAAA-JJ-MM)' : 'Booking Date (YYYY-MM-DD)';

  // Flight Page
  String get flightList => isFrench ? 'Liste des vols (Nissen)' : 'Flight List (Nissen Sandigu)';
  String get searchFlights => isFrench ? 'Rechercher des vols' : 'Search Flights';
  String get addFlight => isFrench ? 'Ajouter un vol' : 'Add Flight';
  String get flightNumber => isFrench ? 'Numéro de vol (ex. AC882)' : 'Flight Number (e.g. AC882)';
  String get origin => isFrench ? 'Origine (ex. YOW)' : 'Origin (e.g. YOW)';
  String get destination => isFrench ? 'Destination (ex. YYZ)' : 'Destination (e.g. YYZ)';
  String get departureTime => isFrench ? 'Heure de départ' : 'Departure Time';
  String get status => isFrench ? 'Statut (À l\'heure, Retardé...)' : 'Status (On Time, Delayed, etc.)';
}
