import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/realtime_record_list.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/student/student_data.dart';

class StudentsListScreen extends StatelessWidget {
  const StudentsListScreen({super.key});
  @override
  Widget build(BuildContext context) => const RealtimeRecordList(
    dbPath: 'students',
    title: 'Students',
    primary: 'rollNumber',
    secondary: 'class',
    detailRoute: AppRoutes.studentDetails,
  );
}
