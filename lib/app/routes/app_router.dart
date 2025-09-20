import 'package:flutter/material.dart';
import 'package:greenie/presentation/screens/officer/officer_dashboard_screen.dart';
import 'package:greenie/presentation/screens/officer/trash_status_map_screen.dart';
import 'package:greenie/presentation/screens/shared/role_selection_screen.dart';
import 'package:greenie/presentation/screens/user/bin_information_screen.dart';
import 'package:greenie/presentation/screens/user/find_vehicle_map_screen.dart';
import 'package:greenie/presentation/screens/user/points_screen.dart';
import 'package:greenie/presentation/screens/user/redeem_history_screen.dart';
import 'package:greenie/presentation/screens/user/user_dashboard_screen.dart';

class AppRouter {
  static const String roleSelection = '/';
  static const String userDashboard = '/userDashboard';
  static const String findVehicleMap = '/findVehicleMap';
  static const String binInformation = '/binInformation';
  static const String points = '/points';
  static const String redeemHistory = '/redeemHistory';

  static const String officerDashboard = '/officerDashboard';
  static const String trashStatusMap = '/trashStatusMap';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case roleSelection:
        return MaterialPageRoute(builder: (_) => const RoleSelectionScreen());
      case userDashboard:
        return MaterialPageRoute(builder: (_) => const UserDashboardScreen());
      case findVehicleMap:
        return MaterialPageRoute(builder: (_) => const FindVehicleMapScreen());
      case binInformation:
        return MaterialPageRoute(builder: (_) => const BinInformationScreen());
      case points:
        return MaterialPageRoute(builder: (_) => const PointsScreen());
      case redeemHistory:
        return MaterialPageRoute(builder: (_) => const RedeemHistoryScreen());
      case officerDashboard:
        return MaterialPageRoute(builder: (_) => const OfficerDashboardScreen());
      case trashStatusMap:
        return MaterialPageRoute(builder: (_) => const TrashStatusMapScreen());
      default:
        return MaterialPageRoute(builder: (_) => const Text('Error: Route not found'));
    }
  }
}