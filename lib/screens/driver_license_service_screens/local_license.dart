import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:userapp/components/custom_elevated_button.dart';
import 'package:userapp/providers/client_provider.dart';

// services
import '../../services/get_data_api.dart';
import '../../services/client_api.dart';

class LocalLicenseScreen extends ConsumerWidget {
  double fees;
  LocalLicenseScreen({required this.fees});

  List<String> licenseTypes = [
    "Class 1 - Small Motorcycle",
    "Class 2 - Heavy Motorcycle License",
    "Class 3 - Ordinary driving license",
    "Class 4 - Commertcial",
    "Class 5 - Agricultrual",
    "Class 6 - Small and medium bus",
    "Class 7 - Truck and heavy vehicle",
  ];

  int choosenLicenseType = 0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // instance of data api
    final dataApi = DataApi();
    // instance of client api
    final clientApi = ClientAPI();

    final clientProv = ref.read(clientProvider.notifier).client;

    //final clientdata =
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          children: [
            Wrap(
              children: [
                Text(
                  "New Local Driving License Application",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  textAlign: TextAlign.center,
                ),
              ],
            ),

            // Dropdoewn and details of the license application
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // drop menu
                  Row(
                    children: [
                      Flexible(
                        child: DropdownButtonFormField(
                          initialValue: 1,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 4,
                                style: BorderStyle.solid,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          style: TextStyle(fontSize: 10),
                          items: [
                            DropdownMenuItem(
                              value: 1,
                              child: Text(
                                licenseTypes[0],

                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            DropdownMenuItem(
                              value: 2,
                              child: Text(licenseTypes[1]),
                            ),
                            DropdownMenuItem(
                              value: 3,
                              child: Text(licenseTypes[2]),
                            ),
                            DropdownMenuItem(
                              value: 4,
                              child: Text(licenseTypes[3]),
                            ),
                            DropdownMenuItem(
                              value: 5,
                              child: Text(licenseTypes[4]),
                            ),
                            DropdownMenuItem(
                              value: 6,
                              child: Text(licenseTypes[5]),
                            ),
                            DropdownMenuItem(
                              value: 7,
                              child: Text(licenseTypes[6]),
                            ),
                          ],
                          onChanged: (value) {
                            choosenLicenseType = value! - 1;
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  // application fees
                  Text('Application Fees: \$${fees.toString()}'),
                  SizedBox(height: 10),

                  // created by application
                  Text('Created By: User1'),
                  SizedBox(height: 10),

                  // application Date
                  Text("Application Date: ${DateTime.now()}"),
                ],
              ),
            ),

            // Button to submit the application
            CustomElevatedButton(
              customOnPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text("Confirmation"),
                      content: Container(
                        height: 200,
                        child: Container(
                          // the body of alert dialog  + create a beautiful ui
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.grey.shade300,
                              width: 2,
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                "Are you sure you want to submit the application for? ",
                              ),
                              SizedBox(height: 10),
                              Container(
                                child: Text(
                                  licenseTypes[choosenLicenseType],
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      actions: [
                        ElevatedButton(
                          onPressed: () async {
                            // check here the api call to validate the application
                            final result = await dataApi.isLicenseExist(
                              clientProv
                                  .clientID, // here clientID should be passed
                              choosenLicenseType + 1,
                            );

                            // checking the result from the api
                            if (result) {
                              // true
                              Navigator.of(context).pop();
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    title: Text("Error"),
                                    content: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          child: Lottie.asset(
                                            "assets/lottie/BouncyFail.json",
                                            height: 100,
                                            width: 100,
                                          ),
                                        ),

                                        Text(
                                          "You already have this license type or there is already an active application. \nCannot apply again.",
                                          textAlign: TextAlign.center,
                                        ),
                                      ],
                                    ),
                                    actions: [
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                        child: Text("OK"),
                                      ),
                                    ],
                                  );
                                },
                              );
                            } else {
                              // false means you can proceed the application

                              Navigator.of(context).pop();
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return FutureBuilder<bool>(
                                    future: clientApi.insertWatingApplication(
                                      clientProv
                                          .clientID, // here clientID should be passed
                                      choosenLicenseType + 1,
                                    ),
                                    builder: (context, snapshot) {
                                      if (snapshot.connectionState ==
                                          ConnectionState.waiting) {
                                        return Center(
                                          child: CircularProgressIndicator(),
                                        );
                                      } else if (snapshot.hasError) {
                                        return Text('Error: ${snapshot.error}');
                                      } else if (snapshot.hasData &&
                                          snapshot.data == true) {
                                        return AlertDialog(
                                          title: Text("Success"),
                                          content: Container(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Container(
                                                  child: Lottie.asset(
                                                    "assets/lottie/Approve.json",
                                                    height: 100,
                                                    width: 100,
                                                  ),
                                                ),

                                                Text(
                                                  "Your application has been submitted successfully.",
                                                  textAlign: TextAlign.center,
                                                ),
                                              ],
                                            ),
                                          ),
                                          actions: [
                                            ElevatedButton(
                                              onPressed: () {
                                                Navigator.of(context).pop();
                                              },
                                              child: Text("OK"),
                                            ),
                                          ],
                                        );
                                      } else {
                                        return AlertDialog(
                                          title: Text("Error"),
                                          content: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Container(
                                                child: Lottie.asset(
                                                  "assets/lottie/BouncyFail.json",
                                                  height: 100,
                                                  width: 100,
                                                ),
                                              ),

                                              Text(
                                                "You already have this license type. Cannot apply again.",
                                                textAlign: TextAlign.center,
                                              ),
                                            ],
                                          ),
                                          actions: [
                                            ElevatedButton(
                                              onPressed: () {
                                                Navigator.of(context).pop();
                                              },
                                              child: Text("OK"),
                                            ),
                                          ],
                                        );
                                      }
                                    },
                                  );
                                },
                              );
                              /*  */

                              // proceed with application submission
                            }
                          },
                          child: Text("Yes"),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text("No"),
                        ),
                      ],
                    );
                  },
                );
              },
              nameofButton: "Submit",
            ),
          ],
        ),
      ),
    );
  }
}
