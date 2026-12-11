import 'package:flutter/material.dart';
import 'package:flutter_24/services/firebase_service.dart';
import 'package:flutter_24/navigation/route_arguments.dart';

class FieldDefinition {
  const FieldDefinition(
    this.name, {
    this.dbKey,
    this.type = TextInputType.text,
    this.lines = 1,
    this.options,
    this.isDate = false,
  });

  final String name;
  final String? dbKey;
  final TextInputType type;
  final int lines;
  final List<String>? options;
  final bool isDate;

  String get key => dbKey ?? name;
}

class RecordList extends StatelessWidget {
  const RecordList({
    super.key,
    required this.title,
    required this.records,
    required this.primary,
    required this.secondary,
    required this.detailRoute,
    this.status,
    this.dbPath,
  });

  final String title;
  final String primary;
  final String secondary;
  final String detailRoute;
  final String? status;
  final String? dbPath;
  final List<Map<String, String>> records;

  void _open(BuildContext context, Map<String, String> record, bool isEditing) {
    Navigator.pushNamed(
      context,
      detailRoute,
      arguments: RecordRouteArguments(record: record, isEditing: isEditing),
    );
  }

  void _confirmDelete(BuildContext context, Map<String, dynamic> record) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.delete_outline_rounded,
            color: Colors.red.shade600,
            size: 28,
          ),
        ),
        title: const Text('Delete Record', textAlign: TextAlign.center),
        content: const Text(
          'Are you sure you want to delete this record? This action cannot be undone.',
          textAlign: TextAlign.center,
        ),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton.icon(
            onPressed: () async {
              Navigator.pop(dialogContext);
              if (dbPath != null) {
                await FirebaseService.instance.removeRecord(
                  dbPath!,
                  record['id']!,
                );
              }
            },
            style: FilledButton.styleFrom(backgroundColor: Colors.red.shade600),
            icon: const Icon(Icons.delete_outline_rounded, size: 18),
            label: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(title),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Center(
            child: Text(
              '${records.length} records',
              style: const TextStyle(color: Color(0xFF747586), fontSize: 13),
            ),
          ),
        ),
      ],
    ),
    body: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 850),
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
          itemCount: records.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 18, top: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Manage $title',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Select a record to view its complete information.',
                      style: TextStyle(color: Color(0xFF747586)),
                    ),
                  ],
                ),
              );
            }
            final record = records[index - 1];
            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: const BorderSide(color: Color(0xFFE9E8EF)),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.fromLTRB(18, 12, 10, 12),
                onTap: () => _open(context, record, false),
                title: Text(
                  record[primary] ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          record[secondary] ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (status != null)
                        StatusChip(label: record[status] ?? ''),
                    ],
                  ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton.filledTonal(
                      tooltip: 'Edit',
                      onPressed: () => _open(context, record, true),
                      icon: const Icon(Icons.edit_outlined),
                    ),
                    IconButton.filledTonal(
                      tooltip: 'Delete',
                      onPressed: () => _confirmDelete(context, record),
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFFFFECEC),
                      ),
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.red,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    ),
  );
}

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final value = label.toLowerCase();
    final good = value == 'paid' || value == 'resolved';
    final color = good
        ? Colors.green
        : (value == 'open' ? Colors.red : Colors.orange);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color.shade700,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class RecordForm extends StatefulWidget {
  const RecordForm({
    super.key,
    this.dbPath,
    required this.module,
    required this.record,
    required this.isEditing,
    required this.fields,
  });
  final String? dbPath;
  final String module;
  final Map<String, String> record;
  final bool isEditing;
  final List<FieldDefinition> fields;

  @override
  State<RecordForm> createState() => _RecordFormState();
}

class _RecordFormState extends State<RecordForm> {
  late final Map<String, TextEditingController> controllers;

  @override
  void initState() {
    super.initState();
    controllers = {
      for (final field in widget.fields)
        field.key: TextEditingController(text: widget.record[field.key] ?? ''),
    };
  }

  @override
  void dispose() {
    for (final controller in controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDate(FieldDefinition field) async {
    final current =
        DateTime.tryParse(controllers[field.key]!.text) ?? DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (selected != null) {
      setState(
        () => controllers[field.key]!.text = selected
            .toIso8601String()
            .split('T')
            .first,
      );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF8F8FB),
    appBar: AppBar(
      title: Text(
        widget.isEditing
            ? 'Update ${widget.module}'
            : '${widget.module} Details',
      ),
    ),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 14, 22, 36),
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: widget.isEditing
                      ? const Color(0xFFF0EDFA)
                      : const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Icon(
                      widget.isEditing
                          ? Icons.edit_note_rounded
                          : Icons.visibility_outlined,
                      color: const Color(0xFF6750A4),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        widget.isEditing
                            ? 'Update the information below, then save your changes.'
                            : 'This record is read-only. Use the edit button from the list to make changes.',
                        style: const TextStyle(height: 1.35),
                      ),
                    ),
                  ],
                ),
              ),
              for (final field in widget.fields)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: field.options == null
                      ? TextField(
                          controller: controllers[field.key],
                          readOnly: !widget.isEditing || field.isDate,
                          keyboardType: field.type,
                          maxLines: field.lines,
                          onTap: widget.isEditing && field.isDate
                              ? () => _pickDate(field)
                              : null,
                          decoration: InputDecoration(
                            labelText: field.name,
                            filled: true,
                            fillColor: widget.isEditing
                                ? Colors.white
                                : const Color(0xFFF1F1F5),
                            suffixIcon: field.isDate
                                ? const Icon(Icons.calendar_today_outlined)
                                : null,
                          ),
                        )
                      : DropdownButtonFormField<String>(
                          initialValue: controllers[field.key]!.text,
                          decoration: InputDecoration(
                            labelText: field.name,
                            filled: true,
                            fillColor: Colors.white,
                          ),
                          items: field.options!
                              .map(
                                (value) => DropdownMenuItem(
                                  value: value,
                                  child: Text(value),
                                ),
                              )
                              .toList(),
                          onChanged: widget.isEditing
                              ? (value) => setState(
                                  () => controllers[field.key]!.text =
                                      value ?? '',
                                )
                              : null,
                        ),
                ),
              if (widget.isEditing)
                SizedBox(
                  height: 54,
                  child: FilledButton(
                    onPressed: () async {
                      final id = widget.record['id'];
                      debugPrint('dbPath=${widget.dbPath}, id=$id');

                      if (widget.dbPath == null || id == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('dbPath ya id missing hai!'),
                          ),
                        );
                        return;
                      }

                      final data = <String, Object>{};
                      for (final field in widget.fields) {
                        final text = controllers[field.key]!.text;
                        data[field.key] = field.type == TextInputType.number
                            ? (int.tryParse(text) ?? text)
                            : text;
                      }

                      try {
                        await FirebaseService.instance.updateRecord(
                          widget.dbPath!,
                          widget.record['id']!,
                          data,
                        );
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Record Updated')),
                        );
                        Navigator.pop(context);
                      } catch (e) {
                        debugPrint('Update failed: $e');
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Update failed: $e')),
                        );
                      }
                    },
                    child: const Text('Update Record'),
                  ),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}
