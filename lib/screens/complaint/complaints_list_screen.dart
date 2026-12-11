import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/realtime_record_list.dart';

class ComplaintsListScreen extends StatelessWidget {
  const ComplaintsListScreen({super.key});
  @override
  Widget build(BuildContext context) => const RealtimeRecordList(
    dbPath: 'complaints',
    title: 'Complaints',
    primary: 'title',
    secondary: 'studentId',
    status: 'status',
    detailRoute: AppRoutes.complaintDetails,
  );
}
