import 'package:flutter/material.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';

class StudentFeeDetailScreen extends StatelessWidget {
  const StudentFeeDetailScreen({
    super.key,
    required this.record,
    required this.isEditing,
  });
  final Map<String, String> record;
  final bool isEditing;
  @override
  Widget build(BuildContext context) => RecordForm(
    module: 'Student Fee',
    record: record,
    isEditing: isEditing,
    fields: const [
      FieldDefinition('Student ID'),
      FieldDefinition('Month'),
      FieldDefinition('Amount', type: TextInputType.number),
      FieldDefinition('Status', options: ['Paid', 'Pending']),
    ],
  );
}
