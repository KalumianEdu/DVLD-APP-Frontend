import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:userapp/providers/client_provider.dart';
import 'package:userapp/screens/drawer_screens/settings_screen.dart';
import 'package:userapp/screens/driver_license_service_screens/choose_test.dart';
import 'package:userapp/screens/driver_license_service_screens/local_license.dart';
import 'package:userapp/screens/driver_license_service_screens/test.dart';
import 'package:userapp/screens/driver_license_service_screens/test_check_service_screen.dart';
import 'package:userapp/services/auth_service.dart';

// Component
import 'package:userapp/components/custom_drawer.dart';
import 'package:userapp/services/client_api.dart';
import 'package:userapp/services/get_data_api.dart';
import 'package:userapp/components/custom_license.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreen();
}

class _HomeScreen extends ConsumerState<HomeScreen> {
  // variables
  bool visible = false;
  ValueNotifier<int> selectedTestIndex = ValueNotifier(0);

  @override
  void initState() {
    super.initState();
    //loadData();

    Future.delayed(Duration.zero, () {
      setState(() => visible = true);
    });
  }

  @override
  List<Widget> listOfServices = [];
  Widget build(BuildContext contect) {
    final size = MediaQuery.of(context).size;
    final dataApi = DataApi();
    final clientInfo = ref.read(clientProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        actions: [Image.asset('assets/agreement.png')],
      ),
      drawer: CustomDrawer(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Licenses",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ),

              ///----------- SHOW LICENSES --------------
              // this should be listView.Builder because the lisecnses will get from the API
              AnimatedOpacity(
                duration: const Duration(milliseconds: 1000),
                opacity: visible ? 1.0 : 0.0,
                child: Row(
                  children: [
                    Flexible(
                      child: Container(
                        height: 300,
                        margin: EdgeInsets.only(top: 10, right: 10),
                        child: FutureBuilder(
                          future: dataApi.getListDrivingLicenses(
                            clientInfo.getClientID(),
                          ),
                          builder: (context, snapshot) {
                            //if the server is waiting
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return Center(child: CircularProgressIndicator());
                            } else if (snapshot.hasError) {
                              return Text("Error: ${snapshot.error}");
                            } else if (!snapshot.hasData ||
                                snapshot.data!.isEmpty) {
                              return Center(
                                child: const Text(
                                  "You do not have any Licenses",
                                ),
                              );
                            }

                            // if the the data is fetched correctly
                            final licenses = snapshot.data!;
                            return ListView(
                              shrinkWrap: true,
                              reverse: true,
                              scrollDirection: Axis.horizontal,
                              children: [
                                ...licenses.map((license) {
                                  return CustomLicense(
                                    className: license["LicenseClass"]
                                        .toString(),
                                    licenseNumber: license["LicenseID"]
                                        .toString(),
                                    issuedDate: license['IssueDate'],
                                    expiredDate: license['ExpirationDate'],
                                  );
                                }).toList(),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              //----------- Services -------------
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Services",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ),
              AnimatedOpacity(
                duration: const Duration(milliseconds: 1400),
                curve: Curves.easeInOut,
                opacity: visible ? 1.0 : 0.0,

                child: Container(
                  padding: const EdgeInsets.all(10),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      // Use maxCrossAxisExtent so tiles wrap responsively and never overflow the available width.
                      final maxTileWidth = 180.0;
                      final crossAxisCount =
                          (constraints.maxWidth / maxTileWidth).ceil().clamp(
                            1,
                            6,
                          );
                      final tileWidth = constraints.maxWidth / crossAxisCount;
                      // Keep a reasonable height for image + title
                      final childAspectRatio = tileWidth / (tileWidth * 1.25);

                      return GridView(
                        shrinkWrap: true,
                        primary: false,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: childAspectRatio,
                        ),

                        children: [
                          GestureDetector(
                            onTap: () {
                              showModalBottomSheet(
                                backgroundColor: Colors.grey.shade800,

                                barrierLabel: "Services",
                                enableDrag: false,
                                isScrollControlled: true,
                                showDragHandle: true, // this one is important
                                sheetAnimationStyle: AnimationStyle(
                                  curve: Curves.easeIn,
                                  duration: Duration(milliseconds: 500),
                                ),
                                context: context,
                                useSafeArea: true,
                                builder: (context) {
                                  return Container(
                                    height: size.height * 0.5,
                                    width: double.infinity,
                                    child: FutureBuilder<List<dynamic>>(
                                      future: dataApi.getDrivingServices(),
                                      builder: (context, snapshot) {
                                        if (snapshot.connectionState ==
                                            ConnectionState.waiting) {
                                          return Center(
                                            child:
                                                const CircularProgressIndicator(
                                                  color: Colors.blue,
                                                ),
                                          );
                                        } else if (snapshot.hasError) {
                                          return Text(
                                            "Error: ${snapshot.error}",
                                          );
                                        } else if (!snapshot.hasData ||
                                            snapshot.data!.isEmpty) {
                                          return const Text("No data found");
                                        }

                                        // 1. Get the data
                                        final services = snapshot.data!;
                                        // 2. Return a ListView containing your ListTiles
                                        return ListView(
                                          shrinkWrap:
                                              true, // Important for bottom sheets
                                          children: [
                                            const Padding(
                                              padding: EdgeInsets.all(16.0),
                                              child: Text(
                                                "Select a Service",
                                                style: TextStyle(
                                                  fontSize: 22,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            ...services.map((item) {
                                              return ListTile(
                                                leading: const Icon(
                                                  Icons.drive_eta,
                                                  color: Colors.blue,
                                                ),
                                                title: Text(
                                                  item["ApplictionTypeTitle"],
                                                  style: TextStyle(
                                                    color: Theme.of(
                                                      context,
                                                    ).colorScheme.surface,
                                                  ),
                                                ),
                                                trailing: Text(
                                                  "\$${item["ApplicationFees"]}",
                                                  textAlign: TextAlign.start,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                    fontSize: 15,
                                                  ),
                                                ),
                                                onTap: () {
                                                  // Handle the tap event in the 'Driver License Service' tile
                                                  if (item["ApplictionTypeTitle"] ==
                                                      "New Local Driving License Service") {
                                                    Navigator.of(context).pop();
                                                    Navigator.of(context).push(
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            LocalLicenseScreen(
                                                              fees:
                                                                  item["ApplicationFees"],
                                                            ),
                                                      ),
                                                    );
                                                  }
                                                },
                                              );
                                            }).toList(), // Convert the map to a list
                                          ],
                                        );
                                      },
                                    ),
                                  );
                                },
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.shade800,
                                borderRadius: BorderRadius.circular(15),
                              ),

                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: tileWidth * 0.6,
                                    height: tileWidth * 0.6,
                                    child: Image.asset(
                                      'assets/driver-license.png',
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  Text(
                                    "Driver License Service",
                                    softWrap: true,
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Test Check Service Tile
                          GestureDetector(
                            onTap: () {
                              showModalBottomSheet(
                                backgroundColor: Colors.grey.shade800,
                                showDragHandle: true,
                                enableDrag: true,
                                isScrollControlled: true,
                                useSafeArea: true,
                                //anchorPoint: Offset(0, size.height * 0.5),
                                context: context,
                                builder: (context) {
                                  return DraggableScrollableSheet(
                                    initialChildSize: 0.85,
                                    minChildSize: 0.5,
                                    maxChildSize: 0.85,

                                    expand: false,
                                    builder: (context, scrollController) {
                                      return SingleChildScrollView(
                                        controller: scrollController,
                                        child: Container(
                                          width: double
                                              .infinity, // because the showModalBottomSheet needs it
                                          child: Padding(
                                            padding: const EdgeInsets.all(10.0),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,

                                              children: [HorizontalPicker()],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.shade800,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: tileWidth * 0.6,
                                    height: tileWidth * 0.6,
                                    child: Image.asset(
                                      'assets/test.png',

                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Text("Tests Check"),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          ///------------ Third Service ---------
                          /// under developement
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade800,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: tileWidth * 0.6,
                                  height: tileWidth * 0.6,
                                  child: Image.asset(
                                    'assets/agreement.png',
                                    fit: BoxFit.contain,
                                  ),
                                ),

                                Text(
                                  "Under\n Developement",
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),

              ///----- Show Appointment Section ------
              SizedBox(height: 20),
              Container(
                margin: EdgeInsets.all(8),
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.surface,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SizedBox(
                  height: 200,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        "Your Appointment",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 19,
                        ),
                      ),
                      FutureBuilder(
                        future: dataApi.getAllTestAppointment(
                          clientInfo.client.clientID,
                        ),
                        builder: (context, snapshot) {
                          //if the server is waiting
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return Center(child: CircularProgressIndicator());
                          } else if (snapshot.hasError) {
                            return Center(
                              child: const Text("No Test Appointment"),
                            );
                          } else if (!snapshot.hasData ||
                              snapshot.data!.isEmpty) {
                            return const Text("No Test Appointment");
                          }

                          final listOfTestAppointment = snapshot.data!;

                          return SizedBox(
                            height: 150,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              itemCount: listOfTestAppointment.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  padding: EdgeInsets.all(10),
                                  margin: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade800,
                                    border: Border.all(
                                      width: 2,
                                      color: Colors.grey.shade500,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            listOfTestAppointment[index]["TestTypeTitle"]
                                                .toString(),
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 17,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Text("Test Appointment ID: "),
                                          Text(
                                            listOfTestAppointment[index]["TestAppointmentID"]
                                                .toString(),
                                          ),
                                        ],
                                      ),

                                      Row(
                                        children: [
                                          Text("Local D.L. App. ID: "),
                                          Text(
                                            listOfTestAppointment[index]["LocalDrivingLicenseApplicationID"]
                                                .toString(),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        listOfTestAppointment[index]["ClassName"],
                                      ),

                                      Row(
                                        children: [
                                          Text("Test Date: "),
                                          Text(
                                            listOfTestAppointment[index]["AppointmentDate"]
                                                .toString(),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
