import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/staff_salary/staff_salary_data.dart';

class StaffSalariesListScreen extends StatelessWidget {
  const StaffSalariesListScreen({super.key});
  @override
  Widget build(BuildContext context) => const RecordList(
    title: 'Staff Salaries',
    records: staffSalaries,
    primary: 'Staff ID',
    secondary: 'Month',
    status: 'Status',
    detailRoute: AppRoutes.staffSalaryDetails,
  );
}
