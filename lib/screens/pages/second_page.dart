import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:userapp/components/custom_countirs.dart';
import 'package:userapp/components/custom_elevated_button.dart';
import 'package:userapp/components/custom_text_form_field.dart';
import 'package:userapp/models/person.dart';
import 'package:userapp/providers/person_providers.dart';

class SecondPage extends ConsumerStatefulWidget {
  final GlobalKey<FormState> formKey;
  SecondPage({super.key, required this.formKey});

  @override
  ConsumerState<SecondPage> createState() => _SecondPage();
}

class _SecondPage extends ConsumerState<SecondPage>
    with AutomaticKeepAliveClientMixin<SecondPage> {
  @override
  bool get wantKeepAlive => true;

  // Variables
  int selectedCountries = 0;

  // Controllers
  final nationalNumCont = TextEditingController();
  final phoneCont = TextEditingController();
  final emailCont = TextEditingController();
  final addressCont = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final clsPersonProvider = ref.read(personProvider.notifier);
    final size = MediaQuery.of(context).size;
    super.build(context);
    print(size.width);
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(width: 2, color: Colors.grey),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: widget.formKey,
            child: ListView(
              physics: ScrollPhysics(),
              children: [
                // Note
                Container(
                  margin: EdgeInsets.only(bottom: 20),
                  child: Text(
                    'Please Provide \nYour Information Blew.',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                ),
                // Heading for "Please choose your nationality"
                Text('Nationality:', style: TextStyle(fontSize: 20)),
                Row(
                  children: [
                    // Drop Down for choosing Nationality
                    size.width <= 400
                        ? Flexible(
                            child: CustomCountries(
                              selectedCountry: selectedCountries,
                              customOnChanged: (value) {
                                selectedCountries = value as int;
                                print(selectedCountries);
                                clsPersonProvider.setNationalityCountryID(
                                  selectedCountries,
                                );
                              },
                            ),
                          )
                        : Container(
                            width: 300,
                            child: CustomCountries(
                              selectedCountry: selectedCountries,
                              customOnChanged: (value) {
                                selectedCountries = value as int;
                                print(selectedCountries);
                                clsPersonProvider.setNationalityCountryID(
                                  selectedCountries,
                                );
                              },
                            ),
                          ),
                  ],
                ),

                // Nationality Number / Passpors number
                Container(
                  margin: EdgeInsets.only(top: 20),
                  child: Row(
                    children: [
                      size.width <= 400
                          ? Expanded(
                              child: CustomTextFormField(
                                nameofForm: "National Number",
                                customCont: nationalNumCont,
                                customType: TextInputType.name,
                                customRegExp: RegExp(r"^[a-zA-Z0-9]+$"),
                                OnChanged: (value) {
                                  nationalNumCont.text = value;
                                  clsPersonProvider.setNationalNo(
                                    nationalNumCont.text.trim(),
                                  );
                                },
                                customValidator: (str) {
                                  if (str!.isEmpty ||
                                      str == "" ||
                                      str.length < 3) {
                                    return "Your National Number is not correct.";
                                  }
                                },
                              ),
                            )
                          : Flexible(
                              child: CustomTextFormField(
                                nameofForm: "National Number",
                                customCont: nationalNumCont,
                                customType: TextInputType.name,
                                customRegExp: RegExp(r"^[a-zA-Z0-9]+$"),
                                OnChanged: (value) {
                                  nationalNumCont.text = value;
                                  clsPersonProvider.setNationalNo(
                                    nationalNumCont.text.trim(),
                                  );
                                },
                                customValidator: (str) {
                                  if (str!.isEmpty || str == "") {
                                    return "Your 'National Number' is required.";
                                  } else if (str.length < 3) {
                                    return "Your National Number is not correct.";
                                  }
                                },
                              ),
                            ),
                    ],
                  ),
                ),

                // Email
                Container(
                  margin: EdgeInsets.only(top: 50),
                  child: CustomTextFormField(
                    nameofForm: "Enter your email",
                    customCont: emailCont,
                    customType: TextInputType.emailAddress,
                    customRegExp: RegExp(r'[a-zA-Z0-9@._-]'),
                    OnChanged: (value) {
                      emailCont.text = value.trim();
                      clsPersonProvider.setEmail(emailCont.text.trim());
                    },
                    customValidator: (email) {
                      final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w{2,}$');

                      if (email!.isEmpty || email == "") {
                        return "You should enter your 'Email' please.";
                      } else if (!regex.hasMatch(
                        email.toString().toLowerCase(),
                      )) {
                        return "Your Email is not in the correct format.";
                      }
                    },
                  ),
                ),

                // Phone
                Container(
                  margin: EdgeInsets.only(top: 20),
                  child: CustomTextFormField(
                    nameofForm: "Enter your phone number",
                    customCont: phoneCont,
                    customType: TextInputType.phone,
                    customRegExp: RegExp(r'^\+?[\d -.]+$'),
                    OnChanged: (value) {
                      phoneCont.text = value.trim();
                      clsPersonProvider.setPhone(phoneCont.text.trim());
                    },
                    customValidator: (phone) {
                      if (phoneCont.text.isEmpty || phoneCont.text == "") {
                        // First check empty or not
                        return "You should enter your 'Phone Number' ";
                      } else if (phoneCont.text.length > 13 ||
                          phoneCont.text.length < 10) {
                        // Second Check in true format
                        return "Your number is not correct";
                      }
                    },
                  ),
                ),

                // Address
                Container(
                  margin: EdgeInsets.only(top: 20),
                  child: CustomTextFormField(
                    nameofForm: "Enter your address",
                    customCont: addressCont,
                    customType: TextInputType.streetAddress,
                    customRegExp: RegExp(r'^[a-zA-Z0-9]+$'),
                    OnChanged: (value) {
                      addressCont.text = value;
                      clsPersonProvider.setAddress(addressCont.text.trim());
                    },
                    customValidator: (addressVal) {
                      if (addressVal!.isEmpty || addressVal == "") {
                        return "Your should enter your 'Address' please.";
                      } else if (addressVal.length < 10) {
                        return "Your 'Address' is not correct.";
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
