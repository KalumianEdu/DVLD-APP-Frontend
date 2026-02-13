import 'package:riverpod/legacy.dart';
import 'package:userapp/models/testappointment.dart';

class TestAppointmentNotifier extends StateNotifier<TestAppointment> {
  TestAppointmentNotifier() : super(TestAppointment());
  TestAppointment testAppointment = TestAppointment();

  void setTestTypeID(int testTypeID) {
    testAppointment.setTestTypeID = testTypeID;
    state = testAppointment;
  }

  int getTestTypeID() {
    return testAppointment.getTestTypeID;
  }

  void setLocalDrivingLicenseApplicationID(
    int localDrivingLicenseApplicationID,
  ) {
    testAppointment.setLocalDrivingLicenseApplicaionID =
        localDrivingLicenseApplicationID;

    state = testAppointment;
  }

  int getLocalDrivingLicenseApplicationID() {
    return testAppointment.getLocalDrivingLicenseApplicationID;
  }

  void setAppointmentDate(DateTime appointmentDate) {
    testAppointment.setAppointmentDate = appointmentDate;
    state = testAppointment;
  }

  DateTime getAppointmentDate() {
    return testAppointment.getAppointmentDate;
  }
}

// Now ALL files access the same Client instance.
final testAppointmentProvider =
    StateNotifierProvider<TestAppointmentNotifier, TestAppointment>((ref) {
      return TestAppointmentNotifier();
    });
