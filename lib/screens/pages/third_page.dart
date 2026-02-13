import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:userapp/components/custom_text_form_field.dart';
import 'package:userapp/providers/client_provider.dart';
import 'package:userapp/providers/person_providers.dart';

class ThirdPage extends ConsumerStatefulWidget {
  final GlobalKey<FormState> thirdformKey;
  ThirdPage({super.key, required this.thirdformKey});
  @override
  ConsumerState<ThirdPage> createState() => _ThirdPage();
}

class _ThirdPage extends ConsumerState<ThirdPage> {
  // Variables

  // Controllers
  final passCont = TextEditingController();
  final confirmPassCont = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final clsPersonProvider = ref.read(personProvider.notifier);
    final clsClientProvider = ref.read(clientProvider.notifier);

    final size = MediaQuery.of(context).size;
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
            key: widget.thirdformKey,
            child: ListView(
              physics: ScrollPhysics(),
              children: [
                // Note
                Container(
                  margin: EdgeInsets.only(bottom: 20),
                  child: Text(
                    'Final Step.',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                ),

                // Pass
                CustomTextFormField(
                  nameofForm: "Enter a strong passowrd",
                  customCont: passCont,
                  customType: TextInputType.visiblePassword,
                  customRegExp: RegExp(r'[a-zA-Z0-9!@#\$%&*]'),
                  OnChanged: (value) {
                    passCont.text = value;
                    print(passCont.text);

                    clsClientProvider.setPass(passCont.text.trim());
                  },
                  customValidator: (passVal) {
                    if (passCont.text.isEmpty || passCont.text == "") {
                      return "You should enter 'Password'.";
                    } else if (passVal!.length < 6) {
                      return "Password is too short.";
                    }
                  },
                ),

                // Confirm Pass
                Container(
                  margin: EdgeInsets.only(top: 20),
                  child: CustomTextFormField(
                    nameofForm: "Confirm your password",
                    customCont: confirmPassCont,
                    customType: TextInputType.visiblePassword,
                    customRegExp: RegExp(r'[a-zA-Z0-9!@#\$%&*]'),
                    OnChanged: (value) {
                      confirmPassCont.text = value;
                    },
                    customValidator: (confPassVal) {
                      if (confirmPassCont.text != passCont.text) {
                        return "Password is not match.";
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
