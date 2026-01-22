import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'add_member_dialog.dart';

class TeamScreen extends StatefulWidget {
  @override
  _TeamScreenState createState() => _TeamScreenState();
}

class _TeamScreenState extends State<TeamScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  String _selectedRole = 'All';
  String _selectedStatus = 'All';
  String _searchQuery = '';
  Map<String, dynamic>? _selectedMember;

  final List<Map<String, dynamic>> _teamMembers = [
    {
      'name': 'John Doe',
      'email': 'john@tryops.com',
      'role': 'Director',
      'department': 'Management',
      'status': 'Active',
      'joinedDate': '2023-01-15',
      'performance': 95,
      'projects': 5,
      'tasksCompleted': 127,
    },
    {
      'name': 'Jane Smith',
      'email': 'jane@tryops.com',
      'role': 'Admin',
      'department': 'Operations',
      'status': 'Active',
      'joinedDate': '2023-02-20',
      'performance': 88,
      'projects': 3,
      'tasksCompleted': 89,
    },
    {
      'name': 'Bob Johnson',
      'email': 'bob@tryops.com',
      'role': 'Employee',
      'department': 'Development',
      'status': 'Active',
      'joinedDate': '2023-03-10',
      'performance': 92,
      'projects': 4,
      'tasksCompleted': 156,
    },
    {
      'name': 'Alice Brown',
      'email': 'alice@tryops.com',
      'role': 'Employee',
      'department': 'Design',
      'status': 'Inactive',
      'joinedDate': '2023-04-05',
      'performance': 85,
      'projects': 2,
      'tasksCompleted': 78,
    },
    {
      'name': 'Charlie Wilson',
      'email': 'charlie@tryops.com',
      'role': 'Admin',
      'department': 'HR',
      'status': 'Active',
      'joinedDate': '2023-01-30',
      'performance': 90,
      'projects': 3,
      'tasksCompleted': 95,
    },
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeOut));
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(32.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  SizedBox(height: 32.h),
                  _buildOverview(),
                  SizedBox(height: 32.h),
                  _buildAnalytics(),
                  SizedBox(height: 32.h),
                  _buildDirectory(),
                ],
              ),
            ),
          ),
          if (_selectedMember != null) _buildMemberDetailPanel(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Team',
                style: TextStyle(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A202C),
                  letterSpacing: -0.5,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'Manage your organization\'s team members',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Color(0xFF718096),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        OutlinedButton.icon(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => AddMemberDialog(),
            );
          },
          icon: Icon(Icons.add, size: 16.sp),
          label: Text('Add Member'),
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            side: BorderSide(color: Color(0xFF667eea)),
            foregroundColor: Color(0xFF667eea),
            textStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }

  Widget _buildOverview() {
    return Row(
      children: [
        _buildOverviewCard('Total Members', '5', Icons.people),
        SizedBox(width: 24.w),
        _buildOverviewCard('Active Members', '4', Icons.check_circle),
        SizedBox(width: 24.w),
        _buildOverviewCard('Departments', '5', Icons.business),
        SizedBox(width: 24.w),
        _buildOverviewCard('New (30d)', '1', Icons.person_add),
      ],
    );
  }

  Widget _buildOverviewCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.w),
          border: Border.all(color: Color(0xFFE2E8F0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20.sp, color: Color(0xFF718096)),
            SizedBox(height: 12.h),
            Text(
              value,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A202C),
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              title,
              style: TextStyle(
                fontSize: 12.sp,
                color: Color(0xFF718096),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalytics() {
    return Row(
      children: [
        Expanded(child: _buildAnalyticsCard('Role Distribution')),
        SizedBox(width: 24.w),
        Expanded(child: _buildAnalyticsCard('Status Overview')),
      ],
    );
  }

  Widget _buildAnalyticsCard(String title) {
    return Container(
      height: 200.h,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.w),
        border: Border.all(color: Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A202C),
            ),
          ),
          SizedBox(height: 16.h),
          Expanded(
            child: Center(
              child: Text(
                'Chart Placeholder',
                style: TextStyle(fontSize: 14.sp, color: Color(0xFFCBD5E0)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDirectory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Controls
        Row(
          children: [
            Expanded(
              child: TextField(
                onChanged: (value) => setState(() => _searchQuery = value),
                decoration: InputDecoration(
                  hintText: 'Search members...',
                  prefixIcon: Icon(
                    Icons.search,
                    size: 20.sp,
                    color: Color(0xFF718096),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6.w),
                    borderSide: BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6.w),
                    borderSide: BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6.w),
                    borderSide: BorderSide(color: Color(0xFF667eea)),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 10.h,
                  ),
                ),
                style: TextStyle(fontSize: 14.sp),
              ),
            ),
            SizedBox(width: 16.w),
            _buildFilterDropdown('Role', _selectedRole, [
              'All',
              'Director',
              'Admin',
              'Employee',
            ]),
            SizedBox(width: 12.w),
            _buildFilterDropdown('Status', _selectedStatus, [
              'All',
              'Active',
              'Inactive',
            ]),
          ],
        ),
        SizedBox(height: 16.h),
        // Table
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.w),
            border: Border.all(color: Color(0xFFE2E8F0)),
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: Color(0xFFF7FAFC),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8.w),
                    topRight: Radius.circular(8.w),
                  ),
                ),
                child: Row(
                  children: [
                    SizedBox(width: 48.w), // Avatar space
                    Expanded(
                      flex: 3,
                      child: Text('Member', style: _headerStyle),
                    ),
                    Expanded(flex: 2, child: Text('Role', style: _headerStyle)),
                    Expanded(
                      flex: 2,
                      child: Text('Department', style: _headerStyle),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text('Status', style: _headerStyle),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text('Joined', style: _headerStyle),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text('Performance', style: _headerStyle),
                    ),
                    SizedBox(width: 80.w), // Actions space
                  ],
                ),
              ),
              // Rows
              ..._getFilteredMembers().map((member) => _buildTableRow(member)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFilterDropdown(String label, String value, List<String> items) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFFE2E8F0)),
        borderRadius: BorderRadius.circular(6.w),
      ),
      child: DropdownButton<String>(
        value: value,
        items: items.map((item) {
          return DropdownMenuItem(
            value: item,
            child: Text(item, style: TextStyle(fontSize: 14.sp)),
          );
        }).toList(),
        onChanged: (newValue) {
          setState(() {
            if (label == 'Role') _selectedRole = newValue!;
            if (label == 'Status') _selectedStatus = newValue!;
          });
        },
        underline: SizedBox(),
        icon: Icon(Icons.keyboard_arrow_down, size: 16.sp),
        style: TextStyle(fontSize: 14.sp, color: Color(0xFF1A202C)),
      ),
    );
  }

  Widget _buildTableRow(Map<String, dynamic> member) {
    final isSelected = _selectedMember == member;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => setState(() => _selectedMember = member),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: isSelected ? Color(0xFFF7FAFC) : Colors.white,
            border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20.w,
                backgroundColor: Color(0xFF667eea),
                child: Text(
                  member['name']
                      .split(' ')
                      .map((e) => e[0])
                      .join()
                      .toUpperCase(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(member['name'], style: _rowStyle),
                    Text(member['email'], style: _subRowStyle),
                  ],
                ),
              ),
              Expanded(flex: 2, child: Text(member['role'], style: _rowStyle)),
              Expanded(
                flex: 2,
                child: Text(member['department'], style: _rowStyle),
              ),
              Expanded(
                flex: 2,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: member['status'] == 'Active'
                        ? Color(0xFFE6FFFA)
                        : Color(0xFFFEE2E2),
                    borderRadius: BorderRadius.circular(12.w),
                  ),
                  child: Text(
                    member['status'],
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: member['status'] == 'Active'
                          ? Color(0xFF38A169)
                          : Color(0xFFE53E3E),
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(member['joinedDate'], style: _rowStyle),
              ),
              Expanded(
                flex: 2,
                child: Text('${member['performance']}%', style: _rowStyle),
              ),
              SizedBox(
                width: 80.w,
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.more_vert,
                        size: 16.sp,
                        color: Color(0xFF718096),
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMemberDetailPanel() {
    return Container(
      width: 320.w,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(left: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
            ),
            child: Row(
              children: [
                Text(
                  'Member Details',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A202C),
                  ),
                ),
                Spacer(),
                IconButton(
                  icon: Icon(Icons.close, size: 20.sp),
                  onPressed: () => setState(() => _selectedMember = null),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 40.w,
                      backgroundColor: Color(0xFF667eea),
                      child: Text(
                        _selectedMember!['name']
                            .split(' ')
                            .map((e) => e[0])
                            .join()
                            .toUpperCase(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Center(
                    child: Column(
                      children: [
                        Text(
                          _selectedMember!['name'],
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1A202C),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          _selectedMember!['email'],
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Color(0xFF718096),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),
                  _buildDetailRow('Role', _selectedMember!['role']),
                  _buildDetailRow('Department', _selectedMember!['department']),
                  _buildDetailRow('Status', _selectedMember!['status']),
                  _buildDetailRow('Joined', _selectedMember!['joinedDate']),
                  _buildDetailRow(
                    'Performance',
                    '${_selectedMember!['performance']}%',
                  ),
                  _buildDetailRow(
                    'Projects',
                    '${_selectedMember!['projects']}',
                  ),
                  _buildDetailRow(
                    'Tasks Completed',
                    '${_selectedMember!['tasksCompleted']}',
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            side: BorderSide(color: Color(0xFF667eea)),
                          ),
                          child: Text('View Profile'),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF667eea),
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                          ),
                          child: Text('Message'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14.sp,
              color: Color(0xFF718096),
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14.sp,
              color: Color(0xFF1A202C),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getFilteredMembers() {
    return _teamMembers.where((member) {
      final roleMatch =
          _selectedRole == 'All' || member['role'] == _selectedRole;
      final statusMatch =
          _selectedStatus == 'All' || member['status'] == _selectedStatus;
      final searchMatch =
          _searchQuery.isEmpty ||
          member['name'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
          member['email'].toLowerCase().contains(_searchQuery.toLowerCase());
      return roleMatch && statusMatch && searchMatch;
    }).toList();
  }

  TextStyle get _headerStyle => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    color: Color(0xFF4A5568),
    letterSpacing: 0.5,
  );

  TextStyle get _rowStyle => TextStyle(
    fontSize: 14.sp,
    color: Color(0xFF1A202C),
    fontWeight: FontWeight.w500,
  );

  TextStyle get _subRowStyle =>
      TextStyle(fontSize: 12.sp, color: Color(0xFF718096));
}
