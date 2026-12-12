import 'package:flutter/material.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';

class StaffDetailScreen extends StatelessWidget {
  const StaffDetailScreen({
    super.key,
    required this.record,
    required this.isEditing,
  });
  final Map<String, String> record;
  final bool isEditing;
  @override
  Widget build(BuildContext context) => RecordForm(
    module: 'Staff',
    record: record,
    isEditing: isEditing,
    dbPath: 'staff',
    fields: const [
      FieldDefinition('Name', dbKey: 'name'),
      FieldDefinition('Email', dbKey: 'email', type: TextInputType.number),
      FieldDefinition('Role', dbKey: 'role'),
      FieldDefinition('Department', dbKey: 'department'),
    ],
  );
}
