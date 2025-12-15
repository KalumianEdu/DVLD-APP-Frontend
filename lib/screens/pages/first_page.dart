import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:userapp/components/custom_text_form_field.dart';

import 'package:userapp/components/custom_elevated_button.dart';

import 'package:userapp/models/person.dart';
import 'package:userapp/providers/person_providers.dart';

class FirstPage extends ConsumerStatefulWidget {
  final GlobalKey<FormState> formKey;
  final PageController pageCont;
  const FirstPage({super.key, required this.pageCont, required this.formKey});
  @override
  ConsumerState<FirstPage> createState() => _FirstPage();
}

class _FirstPage extends ConsumerState<FirstPage>
    with AutomaticKeepAliveClientMixin<FirstPage> {
  @override
  bool get wantKeepAlive => true;

  // Controllers
  final firstCont = TextEditingController();
  final secondCont = TextEditingController();
  final thirdCont = TextEditingController();
  final lastCont = TextEditingController();

  String birthdate = "";
  bool male = true;
  bool female = false;

  bool isAtLeast18(String dateString) {
    final birthDate = DateTime.parse(dateString); // yyyy-MM-dd
    final today = DateTime.now();

    final adultDate = DateTime(today.year - 18, today.month, today.day);

    return birthDate.isBefore(adultDate) ||
        birthDate.isAtSameMomentAs(adultDate);
  }

  Future<void> pickBirthDate(BuildContext context) async {
    final clsPersonProvider = ref.read(personProvider.notifier);

    final DateTime? date = await showDatePicker(
      context: context,

      initialDate: DateTime(2000), // default
      firstDate: DateTime(1900), // oldest birth year
      lastDate: DateTime.now(), // cannot pick future
    );

    if (date != null) {
      // Use the selected date\

      setState(() {
        birthdate = date.year.toString();
        birthdate +=
            "-${(date.month <= 9 ? "0${date.month.toString()}" : date.month.toString())}";
        birthdate +=
            '-${(date.day <= 9 ? "0${date.month.toString()}" : date.day.toString())}';
        clsPersonProvider.setDateBirth(birthdate);
      });
    }
  }

  void showSnackBarWithTitle(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // Provider
    //final custompersonProvider = ref.watch(personProvider.notifier).person.firstName;
    final clsPersonProvider = ref.read(personProvider.notifier);

    super.build(context);
    return Form(
      key: widget.formKey,
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          border: Border.all(width: 2, color: Colors.grey),
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListView(
          physics: ScrollPhysics(),
          //crossAxisAlignment: CrossAxisAlignment.start,
          //mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Form of Text Fields
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Enter Your Information:",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                GridView(
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    childAspectRatio: 2.4,
                  ),

                  children: [
                    // Firs Name
                    CustomTextFormField(
                      nameofForm: "First Name",
                      customCont: firstCont,
                      customType: TextInputType.name,
                      customRegExp: RegExp(r'[a-zA-Z]'),
                      OnChanged: (value) {
                        firstCont.text = value;
                        clsPersonProvider.setFirstName(firstCont.text.trim());
                      },
                      customValidator: (str) {
                        if (str!.isEmpty || str == "" || str.length < 3) {
                          return "Your 'First Name' should not be empty.";
                        }
                      },
                    ),
                    // Second Name
                    CustomTextFormField(
                      nameofForm: "Second Name (optional)",
                      customCont: secondCont,
                      customType: TextInputType.name,
                      customRegExp: RegExp(r'[a-zA-Z]'),
                      OnChanged: (value) {
                        secondCont.text = value;
                        clsPersonProvider.setSecondName(secondCont.text.trim());
                      },
                    ),
                    // Third Name
                    CustomTextFormField(
                      nameofForm: "Third Name (optional)",
                      customCont: thirdCont,
                      customType: TextInputType.name,
                      customRegExp: RegExp(r'[a-zA-Z]'),
                      OnChanged: (value) {
                        thirdCont.text = value;
                        clsPersonProvider.setThirdName(thirdCont.text.trim());
                      },
                    ),
                    // Last Name
                    CustomTextFormField(
                      nameofForm: "Last Name",
                      customCont: lastCont,
                      customType: TextInputType.name,
                      customRegExp: RegExp(r'[a-zA-Z]'),
                      OnChanged: (value) {
                        lastCont.text = value;
                        clsPersonProvider.setLastName(lastCont.text.trim());
                      },
                      customValidator: (str) {
                        if (str!.isEmpty || str == "" || str.length < 3) {
                          return "Your 'Last Name' should not be empty.";
                        }
                      },
                    ),
                  ],
                ),
                SizedBox(height: 25),

                // Pick your date
                Text(
                  "Enter Your Age:",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    FormField(
                      validator: (dataBirth) {
                        if (birthdate.isEmpty || birthdate == "") {
                          showSnackBarWithTitle("Please enter your birthday");
                          return "Please enter your birthday";
                        } else if (!isAtLeast18(birthdate)) {
                          showSnackBarWithTitle(
                            "You are not able due to your age",
                          );
                          return "You are not able due to your age";
                        }
                      },
                      builder: (state) {
                        return TextButton(
                          onPressed: () {
                            pickBirthDate(context);
                            clsPersonProvider.setDateBirth(birthdate);
                          },
                          child: Text("Pick Birthdate"),
                        );
                      },
                    ),

                    Container(
                      margin: EdgeInsets.only(right: 5),
                      child: Text(birthdate),
                    ),
                  ],
                ),
                SizedBox(height: 20),

                // Select you Gender
                Text(
                  "Select Your Gender:",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                Row(
                  children: [
                    Radio(
                      splashRadius: 10,
                      value: true,
                      groupValue: male,
                      activeColor: Colors.red,
                      onChanged: (value) {
                        setState(() {
                          male = true;
                          female = false;
                        });
                        clsPersonProvider.setGender(0);
                      },
                    ),
                    Text("Male"),
                    Radio(
                      activeColor: Colors.red,

                      splashRadius: 10,
                      value: true,
                      groupValue: female,
                      onChanged: (value) {
                        setState(() {
                          male = false;
                          female = true;
                        });
                        clsPersonProvider.setGender(0);
                      },
                    ),
                    Text("Female"),
                  ],
                ),
                SizedBox(height: 50),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
