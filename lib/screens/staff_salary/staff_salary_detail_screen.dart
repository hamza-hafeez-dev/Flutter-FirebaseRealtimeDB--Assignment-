import 'package:flutter/material.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';

class StaffSalaryDetailScreen extends StatelessWidget {
  const StaffSalaryDetailScreen({
    super.key,
    required this.record,
    required this.isEditing,
  });
  final Map<String, String> record;
  final bool isEditing;
  @override
  Widget build(BuildContext context) => RecordForm(
    module: 'Staff Salary',
    record: record,
    isEditing: isEditing,
    fields: const [
      FieldDefinition('Staff ID', dbKey: 'staffId'),
      FieldDefinition('Month', dbKey: 'month'),
      FieldDefinition('Amount', dbKey: 'amount'),
      FieldDefinition('Status', dbKey: 'status', options: ['paid', 'pending']),
    ],
  );
}
