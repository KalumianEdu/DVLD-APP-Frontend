class TestAppointment {
  int testTypeID = -1;
  int localDrivingLicenseApplicationID = -1;
  DateTime appointmentDate = DateTime.now();

  /// -------- Properties ----------
  // Gitter and Sitters

  int get getTestTypeID {
    return testTypeID;
  }

  set setTestTypeID(int testTypeID) {
    this.testTypeID = testTypeID;
  }

  int get getLocalDrivingLicenseApplicationID {
    return localDrivingLicenseApplicationID;
  }

  set setLocalDrivingLicenseApplicaionID(int localDrivingLicenseApplicationID) {
    this.localDrivingLicenseApplicationID = localDrivingLicenseApplicationID;
  }

  DateTime get getAppointmentDate {
    return appointmentDate;
  }

  set setAppointmentDate(DateTime appoitnmentDate) {
    this.appointmentDate = appoitnmentDate;
  }
}
