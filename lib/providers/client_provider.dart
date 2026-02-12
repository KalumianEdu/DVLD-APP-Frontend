import 'package:flutter_riverpod/legacy.dart';
import 'package:userapp/models/client.dart';

class ClientNotifier extends StateNotifier<Client> {
  ClientNotifier() : super(Client());
  Client client = Client();

  void setPersonID(int personID) {
    client.setPersonID = personID;
    state = client;
  }

  int getPersonID() {
    return client.getPersonID;
  }

  void setRegistrationDate(String registrationDate) {
    client.ceatedAt = DateTime.parse(registrationDate);
    state = client;
  }

  DateTime getRegistrationDate() {
    return client.getCreatedAt;
  }

  void setClientID(int clientID) {
    client.clientID = clientID;
    state = client;
  }

  int getClientID() {
    return client.clientID;
  }

  void setPass(String pass) {
    client.setPass = pass;
    state = client;
  }

  String getPass() {
    return client.getPass;
  }

  String getName() {
    return client.getFirstName;
  }

  String getLastName() {
    return client.getLastName;
  }

  String getPhone() {
    return client.getPhone;
  }

  String getEmail() {
    return client.getEmail;
  }

  DateTime getDateCreated() {
    return client.getCreatedAt;
  }

  String getNationalNo() {
    return client.getNationalNo;
  }

  int getNationalityCountryID() {
    return client.nationalityCountryID;
  }

  String getDateOfBirth() {
    return client.getDateOfBirth;
  }

  int getGendor() {
    return client.getGendor;
  }

  String getAddress() {
    return client.address;
  }

  void loadClientInfo(
    int clientID,
    String firstName,
    String lastName,
    String dateCreated,
    String nationalNo,
    int nationalityCountryID,
    String dateOfBirth,
    int gendor,
    String address,
    String phone,
    String email,
  ) {
    client.loadData(
      clientID,
      firstName,
      lastName,
      dateCreated,
      nationalNo,
      nationalityCountryID,
      dateOfBirth,
      gendor,
      address,
      phone,
      email,
    );
  }
}

// Now ALL files access the same Client instance.
final clientProvider = StateNotifierProvider<ClientNotifier, Client>((ref) {
  return ClientNotifier();
});
