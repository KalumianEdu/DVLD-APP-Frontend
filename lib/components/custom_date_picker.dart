import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:userapp/components/custom_elevated_button.dart';
import 'package:userapp/components/custom_fail_alertdialog.dart';
import 'package:userapp/components/custom_success_alertdialog.dart';
import 'package:userapp/models/testappointment.dart';
import 'package:userapp/providers/testappointment_provider.dart';
import 'package:userapp/services/client_api.dart';

class CustomDatePicker extends ConsumerStatefulWidget {
  const CustomDatePicker({super.key});

  @override
  ConsumerState<CustomDatePicker> createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends ConsumerState<CustomDatePicker> {
  late final List<DateTime> dates;

  int selectedDateIndex = 0;

  int selectedTimeIndex = -1;

  final times = [
    "Morning\n08:00 - 12:00",
    "Afternoon\n12:00 - 17:00",
    "Evening\n17:00 - 21:00",
  ];

  @override
  void initState() {
    super.initState();
    dates = List.generate(
      30,
      (index) => DateTime.now().add(Duration(days: index)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedDate = dates[selectedDateIndex];
    final testAppointment = ref.read(testAppointmentProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// -------- DATE PICKER --------
        const Text(
          "Select Date",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),

        SizedBox(
          height: 95,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: dates.length,
            itemBuilder: (context, index) {
              final date = dates[index];
              final isSelected = selectedDateIndex == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedDateIndex = index;
                    testAppointment.testAppointment.setAppointmentDate =
                        dates[selectedDateIndex];
                    selectedTimeIndex = -1; // reset time
                  });
                },
                child: Container(
                  width: 70,
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.blue : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        DateFormat('EEE').format(date),
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : Colors.grey.shade700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        date.day.toString(),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isSelected
                              ? Colors.white
                              : Colors.grey.shade800,
                        ),
                      ),
                      Text(
                        DateFormat('MMM').format(date),
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 15),

        /// -------- TIME PICKER --------
        const Divider(),
        const Text(
          "Select Time",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),

        SizedBox(
          height: 65,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: times.length,
            itemBuilder: (context, index) {
              final isSelected = selectedTimeIndex == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTimeIndex = index;
                  });
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.green : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      times[index],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.grey.shade800,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 20),

        /// -------- RESULT --------
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (selectedTimeIndex != -1)
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey.shade400,
                    width: 2,
                    style: BorderStyle.solid,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Text(
                  "Selected: ${DateFormat('yyyy-MM-dd').format(selectedDate)} "
                  "- ${times[selectedTimeIndex].split('\n').first}",
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),

        SizedBox(height: 20),

        /// -------- SUBMIT DATE ----------
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: CustomElevatedButton(
                customOnPressed: () async {
                  final clientAPI = ClientAPI();
                  final isThereAppointment = await clientAPI.isThereAppointment(
                    testAppointment.testAppointment.testTypeID,
                    testAppointment
                        .testAppointment
                        .localDrivingLicenseApplicationID,
                  );
                  final isTestPassed = await clientAPI.isTestPassed(
                    testAppointment
                        .testAppointment
                        .getLocalDrivingLicenseApplicationID,
                    testAppointment.testAppointment.testTypeID,
                  );

                  final isCreated = isThereAppointment == isTestPassed
                      ? await clientAPI.createTestAppointment(
                          testAppointment.testAppointment.getTestTypeID,
                          testAppointment
                              .testAppointment
                              .getLocalDrivingLicenseApplicationID,
                          testAppointment.testAppointment.appointmentDate,
                        )
                      : false;

                  showDialog(
                    context: context,
                    builder: (context) {
                      if (isThereAppointment) {
                        return CustomFailAlertdialog(
                          title: "Error",
                          content:
                              "There is an active appointment, you cannot take another appointment",
                        );
                      }

                      if (isTestPassed) {
                        // isTestPassed
                        return CustomFailAlertdialog(
                          title: "Error",
                          content:
                              "You passed this test.\nYou Cannot Take this Test",
                        );
                      }

                      if (isCreated) {
                        return CustomSuccessAlertdialog(
                          title: "Created Successfully",
                          content:
                              "You Appointment\nhas been successfully created",
                        );
                      } else {
                        return CustomFailAlertdialog(
                          title: "Error",
                          content: "You Appointment.\nhas been refused",
                        );
                      }
                    },

                    //return Text("Not completed");
                  );
                },
                nameofButton: "SUBMIT",
              ),
            ),
          ],
        ),
      ],
    );
  }
}
