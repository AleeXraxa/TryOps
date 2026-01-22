import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/secondary_button.dart';
import '../../widgets/custom_text_field.dart';

class AddMemberDialog extends StatefulWidget {
  const AddMemberDialog({super.key});

  @override
  _AddMemberDialogState createState() => _AddMemberDialogState();
}

class _AddMemberDialogState extends State<AddMemberDialog>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _departmentController = TextEditingController();

  String _selectedRole = 'Employee';
  String _selectedStatus = 'Active';
  final String _joinDate = '2024-01-22'; // Placeholder

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _departmentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Container(
            width: 800.w,
            constraints: BoxConstraints(maxHeight: 600.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.w),
              boxShadow: [
                BoxShadow(
                  color: Color.fromRGBO(0, 0, 0, 0.1),
                  blurRadius: 20.w,
                  offset: Offset(0, 10.w),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildHeader(),
                Flexible(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(32.w),
                    child: Form(
                      key: _formKey,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: _buildPersonalInfo()),
                          SizedBox(width: 32.w),
                          Expanded(child: _buildOrganizationInfo()),
                        ],
                      ),
                    ),
                  ),
                ),
                _buildFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add New Team Member',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A202C),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Invite a new member to your organization',
                  style: TextStyle(fontSize: 14.sp, color: Color(0xFF718096)),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: Icon(Icons.close, size: 24.sp, color: Color(0xFF718096)),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Personal Information',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A202C),
          ),
        ),
        SizedBox(height: 20.h),
        _buildTextField('Full Name', _nameController, Icons.person),
        SizedBox(height: 16.h),
        _buildTextField('Email Address', _emailController, Icons.email),
        SizedBox(height: 16.h),
        _buildTextField(
          'Phone Number (Optional)',
          _phoneController,
          Icons.phone,
        ),
        SizedBox(height: 16.h),
        _buildPasswordField('Password', _passwordController),
      ],
    );
  }

  Widget _buildOrganizationInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Organization Information',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A202C),
          ),
        ),
        SizedBox(height: 20.h),
        _buildDropdownField('Role', _selectedRole, [
          'Employee',
          'Admin',
          'Director',
        ]),
        SizedBox(height: 16.h),
        _buildTextField(
          'Department / Team',
          _departmentController,
          Icons.business,
        ),
        SizedBox(height: 16.h),
        _buildDropdownField('Status', _selectedStatus, ['Active', 'Inactive']),
        SizedBox(height: 16.h),
        _buildDateField('Join Date', _joinDate),
      ],
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData icon,
  ) {
    return CustomTextField(
      labelText: label,
      controller: controller,
      prefixIcon: Icon(icon, size: 20.sp, color: Color(0xFF718096)),
    );
  }

  Widget _buildPasswordField(String label, TextEditingController controller) {
    return CustomTextField(
      labelText: label,
      controller: controller,
      obscureText: true,
      prefixIcon: Icon(Icons.lock, size: 20.sp, color: Color(0xFF718096)),
    );
  }

  Widget _buildDropdownField(String label, String value, List<String> items) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.w),
          borderSide: BorderSide(color: Color(0xFFE2E8F0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.w),
          borderSide: BorderSide(color: Color(0xFFE2E8F0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.w),
          borderSide: BorderSide(color: Color(0xFF667eea), width: 2),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      ),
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
      style: TextStyle(fontSize: 14.sp, color: Color(0xFF1A202C)),
    );
  }

  Widget _buildDateField(String label, String value) {
    return CustomTextField(
      labelText: label,
      initialValue: value,
      readOnly: true,
      suffixIcon: Icon(
        Icons.calendar_today,
        size: 20.sp,
        color: Color(0xFF718096),
      ),
      onTap: () {
        // TODO: Show date picker
      },
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SecondaryButton(
            text: 'Cancel',
            onPressed: () => Navigator.of(context).pop(),
          ),
          SizedBox(width: 12.w),
          PrimaryButton(
            text: 'Add Member',
            onPressed: () {
              if (_formKey.currentState?.validate() ?? false) {
                // TODO: Add member logic
                Navigator.of(context).pop();
              }
            },
          ),
        ],
      ),
    );
  }
}
