class Person {
  String firstName = 'Ali';
  String secondName = '';
  String thirdName = '';
  String lastName = '';
  String dateOfBirth = '';
  //DateTime dateBirth = DateTime.now();
  int gender = 0;

  //Second Section
  int nationalityCountryID = 1;
  String nationalNo = '';
  String phone = '';
  String email = '';
  String address = '';

  // igonore
  String imagePath = '';

  // Properties
  set setFirstName(String firstName) {
    this.firstName = firstName;
  }

  String get getFirstName {
    return firstName;
  }

  set setSecondName(String secondName) {
    this.secondName = secondName;
  }

  String get getSecondName {
    return secondName;
  }

  set setThirdName(String thirdName) {
    this.thirdName = thirdName;
  }

  String get getThirdName {
    return thirdName;
  }

  set setLastName(String lastName) {
    this.lastName = lastName;
  }

  String get getLastName {
    return lastName;
  }

  set setDateBirth(String dateOfBirth) {
    this.dateOfBirth = dateOfBirth;
  }

  String get getDateBirth {
    return dateOfBirth;
  }

  set setGender(int gender) {
    this.gender = gender;
  }

  int get getGender {
    return gender;
  }

  set setPhone(String phone) {
    this.phone = phone;
  }

  String get getPhone {
    return phone;
  }

  set setEmail(String email) {
    this.email = email;
  }

  String get getEmail {
    return email;
  }

  set setNationalityCountryID(int nationalityCountryID) {
    this.nationalityCountryID = nationalityCountryID;
  }

  int get getNationalityCountryID {
    return nationalityCountryID;
  }

  set setNationalNo(String nationalNo) {
    this.nationalNo = nationalNo;
  }

  String get getNationalNo {
    return nationalNo;
  }

  set setAddress(String address) {
    this.address = address;
  }

  String get getAddress {
    return address;
  }

  // Converstion to JSON
  Map<String, dynamic> toMap() {
    return {
      "nationalNo": nationalNo,
      "firstName": firstName,
      "secondName": secondName,
      "thirdName": thirdName,
      "lastName": lastName,
      "dateOfBirth": dateOfBirth,
      "gendor": 0,
      "address": address,
      "phone": phone,
      "email": email,
      "nationalityCountryID": nationalityCountryID,
      "imagePath": "imagePath",
    };
  }
}
