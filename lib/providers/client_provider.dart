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
}

// Now ALL files access the same Client instance.
final clientProvider = StateNotifierProvider<ClientNotifier, Client>((ref) {
  return ClientNotifier();
});
