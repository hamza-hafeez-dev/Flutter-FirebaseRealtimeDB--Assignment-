import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/student/student_data.dart';

class StudentsListScreen extends StatelessWidget {
  const StudentsListScreen({super.key});
  @override
  Widget build(BuildContext context) => const RecordList(
    title: 'Students',
    records: students,
    primary: 'Name',
    secondary: 'Roll Number',
    detailRoute: AppRoutes.studentDetails,
  );
}
