class ApiRequests {
  ApiRequests._();

  static const String baseUrl = 'https://holidayapi.com/v1/';
  static const String countryList =
      '${baseUrl}countries?key=575e4278-5f72-4fba-b820-d5dbe5e53b27';
  static const String holidayList = '${baseUrl}holidays';
  static const String workingDays = '${baseUrl}workdays';
}
