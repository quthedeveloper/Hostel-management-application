import "package:flutter/material.dart";
import 'pages/create_student.dart';
import 'pages/login_page.dart';
import 'pages/student_dashboard.dart';
import 'helpers/colors.dart';
import 'pages/create_manager.dart';
import 'pages/welcome_page.dart';
import 'pages/reset-password.dart';
import 'pages/role-selection.dart';
import 'pages/browse_hostels.dart';
import 'pages/hostel_list.dart';
import 'pages/my_bookings.dart';
import 'pages/student_profile.dart';
import 'pages/manager_dashboard.dart';
import 'pages/hostel_profile.dart';
import 'pages/add_edit_hostel.dart';
import 'pages/room_management.dart';
import 'pages/booking_management.dart';
import 'pages/payment_verification.dart';
import 'pages/manager_profile.dart';
import 'pages/notifications_page.dart';

void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Residential hostel App',
      theme: ThemeData(
        scaffoldBackgroundColor: Light,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 0,
            backgroundColor: Primary,
            foregroundColor: Light,
            textStyle: const TextStyle(fontSize: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/':               (context) => const WelcomePage(),
        '/login_page':     (context) => const LoginPage(),
        '/create_student':  (context) => const CreateStudent(),
        '/create-manager': (context) => const CreateManagerPage(),
        '/reset-password': (context) => const ResetPasswordPage(),
        '/role-selection': (context) => const RoleSelectionScreen(),
        '/student_dashboard': (context) => const StudentDashboard(),
        '/browse_hostels':    (context) => const BrowseHostelsPage(),
        '/hostel_list':       (context) => const HostelListPage(),
        '/my_bookings':       (context) => const MyBookingsPage(),
        '/student_profile':   (context) => const StudentProfilePage(),
        '/manager_dashboard': (context) => const ManagerDashboardPage(),
        '/hostel_profile':    (context) => const HostelProfilePage(),
        '/edit_hostel':       (context) => const AddEditHostelPage(),
        '/room_management':   (context) => const RoomManagementPage(),
        '/booking_management':(context) => const BookingManagementPage(),
        '/payment_verification': (context) => const PaymentVerificationPage(),
        '/manager_profile':   (context) => const ManagerProfilePage(),
        '/notifications':     (context) => const NotificationsPage(),
      },
      
    );
  }
}