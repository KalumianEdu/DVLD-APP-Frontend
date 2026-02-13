import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// components
import 'package:userapp/components/custom_elevated_button.dart';
import 'package:userapp/components/custom_fail_alertdialog.dart';
import 'package:userapp/components/custom_text_form_field.dart';
import 'package:userapp/providers/client_provider.dart';
import 'package:userapp/services/auth_service.dart';
import 'package:userapp/services/client_api.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreen();
}

class _LoginScreen extends ConsumerState<LoginScreen> {
  // Controllers
  TextEditingController emailCont = TextEditingController();
  TextEditingController passCont = TextEditingController();

  // Var of Remeber me
  bool remeberMe = false;
  final _formKey = GlobalKey<FormState>();
  final clientApi = ClientAPI();
  bool visible = false;

  // Login Function
  Future<bool> loginClient() async {
    print("Login Function called");
    // Call the API service to login the client

    Map<String, dynamic>? loginResponse = await clientApi.loginClient(
      emailCont.text,
      passCont.text,
    );

    if (remeberMe) {
      AuthService.saveToken(loginResponse!['token']);
      AuthService.saveClientID(loginResponse['clientID']);
    }

    if (loginResponse!['clientID'] > 0) {
      Map<String, dynamic> clientInfo = await clientApi.getClient(
        loginResponse['clientID'],
      );
      final customClientProvider = clientProvider.notifier;
      ref
          .read(customClientProvider)
          .loadClientInfo(
            clientInfo["ID"],
            clientInfo["FirstName"],
            clientInfo["LastName"],
            clientInfo["DateCreated"],
            clientInfo["NationalNo"],
            clientInfo["NationalCoountryID"],
            clientInfo["DateOfBirth"],
            clientInfo["Gendor"],
            clientInfo["Address"],
            clientInfo["Phone"],
            clientInfo["Email"],
          );
      return true;
    } else {
      return false;
    }
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      setState(() => visible = true);
    });
  }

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
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Container(
            height: size.height > 400 ? size.height : 400,
            width: size.width > 300 ? size.width : 300,
            child: Center(
              child: ListView(
                shrinkWrap: true,
                children: [
                  // image of the login
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 800),
                    opacity: visible ? 1.0 : 0.0,
                    child: Container(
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
                  ),

                  // text form field email and pass
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 1000),
                    opacity: visible ? 1.0 : 0.0,
                    child: Container(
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
                              OnChanged: (value) {
                                emailCont.text = value;
                              },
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
                              OnChanged: (value) {
                                passCont.text = value;
                              },
                              customValidator: (str) {
                                if (str!.length < 6) {
                                  return "Password should Be more than 6 character";
                                }
                              },
                            ),
                            SizedBox(height: 5),

                            // (Remeber me) and (Forget password) section
                            LayoutBuilder(
                              builder: (context, constraints) {
                                if (constraints.maxWidth > 300) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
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
                                  );
                                } else {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),

                  // Login button
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 1200),
                    opacity: visible ? 1.0 : 0.0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        size.width >= 600
                            ? CustomElevatedButton(
                                customOnPressed: () async {
                                  if (_formKey.currentState!.validate()) {
                                    if (await loginClient()) {
                                      Navigator.of(
                                        context,
                                      ).pushReplacementNamed("HomeScreen");
                                    } else {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return CustomFailAlertdialog(
                                            title: "Wrong",
                                            content:
                                                "Your email/passowrd is wrong ",
                                          );
                                        },
                                      );
                                    }
                                  }
                                },
                                nameofButton: "Login",
                              )
                            : Expanded(
                                child: CustomElevatedButton(
                                  customOnPressed: () async {
                                    if (_formKey.currentState!.validate()) {
                                      if (await loginClient()) {
                                        Navigator.of(
                                          context,
                                        ).pushReplacementNamed("HomeScreen");
                                      } else {
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return CustomFailAlertdialog(
                                              title: "Wrong",
                                              content:
                                                  "Your email/passowrd is wrong ",
                                            );
                                          },
                                        );
                                        setState(() {});
                                      }
                                    }
                                  },
                                  nameofButton: "Login",
                                ),
                              ),
                      ],
                    ),
                  ),

                  SizedBox(height: 25),
                  //Divider and text
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 1400),
                    opacity: visible ? 1.0 : 0.0,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(child: Divider(endIndent: 10)),
                        Text("or Login with"),
                        Expanded(child: Divider(indent: 10)),
                      ],
                    ),
                  ),

                  // Login options
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 1400),
                    opacity: visible ? 1.0 : 0.0,
                    child: Container(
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
                  ),
                  // Sinup director
                  SizedBox(height: 25),
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 1400),
                    opacity: visible ? 1.0 : 0.0,
                    child: Row(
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
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
