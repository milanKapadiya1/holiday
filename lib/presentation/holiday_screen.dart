import 'package:flutter/material.dart';
import 'package:holidayapp/models/countries/country_details.dart';
import 'package:holidayapp/presentation/widgets/holiday_card.dart';
import 'package:holidayapp/provider/holiday_provider.dart';
import 'package:provider/provider.dart';

class HolidayScreen extends StatefulWidget {
  const HolidayScreen({
    super.key,
    required this.country,
  });

  final CountryDetails country;

  @override
  State<HolidayScreen> createState() => _HolidayScreenState();
}

class _HolidayScreenState extends State<HolidayScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HolidayProvider>().featchHolidays(countryCode: widget.country.code);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.country.name} Holidays'),
      ),
      body: Consumer<HolidayProvider>(
        builder: (context, value, child) {
          if (value.holidayMaster == null) {
            return const Text("No holidays");
          }
          return ListView.builder(
            itemCount: value.holidayMaster!.holidays.length,
            itemBuilder: (context, index) => HolidayCard(
              index: index,
              holidayDetails: value.holidayMaster!.holidays[index],
            ),
          );
        },
      ),
    );
  }
}
