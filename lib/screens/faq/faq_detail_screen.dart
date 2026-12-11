import 'package:flutter/material.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';

class FaqDetailScreen extends StatelessWidget {
  const FaqDetailScreen({
    super.key,
    required this.record,
    required this.isEditing,
  });
  final Map<String, String> record;
  final bool isEditing;
  @override
  Widget build(BuildContext context) => RecordForm(
    module: 'FAQ',
    dbPath: 'faq',
    record: record,
    isEditing: isEditing,
    fields: const [
      FieldDefinition('Question', lines: 2, dbKey: 'question'),
      FieldDefinition('Answer', lines: 5, dbKey: 'answer'),
    ],
  );
}
