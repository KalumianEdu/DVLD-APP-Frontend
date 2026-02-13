import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:userapp/components/custom_elevated_button.dart';
import 'package:userapp/models/client.dart';
import 'package:userapp/models/person.dart';
import 'package:userapp/providers/client_provider.dart';
import 'package:userapp/providers/person_providers.dart';
import 'package:userapp/screens/pages/first_page.dart';
import 'package:userapp/screens/pages/second_page.dart';
import 'package:userapp/screens/pages/third_page.dart';
import 'package:userapp/services/auth_service.dart';
import 'package:userapp/services/client_api.dart';
import 'package:userapp/services/person_api.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreen();
}

class _SignupScreen extends ConsumerState<SignupScreen> {
  // Controllers
  final pageCont = PageController();

  // Vars
  String registerStr = "Next";
  int prevoisPage = 0;
  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  final formKey3 = GlobalKey<FormState>();
  final clientAPI = ClientAPI();

  void nextPage() {
    pageCont.nextPage(
      duration: Duration(milliseconds: 1000),
      curve: Curves.easeInOut,
    );
  }

  // Login Function
  Future<bool> LoadClient(Client client, Person person) async {
    print("Login Function called");
    // Call the API service to login the client

    Map<String, dynamic>? loginResponse = await clientAPI.loginClient(
      person.email,
      client.pass,
    );

    if (true) {
      AuthService.saveToken(loginResponse!['token']);
      AuthService.saveClientID(loginResponse['clientID']);
    }

    if (loginResponse['clientID'] > 0) {
      Map<String, dynamic> clientInfo = await clientAPI.getClient(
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
  }

  @override
  void dispose() {
    pageCont.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext contect) {
    final size = MediaQuery.of(context).size;

    return WillPopScope(
      onWillPop: () async {
        // If not on first page → go back in page view instead of popping screen
        if (pageCont.page! > 0) {
          pageCont.previousPage(
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
          return false; // stop pop
        }

        return true; // allow pop only on page 0
      },
      child: Scaffold(
        appBar: AppBar(title: Text('Sign Up', style: TextStyle(fontSize: 30))),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: size.height > 400 ? size.height : 400,
              width: size.width > 300 ? size.width : 300,
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    child: SmoothPageIndicator(
                      controller: pageCont,
                      count: 3,
                      effect: WormEffect(
                        dotHeight: 12,
                        dotWidth: 12,
                        activeDotColor: Colors.black,
                      ),
                    ),
                  ),

                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 20.0,
                        left: 8.0,
                        right: 8.0,
                      ),
                      child: PageView(
                        //physics: NeverScrollableScrollPhysics(),
                        controller: pageCont,
                        onPageChanged: (index) async {
                          if (index > prevoisPage) {
                            // User is trying to go forward
                            if (index == 1) {
                              if (!formKey1.currentState!.validate()) {
                                // Wait for the swipe to finish
                                await Future.delayed(
                                  Duration(milliseconds: 100),
                                );
                                // Block the swipe
                                // Animate BACK for smooth transition
                                pageCont.animateToPage(
                                  0,
                                  duration: Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                                return;
                              } else {
                                prevoisPage = index;
                              }
                            }
                            if (index == 2) {
                              // User is trying to go forward
                              if (!formKey2.currentState!.validate()) {
                                // Wait for the swipe to finish
                                await Future.delayed(
                                  Duration(milliseconds: 100),
                                );
                                // Block the swipe
                                // Animate BACK for smooth transition
                                pageCont.animateToPage(
                                  1,
                                  duration: Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              } else {
                                prevoisPage = index;
                              }
                            } else {
                              // Going backward is allowed
                              prevoisPage = index;
                              if (index == 3) {
                                index = 0;
                              }
                            }
                          }
                        },
                        children: [
                          // First Page
                          FirstPage(pageCont: pageCont, formKey: formKey1),

                          // Second Page
                          SecondPage(formKey: formKey2),

                          // Third Page
                          ThirdPage(thirdformKey: formKey3),
                        ],
                      ),
                    ),
                  ),

                  // Button For next Page
                  BottomAppBar(
                    color: Colors.transparent,
                    child: CustomElevatedButton(
                      customOnPressed: () async {
                        // Providers
                        final clsPersonProviderWatch = ref
                            .watch(personProvider.notifier)
                            .person;
                        final clsClientProviderWatch = ref
                            .watch(clientProvider.notifier)
                            .client;

                        final clsClientProviderRead = ref.read(
                          clientProvider.notifier,
                        );

                        if (pageCont.page == 0.0) {
                          if (formKey1.currentState!.validate()) {
                            nextPage();
                          }
                        } else if (pageCont.page == 1.0) {
                          if (formKey2.currentState!.validate()) {
                            nextPage();
                          }
                        } else if (pageCont.page == 2.0) {
                          if (formKey3.currentState!.validate()) {
                            final regiterPerson = PersonAPI();
                            final personID = await regiterPerson.registerPerson(
                              clsPersonProviderWatch,
                            );

                            if (personID > 0) {
                              clsClientProviderRead.setPersonID(personID);
                            } else {
                              return;
                            }
                            // Rigester Client
                            final regiterClient = ClientAPI();
                            final clientID = await regiterClient.registerClient(
                              clsClientProviderRead.client,
                            );

                            if (clientID > 0) {
                              if (await LoadClient(
                                clsClientProviderWatch,
                                clsPersonProviderWatch,
                              )) {
                                Navigator.of(context).pushNamedAndRemoveUntil(
                                  'WelcomingScreen',
                                  (route) => false,
                                );
                              }
                            } else {}
                          }
                        }
                      },
                      // pageCont.page == 2 ? "Regester" : "Next"
                      nameofButton: registerStr,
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
