import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/realtime_record_list.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/staff/staff_data.dart';

class StaffListScreen extends StatelessWidget {
  const StaffListScreen({super.key});
  @override
  Widget build(BuildContext context) => const RealtimeRecordList(
    dbPath: 'staff',
    title: 'Staff',
    primary: 'name',
    secondary: 'role',
    detailRoute: AppRoutes.staffDetails,
  );
}
