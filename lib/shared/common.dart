class Common {
  final String _baseUrl =
      "https://licenseapi-huddg7ccbacsedb8.canadacentral-01.azurewebsites.net";
  static String getBaseUrl() {
    var baseurl = Common()._baseUrl;
    return baseurl;
  }
}
