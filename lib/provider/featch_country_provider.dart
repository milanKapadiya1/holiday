import 'package:flutter/material.dart';
import 'package:holidayapp/core/api_requests.dart';
import 'package:holidayapp/models/countries/country_master.dart';
import 'package:http/http.dart' as http;

class FeatchCountryProvider with ChangeNotifier {
  bool _isloading = false;
  CountryMaster? _countryData;

  bool get isLoading => _isloading;
  CountryMaster? get countryData => _countryData;

  Future<void> featchCountries() async {
    _isloading = true;
    final response = await http.get(Uri.parse(ApiRequests.countryList));
    _countryData = countryMasterFromJson(response.body);
    _isloading = false;
    notifyListeners();
  }
}
