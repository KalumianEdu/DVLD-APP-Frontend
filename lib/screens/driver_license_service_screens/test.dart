import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:userapp/components/custom_date_picker.dart';
import 'package:userapp/providers/client_provider.dart';
import 'package:userapp/providers/testappointment_provider.dart';
import 'package:userapp/screens/driver_license_service_screens/choose_test.dart';
import 'package:userapp/services/get_data_api.dart';

class HorizontalPicker extends ConsumerStatefulWidget {
  HorizontalPicker({super.key});
  @override
  ConsumerState<HorizontalPicker> createState() => _HorizontalPickerState();
}

class _HorizontalPickerState extends ConsumerState<HorizontalPicker> {
  final ValueNotifier<int> selectedIndex = ValueNotifier(0);
  final ValueNotifier<int> testNumber = ValueNotifier(0);

  var listOfApp = [];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final clientInfo = ref.read(clientProvider.notifier).client;
    final testAppointment = ref.read(testAppointmentProvider.notifier);

    final dataApi = DataApi();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Application Picker Section
        const Text(
          "Select an Application:",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: 120,
          child: FutureBuilder(
            future: dataApi.getLocalDrivingLicenseApp(clientInfo.clientID),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(child: Text('No application available'));
              } else {
                final listOfApp = snapshot.data!;
                final newApps = listOfApp
                    .where((element) => element["Status"] == "New")
                    .toList();
                return ListView.builder(
                  scrollDirection: Axis.horizontal,

                  // only show applications which are not completed
                  itemCount: newApps.length,
                  itemBuilder: (context, index) {
                    return ValueListenableBuilder<int>(
                      valueListenable: selectedIndex,
                      builder: (context, value, _) {
                        final isSelected = value == index;

                        {
                          return GestureDetector(
                            onTap: () {
                              if (newApps[index]["PassedTestCount"] == 0) {
                                testNumber.value = 0;
                              } else if (newApps[index]["PassedTestCount"] ==
                                  1) {
                                testNumber.value = 1;
                              } else if (newApps[index]["PassedTestCount"] ==
                                  2) {
                                testNumber.value = 2;
                              }
                              selectedIndex.value = index;
                              testAppointment
                                      .testAppointment
                                      .setLocalDrivingLicenseApplicaionID =
                                  newApps[index]["LocalDrivingLicenseApplicationID"];
                              testAppointment.testAppointment.setTestTypeID =
                                  newApps[index]["PassedTestCount"] + 1;
                            },
                            child: Container(
                              margin: const EdgeInsets.all(8),
                              padding: const EdgeInsets.all(8),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Colors.blue
                                    : Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(20),

                                boxShadow: [
                                  if (isSelected)
                                    BoxShadow(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.surface,
                                      blurRadius: 5,
                                    ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  // about application id
                                  Text(
                                    "Local Driving... ID: ${newApps[index]["LocalDrivingLicenseApplicationID"].toString()}",

                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  // about class name
                                  Text(
                                    newApps[index]["ClassName"].toString(),
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  // about passed tests
                                  Text(
                                    "Passed Tests: ${newApps[index]["PassedTestCount"].toString()}",
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  // about status
                                  Text(
                                    "Status: ${newApps[index]["Status"].toString()}",
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                      },
                    );
                  },
                );
              }
            },
          ),
        ),

        // Choose Test Section
        Divider(),
        const Text(
          "Select Test",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        ChooseTest(testNumber: testNumber),

        //Pick Date
        Divider(),
        CustomDatePicker(),
      ],
    );
  }
}
