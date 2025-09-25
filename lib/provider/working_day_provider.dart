import 'package:flutter/material.dart';
import 'package:holidayapp/core/api_requests.dart';
import 'package:holidayapp/models/working_days/working_days_details.dart';
import 'package:http/http.dart' as http;

class WorkingDayProvider with ChangeNotifier {
  bool _isloading = false;
  DateTime _startDate = DateTime(2024, 1, 1);
  DateTime _endDate = DateTime(2024, 12, 31);
  WorkingDaysDetails? _workingDaysDetails;

  bool get isLoading => _isloading;
  DateTime get startDate => _startDate;
  DateTime get endDate => _endDate;
  WorkingDaysDetails? get workinDayDetails => _workingDaysDetails;

    set endDate(DateTime value){
    _endDate = value;
    notifyListeners();
   }
   set startDate(DateTime value){
    _endDate = value;
    notifyListeners();
   }

  Future<void> calculateWorkingDays({
    required String countryCode,
    required BuildContext context,
  }) async {
    _isloading = true;

    final resopnse = await http.get(Uri.parse(
      '${ApiRequests.workingDays}?country=$countryCode&start=${startDate.toString()}&end=${endDate.toString()}countries?key=575e4278-5f72-4fba-b820-d5dbe5e53b27',
    ));
    if (resopnse.statusCode == 200) {
      _workingDaysDetails = workingDaysDetailsFromJson(resopnse.body);
    } else {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('something went wrong')));
    }
    _isloading = false;
    notifyListeners();
  }
}
