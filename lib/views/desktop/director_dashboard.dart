import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../services/auth_service.dart';
import '../../models/user.dart';

class DirectorDashboard extends StatefulWidget {
  @override
  _DirectorDashboardState createState() => _DirectorDashboardState();
}

class _DirectorDashboardState extends State<DirectorDashboard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  String userName = 'Director';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));
    _controller.forward();
    _loadUserName();
  }

  void _loadUserName() async {
    final authService = AuthService();
    final user = await authService.getCurrentUser();
    if (user != null && mounted) {
      setState(() {
        userName = user.fullName;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Header
            Text(
              '$userName\'s Dashboard',
              style: TextStyle(
                fontSize: 32.sp,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D3748),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Welcome back, $userName! Here\'s an overview of your operations.',
              style: TextStyle(fontSize: 16.sp, color: Color(0xFF4A5568)),
            ),
            SizedBox(height: 32.h),

            // Summary Cards
            _buildSummaryCards(),

            SizedBox(height: 32.h),

            // Charts Section
            _buildChartsSection(),

            SizedBox(height: 32.h),

            // Quick Actions and Recent Activity
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 1, child: _buildQuickActions()),
                SizedBox(width: 24.w),
                Expanded(flex: 2, child: _buildRecentActivity()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Row(
      children: [
        _buildSummaryCard(
          icon: Icons.people,
          title: 'Total Employees',
          value: '127',
          color: Color(0xFF667eea),
        ),
        SizedBox(width: 16.w),
        _buildSummaryCard(
          icon: Icons.folder,
          title: 'Total Projects',
          value: '34',
          color: Color(0xFF764ba2),
        ),
        SizedBox(width: 16.w),
        _buildSummaryCard(
          icon: Icons.task,
          title: 'Active Tasks',
          value: '89',
          color: Color(0xFFf093fb),
        ),
        SizedBox(width: 16.w),
        _buildSummaryCard(
          icon: Icons.pending,
          title: 'Pending Approvals',
          value: '12',
          color: Color(0xFF4facfe),
        ),
      ],
    );
  }

  Widget _buildSummaryCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.w),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10.w,
              offset: Offset(0, 4.w),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.w),
              ),
              child: Icon(icon, color: color, size: 32.sp),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3748),
                    ),
                  ),
                  Text(
                    title,
                    style: TextStyle(fontSize: 14.sp, color: Color(0xFF4A5568)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animateOnHover(),
    );
  }

  Widget _buildChartsSection() {
    return Row(
      children: [
        Expanded(
          child: _buildChartCard(
            title: 'Employee Performance',
            child: _buildPlaceholderChart('Performance Trend'),
          ),
        ),
        SizedBox(width: 24.w),
        Expanded(
          child: _buildChartCard(
            title: 'Project Status',
            child: _buildPlaceholderChart('Status Distribution'),
          ),
        ),
        SizedBox(width: 24.w),
        Expanded(
          child: _buildChartCard(
            title: 'Revenue Analytics',
            child: _buildPlaceholderChart('Monthly Revenue'),
          ),
        ),
      ],
    );
  }

  Widget _buildChartCard({required String title, required Widget child}) {
    return Container(
      height: 300.h,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.w),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10.w,
            offset: Offset(0, 4.w),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2D3748),
            ),
          ),
          SizedBox(height: 16.h),
          Expanded(child: child),
        ],
      ),
    ).animateOnHover();
  }

  Widget _buildPlaceholderChart(String label) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFF7FAFC),
        borderRadius: BorderRadius.circular(8.w),
        border: Border.all(color: Color(0xFFE2E8F0)),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bar_chart, size: 48.sp, color: Color(0xFFCBD5E0)),
            SizedBox(height: 8.h),
            Text(
              label,
              style: TextStyle(fontSize: 14.sp, color: Color(0xFF718096)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.w),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10.w,
            offset: Offset(0, 4.w),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2D3748),
            ),
          ),
          SizedBox(height: 24.h),
          _buildActionButton(
            icon: Icons.check_circle,
            label: 'Approve Requests',
            onPressed: () {},
          ),
          SizedBox(height: 16.h),
          _buildActionButton(
            icon: Icons.report,
            label: 'View Reports',
            onPressed: () {},
          ),
          SizedBox(height: 16.h),
          _buildActionButton(
            icon: Icons.notifications,
            label: 'Send Notifications',
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 20.sp),
        label: Text(label, style: TextStyle(fontSize: 14.sp)),
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF667eea),
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 20.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.w),
          ),
          elevation: 0,
        ),
      ),
    ).animateOnHover();
  }

  Widget _buildRecentActivity() {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.w),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10.w,
            offset: Offset(0, 4.w),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent Activity',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2D3748),
            ),
          ),
          SizedBox(height: 24.h),
          _buildActivityTable(),
        ],
      ),
    );
  }

  Widget _buildActivityTable() {
    return Container(
      height: 300.h,
      child: SingleChildScrollView(
        child: Table(
          border: TableBorder.all(color: Color(0xFFE2E8F0), width: 1.w),
          columnWidths: {
            0: FlexColumnWidth(2),
            1: FlexColumnWidth(2),
            2: FlexColumnWidth(2),
            3: FlexColumnWidth(3),
            4: FlexColumnWidth(2),
          },
          children: [
            _buildTableHeader(),
            _buildTableRow(
              '2024-01-15',
              'John Doe',
              'Project Alpha',
              'Task Review',
              'Completed',
            ),
            _buildTableRow(
              '2024-01-14',
              'Jane Smith',
              'Project Beta',
              'Code Review',
              'In Progress',
            ),
            _buildTableRow(
              '2024-01-13',
              'Bob Johnson',
              'Project Gamma',
              'Design Approval',
              'Pending',
            ),
            _buildTableRow(
              '2024-01-12',
              'Alice Brown',
              'Project Delta',
              'Testing',
              'Completed',
            ),
            _buildTableRow(
              '2024-01-11',
              'Charlie Wilson',
              'Project Alpha',
              'Deployment',
              'In Progress',
            ),
          ],
        ),
      ),
    );
  }

  TableRow _buildTableHeader() {
    return TableRow(
      decoration: BoxDecoration(color: Color(0xFFF7FAFC)),
      children: [
        _buildTableCell('Date', isHeader: true),
        _buildTableCell('Employee', isHeader: true),
        _buildTableCell('Project', isHeader: true),
        _buildTableCell('Task', isHeader: true),
        _buildTableCell('Status', isHeader: true),
      ],
    );
  }

  TableRow _buildTableRow(
    String date,
    String employee,
    String project,
    String task,
    String status,
  ) {
    return TableRow(
      children: [
        _buildTableCell(date),
        _buildTableCell(employee),
        _buildTableCell(project),
        _buildTableCell(task),
        _buildTableCell(status, isStatus: true),
      ],
    );
  }

  Widget _buildTableCell(
    String text, {
    bool isHeader = false,
    bool isStatus = false,
  }) {
    Color textColor;
    if (isHeader) {
      textColor = Color(0xFF2D3748);
    } else if (isStatus) {
      switch (text) {
        case 'Completed':
          textColor = Colors.green;
          break;
        case 'In Progress':
          textColor = Colors.blue;
          break;
        case 'Pending':
          textColor = Colors.orange;
          break;
        default:
          textColor = Colors.grey;
      }
    } else {
      textColor = Color(0xFF4A5568);
    }

    return Padding(
      padding: EdgeInsets.all(12.w),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: isHeader ? FontWeight.w600 : FontWeight.normal,
          color: textColor,
        ),
      ),
    );
  }
}

extension HoverAnimation on Widget {
  Widget animateOnHover() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..scale(1.0),
        child: this,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 15.w,
              offset: Offset(0, 6.w),
            ),
          ],
        ),
      ),
    );
  }
}
