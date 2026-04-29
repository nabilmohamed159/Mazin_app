import 'package:flutter/material.dart';
import 'package:mizan/utils/theme/mizan_colors.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final bool isPassword;
  final bool isReadOnly;
  final String? Function(String?)? validator;
  final VoidCallback? onEditingComplete;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final VoidCallback? onSuffixTap;
  final VoidCallback? onTap;
  
  // ✅ جديد: للتحكم في إخفاء النص (زي كلمة السر)
  final bool? obscureText;

  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType,
    this.isPassword = false,
    this.isReadOnly = false,
    this.validator,
    this.onEditingComplete,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixTap,
    this.onTap,
    this.obscureText,  // ✅ أضفنا ده
  });

  @override
  Widget build(BuildContext context) {
    final colors = MizanColors.of(context);
    
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText ?? isPassword,  // ✅ أولوية لـ obscureText لو موجود
      readOnly: isReadOnly,
      onTap: onTap,
      onEditingComplete: onEditingComplete,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: colors.accent) : null,
        suffixIcon: suffixIcon != null
            ? IconButton(
                icon: suffixIcon!,
                onPressed: onSuffixTap,
                color: colors.accent,
                splashRadius: 20,
              )
            : null,
        labelStyle: TextStyle(color: colors.onSurface.withValues(alpha: 0.7)),
        filled: true,
        fillColor: colors.surface,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.secondary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
      ),
      validator: validator,
      style: TextStyle(color: colors.onSurface),
      cursorColor: colors.primary,
    );
  }
}