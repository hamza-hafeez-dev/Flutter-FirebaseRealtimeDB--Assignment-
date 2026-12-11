import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/student_fee/student_fee_data.dart';

class StudentFeesListScreen extends StatelessWidget {
  const StudentFeesListScreen({super.key});
  @override
  Widget build(BuildContext context) => const RecordList(
    title: 'Student Fees',
    records: studentFees,
    primary: 'Student ID',
    secondary: 'Month',
    status: 'Status',
    detailRoute: AppRoutes.studentFeeDetails,
  );
}
