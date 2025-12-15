class Client {
  int clientID = 0;
  int personID = 0;
  String pass = "";
  DateTime ceatedAt = DateTime.now();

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

  Map<String, dynamic> toMap() {
    return {
      "personID": personID,
      "pass": pass,
      "createdAt": DateTime.now().toIso8601String(),
    };
  }
}
