import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/services/authservice.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final modules =
        <({String title, IconData icon, Color color, String route})>[
          (
            title: 'Students',
            icon: Icons.school_outlined,
            color: Colors.indigo,
            route: AppRoutes.students,
          ),
          (
            title: 'Staff',
            icon: Icons.badge_outlined,
            color: Colors.teal,
            route: AppRoutes.staff,
          ),
          (
            title: 'Student Fees',
            icon: Icons.receipt_long_outlined,
            color: Colors.orange,
            route: AppRoutes.studentFees,
          ),
          (
            title: 'Staff Salaries',
            icon: Icons.account_balance_wallet_outlined,
            color: Colors.green,
            route: AppRoutes.staffSalaries,
          ),
          (
            title: 'Complaints',
            icon: Icons.report_problem_outlined,
            color: Colors.red,
            route: AppRoutes.complaints,
          ),
          (
            title: 'FAQs',
            icon: Icons.help_outline,
            color: Colors.purple,
            route: AppRoutes.faqs,
          ),
        ];

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF6750A4), Color(0xFF8B6FD1)],
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(
                          Icons.auto_stories_rounded,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ELMS',
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              'Education Management System',
                              style: TextStyle(
                                color: Color(0xFF747586),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton.filledTonal(
                        onPressed: () {},
                        icon: const Icon(Icons.notifications_none_rounded),
                      ),
                      IconButton.filledTonal(
                        tooltip: 'Sign out',
                        onPressed: () async {
                          await AuthService.instance.signOut();
                          if (!context.mounted) return;
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            AppRoutes.login,
                            (r) => false,
                          );
                        },
                        icon: const Icon(Icons.exit_to_app),
                      ),
                    ],
                  ),
                  const SizedBox(height: 34),
                  Text(
                    'Welcome back 👋',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.8,
                    ),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'Everything you need to manage your institution, in one place.',
                    style: TextStyle(color: Color(0xFF747586), fontSize: 15),
                  ),
                  const SizedBox(height: 26),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final columns = constraints.maxWidth >= 850 ? 3 : 2;
                        return GridView.builder(
                          itemCount: modules.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: columns,
                                mainAxisSpacing: 16,
                                crossAxisSpacing: 16,
                                childAspectRatio: constraints.maxWidth < 500
                                    ? 1.05
                                    : 1.35,
                              ),
                          itemBuilder: (context, index) {
                            final module = modules[index];
                            return Material(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(22),
                                side: const BorderSide(
                                  color: Color(0xFFE9E8EF),
                                ),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: InkWell(
                                onTap: () =>
                                    Navigator.pushNamed(context, module.route),
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: module.color.withValues(
                                                alpha: 0.11,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                            ),
                                            child: Icon(
                                              module.icon,
                                              color: module.color,
                                              size: 27,
                                            ),
                                          ),
                                          const Icon(
                                            Icons.arrow_outward_rounded,
                                            color: Color(0xFFA4A4B1),
                                            size: 21,
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      Text(
                                        module.title,
                                        style: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      const Text(
                                        'View and manage records',
                                        style: TextStyle(
                                          color: Color(0xFF858593),
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
