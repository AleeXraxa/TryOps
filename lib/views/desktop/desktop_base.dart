import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/sidebar.dart';
import '../../services/auth_service.dart';
import '../desktop/login_screen.dart';
import 'director_dashboard.dart';
import 'profile_screen.dart';
import 'team_screen.dart';

class DesktopBase extends StatefulWidget {
  @override
  _DesktopBaseState createState() => _DesktopBaseState();
}

class _DesktopBaseState extends State<DesktopBase> {
  int _selectedIndex = 0;
  bool _isCollapsed = false;

  final List<String> _titles = [
    'Dashboard',
    'Tasks',
    'Projects',
    'Team',
    'Finance',
    'Reports',
    'Profile',
  ];

  void _onItemSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onToggle(bool isCollapsed) {
    setState(() {
      _isCollapsed = isCollapsed;
    });
  }

  void _onLogout() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return PleaseWaitDialog();
      },
    );
    final authService = AuthService();
    await authService.logoutUser();
    if (!mounted) return;
    Navigator.of(context).pop(); // Close loading dialog
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (context) => LoginScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Sidebar(
            selectedIndex: _selectedIndex,
            onItemSelected: _onItemSelected,
            isCollapsed: _isCollapsed,
            onToggle: _onToggle,
            onLogout: _onLogout,
          ),
          Expanded(
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  if (_selectedIndex != 0 &&
                      _selectedIndex != 3 &&
                      _selectedIndex != 6)
                    // Top bar
                    Container(
                      height: 60.h,
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border(
                          bottom: BorderSide(color: Colors.grey[200]!),
                        ),
                      ),
                      child: Row(
                        children: [
                          Text(
                            _titles[_selectedIndex],
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2D3748),
                            ),
                          ),
                          Spacer(),
                          // Placeholder for user avatar or actions
                          CircleAvatar(
                            backgroundColor: Color(0xFF667eea),
                            child: Icon(Icons.person, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  // Content area
                  Expanded(
                    child: _selectedIndex == 0
                        ? DirectorDashboard()
                        : _selectedIndex == 3
                        ? TeamScreen()
                        : _selectedIndex == 6
                        ? ProfileScreen()
                        : Center(
                            child: Text(
                              '${_titles[_selectedIndex]} Content',
                              style: TextStyle(
                                fontSize: 32.sp,
                                color: Colors.grey[500],
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
