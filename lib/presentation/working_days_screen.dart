import 'package:flutter/material.dart';
import 'package:holidayapp/models/countries/country_details.dart';
import 'package:holidayapp/provider/working_day_provider.dart';
import 'package:provider/provider.dart';

class WorkingDaysScreen extends StatefulWidget {
  const WorkingDaysScreen({
    super.key,
    required this.country,
  });

  final CountryDetails country;

  @override
  State<WorkingDaysScreen> createState() => _WorkingDaysScreenState();
}

class _WorkingDaysScreenState extends State<WorkingDaysScreen> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.country.name} Working days'),
      ),
      body: Consumer<WorkingDayProvider>(
        builder: (context, value, child) {
          return  Padding(
          padding: const EdgeInsets.all(20),
          child: value.isLoading
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Start date : '),
                    InkWell(
                      onTap: () async {
                        final selectedDate = await showDatePicker(
                          context: context,
                          firstDate: DateTime(2024, 1, 1),
                          lastDate: DateTime(2024, 12, 31),
                          initialDate: value.startDate,
                        );
                        
                          if (selectedDate != null) {
                            value.startDate = selectedDate;
                          }
                       
                      },
                      child: Text(
                        value.startDate.toString(),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 50),
                    const Text('End date : '),
                    InkWell(
                      onTap: () async {
                        final selectedDate = await showDatePicker(
                          context: context,
                          firstDate: DateTime(2024, 1, 1),
                          lastDate: DateTime(2024, 12, 31),
                          initialDate: value.endDate,
                        );
                       
                          if (selectedDate != null) {
                           value.endDate = selectedDate;
                          }
                      
                      },
                      child: Text(
                        value.endDate.toString(),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 50),
                    Center(
                      child: ElevatedButton(
                        onPressed: () async{
                          await context.read<WorkingDayProvider>().calculateWorkingDays(countryCode: widget.country.code, context: context,);
                        },
                        child: const Text(
                          'Calculate Working days',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 100),
                    if (value.workinDayDetails != null)
                      Center(
                        child: Text(
                         value.workinDayDetails!.workdays.toString(),
                          style: const TextStyle(
                            fontSize: 50,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                  ],
                ),
        );
        },
       
      ),
    );
  }
}
