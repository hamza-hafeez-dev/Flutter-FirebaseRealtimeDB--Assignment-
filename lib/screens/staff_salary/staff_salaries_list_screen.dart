import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/realtime_record_list.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/staff_salary/staff_salary_data.dart';

class StaffSalariesListScreen extends StatelessWidget {
  const StaffSalariesListScreen({super.key});
  @override
  Widget build(BuildContext context) => const RealtimeRecordList(
    dbPath: 'staffSalaries',
    title: 'Staff Salaries',
    primary: 'staffId',
    secondary: 'month',
    detailRoute: AppRoutes.staffSalaryDetails,
  );
}
