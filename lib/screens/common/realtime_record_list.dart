import 'package:flutter/material.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/services/firebase_service.dart';

class RealtimeRecordList extends StatelessWidget {
  const RealtimeRecordList({
    super.key,
    required this.dbPath,
    required this.title,
    required this.primary,
    required this.secondary,
    required this.detailRoute,
    this.status,
  });

  final String dbPath;
  final String title;
  final String primary;
  final String secondary;
  final String detailRoute;
  final String? status;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Map<String, String>>>(
      stream: FirebaseService.instance.streamRecord(dbPath),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(title: Text(title)),
            body: Center(child: Text('Error: ${snapshot.error}')),
          );
        }
        if (!snapshot.hasData) {
          return Scaffold(
            appBar: AppBar(title: Text(title)),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        return RecordList(
          title: title,
          records: snapshot.data!,
          primary: primary,
          secondary: secondary,
          status: status,
          detailRoute: detailRoute,
          dbPath: dbPath,
        );
      },
    );
  }
}
