import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/realtime_record_list.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/student_fee/student_fee_data.dart';

class StudentFeesListScreen extends StatelessWidget {
  const StudentFeesListScreen({super.key});
  @override
  Widget build(BuildContext context) => const RealtimeRecordList(
    dbPath: 'studentFees',
    title: 'Student Fee',
    primary: 'studentId',
    secondary: 'month',
    detailRoute: AppRoutes.studentFeeDetails,
  );
}
