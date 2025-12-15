//import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:userapp/models/person.dart';

class PersonNotifier extends StateNotifier<Person> {
  PersonNotifier() : super(Person());
  Person person = Person();

  void setFirstName(String firstName) {
    person.setFirstName = firstName;
    state = person;
  }

  void setSecondName(String secondName) {
    person.setSecondName = secondName;
    state = person;
  }

  void setThirdName(String thirdName) {
    person.setThirdName = thirdName;
    state = person;
  }

  void setLastName(String lastName) {
    person.setLastName = lastName;
    state = person;
  }

  void setDateBirth(String dateBirth) {
    person.setDateBirth = dateBirth;
    state = person;
  }

  void setGender(int gender) {
    person.setGender = gender;
    state = person;
  }

  void setPhone(String phone) {
    person.setPhone = phone;
    state = person;
  }

  void setEmail(String email) {
    person.setEmail = email;
    state = person;
  }

  void setNationalityCountryID(int nationalityCountryID) {
    person.setNationalityCountryID = nationalityCountryID;
    state = person;
  }

  void setNationalNo(String nationalNo) {
    person.setNationalNo = nationalNo;
    state = person;
  }

  void setAddress(String address) {
    person.setAddress = address;
    state = person;
  }
}

// Now ALL files access the same Person instance.
final personProvider = StateNotifierProvider<PersonNotifier, Person>((ref) {
  return PersonNotifier();
});
