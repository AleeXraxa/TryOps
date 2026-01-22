import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../services/auth_service.dart';
import '../../models/user.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/secondary_button.dart';
import '../desktop/login_screen.dart';
import '../desktop/login_screen.dart' as login;

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  late AnimationController _cardController;
  late Animation<double> _cardFadeAnimation;
  late Animation<Offset> _cardSlideAnimation;

  late AnimationController _fieldController;
  late List<Animation<double>> _fieldAnimations;

  late AnimationController _counterController;
  late Animation<double> _counterAnimation;

  User? _user;

  @override
  void initState() {
    super.initState();

    // Card animation
    _cardController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _cardFadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _cardController, curve: Curves.easeOut));
    _cardSlideAnimation = Tween<Offset>(
      begin: Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _cardController, curve: Curves.easeOut));

    // Field animations
    _fieldController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _fieldAnimations = List.generate(4, (index) {
      return Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: _fieldController,
          curve: Interval(index * 0.15, 1.0, curve: Curves.easeOut),
        ),
      );
    });

    // Counter animation
    _counterController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _counterAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _counterController, curve: Curves.easeOut),
    );

    _cardController.forward();
    _fieldController.forward();
    _counterController.forward();

    _loadUserProfile();
  }

  void _loadUserProfile() async {
    final authService = AuthService();
    final user = await authService.getCurrentUser();
    if (user != null && mounted) {
      setState(() {
        _user = user;
      });
    }
  }

  void _onLogout() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return login.PleaseWaitDialog();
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
  void dispose() {
    _cardController.dispose();
    _fieldController.dispose();
    _counterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Center(
          child: Container(
            width: 800.w,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildProfileCard(),
                SizedBox(height: 32.h),
                _buildStatsSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return SlideTransition(
      position: _cardSlideAnimation,
      child: FadeTransition(
        opacity: _cardFadeAnimation,
        child: Container(
          padding: EdgeInsets.all(40.w),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.95),
            borderRadius: BorderRadius.circular(24.w),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 30.w,
                offset: Offset(0, 12.w),
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 60.w,
                offset: Offset(0, 24.w),
              ),
            ],
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.9),
                Color(0xFFF8FAFC).withOpacity(0.8),
              ],
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Section - Avatar and Basic Info
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    _buildAvatar(),
                    SizedBox(height: 24.h),
                    _buildBasicInfo(),
                  ],
                ),
              ),
              SizedBox(width: 40.w),
              // Right Section - Detailed Info and Actions
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailedInfo(),
                    SizedBox(height: 32.h),
                    _buildActionButtons(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    String initials =
        _user?.fullName.split(' ').map((e) => e[0]).join().toUpperCase() ?? 'U';
    return Tooltip(
      message: 'Edit Avatar',
      child: Container(
        width: 140.w,
        height: 140.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0xFF667eea).withOpacity(0.4),
              blurRadius: 25.w,
              offset: Offset(0, 10.w),
            ),
          ],
        ),
        child: Center(
          child: Text(
            initials,
            style: TextStyle(
              fontSize: 42.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(0.2),
                  offset: Offset(0, 2.w),
                  blurRadius: 4.w,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBasicInfo() {
    return Column(
      children: [
        FadeTransition(
          opacity: _fieldAnimations[0],
          child: SlideTransition(
            position: Tween<Offset>(
              begin: Offset(-0.2, 0),
              end: Offset.zero,
            ).animate(_fieldAnimations[0]),
            child: Text(
              _user?.fullName ?? 'Loading...',
              style: TextStyle(
                fontSize: 32.sp,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D3748),
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        SizedBox(height: 12.h),
        FadeTransition(
          opacity: _fieldAnimations[1],
          child: SlideTransition(
            position: Tween<Offset>(
              begin: Offset(-0.2, 0),
              end: Offset.zero,
            ).animate(_fieldAnimations[1]),
            child: Text(
              _user?.email ?? '',
              style: TextStyle(fontSize: 18.sp, color: Color(0xFF4A5568)),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailedInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FadeTransition(
          opacity: _fieldAnimations[2],
          child: SlideTransition(
            position: Tween<Offset>(
              begin: Offset(0.2, 0),
              end: Offset.zero,
            ).animate(_fieldAnimations[2]),
            child: _buildInfoRow('Role', _user?.role ?? 'Employee'),
          ),
        ),
        SizedBox(height: 16.h),
        FadeTransition(
          opacity: _fieldAnimations[3],
          child: SlideTransition(
            position: Tween<Offset>(
              begin: Offset(0.2, 0),
              end: Offset.zero,
            ).animate(_fieldAnimations[3]),
            child: _buildInfoRow('Joined', _formatDate(_user?.createdAt)),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(12.w),
        border: Border.all(color: Color(0xFFE2E8F0), width: 1.w),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: Color(0xFF4A5568),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: Color(0xFF2D3748),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: SecondaryButton(
            text: 'Edit Profile',
            onPressed: () {
              // TODO: Navigate to edit profile
            },
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: PrimaryButton(text: 'Logout', onPressed: _onLogout),
        ),
      ],
    );
  }

  Widget _buildStatsSection() {
    return Row(
      children: [
        Expanded(
          child: _buildAnimatedStatCard(
            title: 'Total Projects',
            value: 12,
            icon: Icons.folder,
            color: Color(0xFF667eea),
          ),
        ),
        SizedBox(width: 24.w),
        Expanded(
          child: _buildAnimatedStatCard(
            title: 'Tasks Completed',
            value: 89,
            icon: Icons.check_circle,
            color: Color(0xFF48BB78),
          ),
        ),
        SizedBox(width: 24.w),
        Expanded(
          child: _buildAnimatedStatCard(
            title: 'Active Tasks',
            value: 5,
            icon: Icons.schedule,
            color: Color(0xFFED8936),
          ),
        ),
        SizedBox(width: 24.w),
        Expanded(
          child: _buildAnimatedStatCard(
            title: 'Performance',
            value: 95,
            icon: Icons.trending_up,
            color: Color(0xFF9F7AEA),
            suffix: '%',
          ),
        ),
      ],
    );
  }

  Widget _buildAnimatedStatCard({
    required String title,
    required int value,
    required IconData icon,
    required Color color,
    String suffix = '',
  }) {
    return AnimatedBuilder(
      animation: _counterAnimation,
      builder: (context, child) {
        int animatedValue = (_counterAnimation.value * value).toInt();
        return Container(
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.w),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 15.w,
                offset: Offset(0, 4.w),
              ),
            ],
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.white, color.withOpacity(0.02)],
            ),
          ),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12.w),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.2),
                      blurRadius: 8.w,
                      offset: Offset(0, 2.w),
                    ),
                  ],
                ),
                child: Icon(icon, color: color, size: 32.sp),
              ),
              SizedBox(height: 16.h),
              Text(
                '$animatedValue$suffix',
                style: TextStyle(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3748),
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Color(0xFF4A5568),
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Recently';
    return '${date.day}/${date.month}/${date.year}';
  }
}
