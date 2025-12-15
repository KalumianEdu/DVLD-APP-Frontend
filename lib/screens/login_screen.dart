import 'package:flutter/material.dart';

// components
import 'package:userapp/components/custom_elevated_button.dart';
import 'package:userapp/components/custom_text_form_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreen();
}

class _LoginScreen extends State<LoginScreen> {
  // Controllers
  TextEditingController emailCont = TextEditingController();
  TextEditingController passCont = TextEditingController();

  // Var of Remeber me
  bool remeberMe = false;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailCont.dispose();
    passCont.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext contect) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ListView(
                  shrinkWrap: true,
                  children: [
                    // image of the login
                    Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.onSurface,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Image.asset(
                        'assets/agreement.png',
                        width: 200,
                        height: 200,
                      ),
                    ),

                    // text form field email and pass
                    Container(
                      margin: EdgeInsets.only(top: 30),
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        border: Border.all(width: 2, color: Colors.grey),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Login Title
                            Container(
                              margin: EdgeInsets.only(bottom: 5),
                              child: Text(
                                "Login",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            // Email Field
                            CustomTextFormField(
                              nameofForm: "Enter your email",
                              customCont: emailCont,
                              customType: TextInputType.emailAddress,
                              customRegExp: RegExp(r'[a-zA-Z0-9@._-]'),
                              OnChanged: (value) {},
                              customValidator: (value) {
                                final regex = RegExp(
                                  r'^[\w\.-]+@[\w\.-]+\.\w{2,}$',
                                );
                                if (!regex.hasMatch(
                                  value.toString().toLowerCase(),
                                )) {
                                  return "Your Email is not in the correct format.";
                                }
                              },
                            ),

                            // Passowrd Field
                            SizedBox(height: 5),
                            CustomTextFormField(
                              nameofForm: "Enter your password",
                              customCont: passCont,
                              customType: TextInputType.visiblePassword,
                              customRegExp: RegExp(r'[a-zA-Z0-9!@#\$%&*]'),
                              OnChanged: (value) {},
                              customValidator: (str) {
                                if (str!.length < 6) {
                                  return "Password should Be more than 6 character";
                                }
                              },
                            ),
                            SizedBox(height: 5),

                            // (Remeber me) and (Forget password) section
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    // (Remeber Me)
                                    Checkbox(
                                      value: remeberMe,
                                      onChanged: (value) {
                                        setState(() {
                                          remeberMe = value!;
                                        });
                                      },
                                      checkColor: Theme.of(
                                        context,
                                      ).scaffoldBackgroundColor,
                                    ),
                                    Text("Remeber Me?"),
                                  ],
                                ),
                                // Forget Password (Section)
                                GestureDetector(
                                  onTap: () {
                                    Navigator.of(
                                      context,
                                    ).pushNamed("ResetPasswordScreen");
                                  },
                                  child: Text("Forgot password?"),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 30),
                    // Login button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        size.width >= 600
                            ? CustomElevatedButton(
                                customOnPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    print('Valid Form');
                                  }
                                },
                                nameofButton: "Login",
                              )
                            : Expanded(
                                child: CustomElevatedButton(
                                  customOnPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      print('Valid Form');
                                    }
                                  },
                                  nameofButton: "Login",
                                ),
                              ),
                      ],
                    ),

                    SizedBox(height: 25),
                    //Divider and text
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(child: Divider(endIndent: 10)),
                        Text("or Login with"),
                        Expanded(child: Divider(indent: 10)),
                      ],
                    ),

                    // Login options
                    Container(
                      margin: EdgeInsets.only(top: 20),
                      width: 175,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Image.asset(
                            'assets/google.png',
                            width: 50,
                            height: 50,
                          ),
                          SizedBox(width: 10),
                          Image.asset(
                            'assets/apple-black-logo.png',
                            width: 50,
                            height: 50,
                          ),
                          SizedBox(width: 10),
                          Image.asset(
                            'assets/facebook (1).png',
                            width: 50,
                            height: 50,
                          ),
                        ],
                      ),
                    ),
                    // Sinup director
                    SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't have an account? "),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).pushNamed("SignupScreen");
                          },
                          child: Text("Sign up now!"),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
