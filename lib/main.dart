import 'package:flutter/material.dart';
import 'package:holidayapp/presentation/countries_screen.dart';
import 'package:holidayapp/provider/featch_country_provider.dart';
import 'package:holidayapp/provider/holiday_provider.dart';
import 'package:holidayapp/provider/working_day_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => FeatchCountryProvider()),
        ChangeNotifierProvider(create: (context) => HolidayProvider()),
        ChangeNotifierProvider(create: (context) => WorkingDayProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const CountriesScreen(),
      ),
    );
  }
}
