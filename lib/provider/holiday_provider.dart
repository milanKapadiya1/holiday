import 'package:flutter/material.dart';
import 'package:holidayapp/core/api_requests.dart';
import 'package:holidayapp/models/countries/country_details.dart';
import 'package:holidayapp/models/holidays/holiday_master.dart';
import 'package:http/http.dart' as http;

class HolidayProvider with ChangeNotifier {
  CountryDetails? countryDetails;
  bool _isloading = false;
  HolidayMaster? _holidayMaster;

  bool get isLoading => _isloading;
  HolidayMaster? get holidayMaster => _holidayMaster;


  Future<void> featchHolidays({required String countryCode}) async {
    _isloading = true;
    final response = await http.get(Uri.parse(
        '${ApiRequests.holidayList}?country=$countryCode&year=2024&pretty&key=575e4278-5f72-4fba-b820-d5dbe5e53b27',
      ),);
   _holidayMaster= holidayMasterFromJson(response.body);
    _isloading = false;
    notifyListeners();
  }
}
