import 'package:intl/intl.dart';

class Client {
  int clientID = 0;
  int personID = 0;
  String pass = "";
  DateTime ceatedAt = DateTime.now();
  String nationalNo = '';
  String nationality = '';
  String firstName = '';
  String secondName = '';
  String thirdName = '';
  String lastName = '';
  String dateOfBirth = '';
  int gendor = -1;
  String address = '';
  String phone = '';
  String email = '';
  int nationalityCountryID = -1;
  String imagePath = '';

  // Rember to do the constructor
  void loadData(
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
    this.clientID = clientID;
    this.firstName = firstName;
    this.lastName = lastName;
    this.ceatedAt = DateFormat(
      "mm/dd/yyyy",
    ).parse(dateCreated); // you should format it
    this.nationalNo = nationalNo;
    this.nationalityCountryID = nationalityCountryID;
    this.dateOfBirth = dateOfBirth;
    this.gendor = gendor;
    this.address = address;
    this.phone = phone;
    this.email = email;
  }

  // Properties

  set setPersonID(int personID) {
    this.personID = personID;
  }

  int get getPersonID {
    return personID;
  }

  set setPass(String pass) {
    this.pass = pass;
  }

  String get getPass {
    return pass;
  }

  set setCreatedAt(DateTime createdAt) {
    this.ceatedAt = createdAt;
  }

  DateTime get getCreatedAt {
    return ceatedAt;
  }

  // Now Handle all the part that need in the profile or others
  String get getFirstName {
    return firstName;
  }

  String get getLastName {
    return lastName;
  }

  String get getPhone {
    return phone;
  }

  String get getEmail {
    return email;
  }

  int get getClientID {
    return clientID;
  }

  DateTime get getDateCreated {
    return ceatedAt;
  }

  String get getNationalNo {
    return nationalNo;
  }

  int get getNationalityCountryID {
    return this.nationalityCountryID;
  }

  String get getDateOfBirth {
    return dateOfBirth;
  }

  int get getGendor {
    return gendor;
  }

  String get getAddress {
    return address;
  }

  Map<String, dynamic> toMap() {
    String dateCreated = DateTime.now().toString();
    print("------------------");
    print(pass);
    return {"personID": personID, "password": pass, "dateCreated": dateCreated};
  }
}
