import 'package:flutter/material.dart';
import 'package:flutter_24/auth/loginpage.dart';
import 'package:flutter_24/auth/otp_page.dart';
import 'package:flutter_24/auth/phone_page.dart';
import 'package:flutter_24/auth/signup_page.dart';
import 'package:flutter_24/navigation/route_arguments.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/complaint/complaint_detail_screen.dart';
import 'package:flutter_24/screens/complaint/complaints_list_screen.dart';
import 'package:flutter_24/screens/faq/faq_detail_screen.dart';
import 'package:flutter_24/screens/faq/faqs_list_screen.dart';
import 'package:flutter_24/screens/home/home_page.dart';
import 'package:flutter_24/screens/notification/notification_page.dart';
import 'package:flutter_24/screens/staff/staff_detail_screen.dart';
import 'package:flutter_24/screens/staff/staff_list_screen.dart';
import 'package:flutter_24/screens/staff_salary/staff_salaries_list_screen.dart';
import 'package:flutter_24/screens/staff_salary/staff_salary_detail_screen.dart';
import 'package:flutter_24/screens/student/student_detail_screen.dart';
import 'package:flutter_24/screens/student/students_list_screen.dart';
import 'package:flutter_24/screens/student_fee/student_fee_detail_screen.dart';
import 'package:flutter_24/screens/student_fee/student_fees_list_screen.dart';

Route<dynamic>? onGenerateRoute(RouteSettings settings) {
  final arguments = settings.arguments;

  switch (settings.name) {
    case AppRoutes.home:
      return _page(const HomePage(), settings);
    case AppRoutes.notification:
      return _page(const NotificationPage(), settings);
    case AppRoutes.students:
      return _page(const StudentsListScreen(), settings);
    case AppRoutes.staff:
      return _page(const StaffListScreen(), settings);
    case AppRoutes.studentFees:
      return _page(const StudentFeesListScreen(), settings);
    case AppRoutes.staffSalaries:
      return _page(const StaffSalariesListScreen(), settings);
    case AppRoutes.complaints:
      return _page(const ComplaintsListScreen(), settings);
    case AppRoutes.faqs:
      return _page(const FaqsListScreen(), settings);
    case AppRoutes.login:
      return _page(const LoginPage(), settings);
    case AppRoutes.signup:
      return _page(const SignUpPage(), settings);
    case AppRoutes.phone:
      return _page(const PhonePage(), settings);
    case AppRoutes.otp:
      if (arguments is OtpRouteArgument) {
        return _page(OtpPage(args: arguments), settings);
      }
    case AppRoutes.studentDetails:
      if (arguments is RecordRouteArguments) {
        return _page(
          StudentDetailScreen(
            record: arguments.record,
            isEditing: arguments.isEditing,
          ),
          settings,
        );
      }
    case AppRoutes.staffDetails:
      if (arguments is RecordRouteArguments) {
        return _page(
          StaffDetailScreen(
            record: arguments.record,
            isEditing: arguments.isEditing,
          ),
          settings,
        );
      }
    case AppRoutes.studentFeeDetails:
      if (arguments is RecordRouteArguments) {
        return _page(
          StudentFeeDetailScreen(
            record: arguments.record,
            isEditing: arguments.isEditing,
          ),
          settings,
        );
      }
    case AppRoutes.staffSalaryDetails:
      if (arguments is RecordRouteArguments) {
        return _page(
          StaffSalaryDetailScreen(
            record: arguments.record,
            isEditing: arguments.isEditing,
          ),
          settings,
        );
      }
    case AppRoutes.complaintDetails:
      if (arguments is RecordRouteArguments) {
        return _page(
          ComplaintDetailScreen(
            record: arguments.record,
            isEditing: arguments.isEditing,
          ),
          settings,
        );
      }
    case AppRoutes.faqDetails:
      if (arguments is RecordRouteArguments) {
        return _page(
          FaqDetailScreen(
            record: arguments.record,
            isEditing: arguments.isEditing,
          ),
          settings,
        );
      }
  }

  return _page(const _RouteErrorScreen(), settings);
}

MaterialPageRoute<dynamic> _page(Widget child, RouteSettings settings) {
  return MaterialPageRoute<dynamic>(settings: settings, builder: (_) => child);
}

class _RouteErrorScreen extends StatelessWidget {
  const _RouteErrorScreen();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Page not found')),
    body: const Center(
      child: Text('The requested page or route arguments are invalid.'),
    ),
  );
}
