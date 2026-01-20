import 'package:flutter/material.dart';
import '../ui/login_page.dart';
import '../ui/register_page.dart';
import '../ui/dashboard_page.dart';
import '../ui/guest_page.dart';
import '../ui/about_app_page.dart';
import '../ui/profile_page.dart';
import '../ui/course_page.dart';
import '../ui/assignment_list_page.dart';
import '../ui/assignment_detail_page.dart';
import '../ui/faculty_page.dart';

class AppRoutes {
  static const login = '/login';
  static const register = '/register';
  static const dashboard = '/dashboard';
  static const guest = '/guest';
  static const aboutApp = '/about';
  static const profile = '/profile';
  static const courses = '/courses';
  static const assignments = '/assignments';
  static const assignmentDetail = '/assignmentDetail';
  static const faculty = '/faculty';

  static Map<String, Widget Function(BuildContext)> getRoutes() {
    return {
      login: (_) => const LoginPage(),
      register: (_) => const RegisterPage(),
      dashboard: (_) => const DashboardPage(),
      guest: (_) => const GuestPage(),
      aboutApp: (_) => AboutAppPage(),
      profile: (_) => const ProfilePage(),
      courses: (_) => const CoursesPage(),
      assignments: (_) => const AssignmentsPage(),
      faculty: (_) => const FacultyPage(),
      assignmentDetail: (context) {
        final assignment =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
        return AssignmentDetailPage(assignment: assignment);
      },
    };
  }
}
