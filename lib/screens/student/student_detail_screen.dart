import 'package:flutter/material.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';

class StudentDetailScreen extends StatelessWidget {
  const StudentDetailScreen({
    super.key,
    required this.record,
    required this.isEditing,
  });
  final Map<String, String> record;
  final bool isEditing;
  @override
  Widget build(BuildContext context) => RecordForm(
    module: 'Student',
    record: record,
    isEditing: isEditing,
    fields: const [
      FieldDefinition('Name', dbKey: 'name'),
      FieldDefinition('Email', dbKey: 'email'),
      FieldDefinition('RollNumber', dbKey: 'rollnumber'),
      FieldDefinition('Class', dbKey: 'class'),
    ],
  );
}
