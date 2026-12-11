import 'package:flutter/material.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';

class ComplaintDetailScreen extends StatelessWidget {
  const ComplaintDetailScreen({
    super.key,
    required this.record,
    required this.isEditing,
  });
  final Map<String, String> record;
  final bool isEditing;
  @override
  Widget build(BuildContext context) => RecordForm(
    module: 'Complaint',
    record: record,
    isEditing: isEditing,
    dbPath: 'complaints',
    fields: const [
      FieldDefinition('Student ID', dbKey: 'studentId'),
      FieldDefinition('Title', dbKey: 'title'),
      FieldDefinition('Description', dbKey: 'description', lines: 4),
      FieldDefinition(
        'Status',
        dbKey: 'status',
        options: ['pending', 'resolved'],
      ),
      FieldDefinition('Date', dbKey: 'date', isDate: true),
    ],
  );
}
