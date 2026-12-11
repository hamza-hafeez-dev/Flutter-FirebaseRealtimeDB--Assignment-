import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/realtime_record_list.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/faq/faq_data.dart';

class FaqsListScreen extends StatelessWidget {
  const FaqsListScreen({super.key});
  @override
  Widget build(BuildContext context) => const RealtimeRecordList(
    dbPath: 'faq',
    title: 'FAQs',
    primary: 'question',
    secondary: 'answer',
    detailRoute: AppRoutes.faqDetails,
  );
}
