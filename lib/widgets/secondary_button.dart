import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double? width;
  final double? height;
  final Color? borderColor;
  final Color? foregroundColor;

  const SecondaryButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.width,
    this.height,
    this.borderColor,
    this.foregroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style:
          OutlinedButton.styleFrom(
            side: BorderSide(color: borderColor ?? Color(0xFF667eea), width: 2),
            foregroundColor: foregroundColor ?? Color(0xFF667eea),
            padding: EdgeInsets.symmetric(vertical: height ?? 16.h),
            minimumSize: width != null ? Size(width!, height ?? 48.h) : null,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.w),
            ),
          ).copyWith(
            overlayColor: WidgetStateProperty.resolveWith<Color?>((
              Set<WidgetState> states,
            ) {
              if (states.contains(WidgetState.hovered)) {
                return (borderColor ?? Color(0xFF667eea)).withOpacity(0.1);
              }
              return null;
            }),
          ),
      child: Text(
        text,
        style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
      ),
    );
  }
}
