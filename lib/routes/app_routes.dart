import 'package:activity_tracker/features/createtask/create_task.dart';
import 'package:activity_tracker/features/dashboard/view/dashboard_view.dart';
import 'package:activity_tracker/features/login/view.dart';
import 'package:activity_tracker/features/sign_up/view.dart';
import 'package:activity_tracker/features/splash/view.dart';
import 'package:activity_tracker/routes/approutes_name.dart';


final routes = {
  ApproutesName.splash: (context) => const SplashScreen(),
  ApproutesName.login: (context) => const LoginScreen(),
  ApproutesName.signup: (context) => const SignUp(),
  ApproutesName.dashboard: (context) => const DashboardView(),
  ApproutesName.createtask: (context) => const CreateTaskScreen(),
};



