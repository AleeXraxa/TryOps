import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'sidebar_item.dart';

class Sidebar extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;
  final bool isCollapsed;
  final Function(bool) onToggle;
  final VoidCallback onLogout;

  const Sidebar({
    Key? key,
    required this.selectedIndex,
    required this.onItemSelected,
    required this.isCollapsed,
    required this.onToggle,
    required this.onLogout,
  }) : super(key: key);

  @override
  _SidebarState createState() => _SidebarState();
}

class _SidebarState extends State<Sidebar> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _widthAnimation;

  final List<Map<String, dynamic>> _items = [
    {'icon': Icons.dashboard, 'label': 'Dashboard'},
    {'icon': Icons.task, 'label': 'Tasks'},
    {'icon': Icons.folder, 'label': 'Projects'},
    {'icon': Icons.group, 'label': 'Team'},
    {'icon': Icons.attach_money, 'label': 'Finance'},
    {'icon': Icons.bar_chart, 'label': 'Reports'},
    {'icon': Icons.person, 'label': 'Profile'},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _widthAnimation = Tween<double>(
      begin: widget.isCollapsed ? 80.w : 250.w,
      end: widget.isCollapsed ? 80.w : 250.w,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void didUpdateWidget(Sidebar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isCollapsed != widget.isCollapsed) {
      _widthAnimation = Tween<double>(
        begin: oldWidget.isCollapsed ? 80.w : 250.w,
        end: widget.isCollapsed ? 80.w : 250.w,
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _widthAnimation,
      builder: (context, child) {
        return Container(
          width: _widthAnimation.value,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF2D3748), Color(0xFF1A202C)],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10.w,
                offset: Offset(2.w, 0),
              ),
            ],
          ),
          child: Column(
            children: [
              // Header with toggle
              Container(
                padding: widget.isCollapsed
                    ? EdgeInsets.all(8.w)
                    : EdgeInsets.all(16.w),
                child: Row(
                  mainAxisAlignment: widget.isCollapsed
                      ? MainAxisAlignment.center
                      : MainAxisAlignment.spaceBetween,
                  children: [
                    if (!widget.isCollapsed)
                      Text(
                        'TryOps',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    IconButton(
                      onPressed: () => widget.onToggle(!widget.isCollapsed),
                      icon: Icon(
                        widget.isCollapsed
                            ? Icons.arrow_forward_ios
                            : Icons.arrow_back_ios,
                        color: Colors.white,
                        size: 20.sp,
                      ),
                    ),
                  ],
                ),
              ),
              // Items
              Expanded(
                child: ListView.builder(
                  itemCount: _items.length,
                  itemBuilder: (context, index) {
                    final item = _items[index];
                    return widget.isCollapsed
                        ? Tooltip(
                            message: item['label'],
                            child: SidebarItem(
                              icon: item['icon'],
                              label: item['label'],
                              isActive: widget.selectedIndex == index,
                              isCollapsed: widget.isCollapsed,
                              onTap: () => widget.onItemSelected(index),
                            ),
                          )
                        : SidebarItem(
                            icon: item['icon'],
                            label: item['label'],
                            isActive: widget.selectedIndex == index,
                            isCollapsed: widget.isCollapsed,
                            onTap: () => widget.onItemSelected(index),
                          );
                  },
                ),
              ),
              // Logout button
              Container(
                padding: EdgeInsets.all(16.w),
                child: SidebarItem(
                  icon: Icons.logout,
                  label: 'Logout',
                  isActive: false,
                  isCollapsed: widget.isCollapsed,
                  onTap: widget.onLogout,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
