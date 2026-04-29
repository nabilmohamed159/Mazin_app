import 'package:flutter/material.dart';
import 'package:mizan/utils/theme/mizan_colors.dart';

class MenuCard extends StatelessWidget {
  final String title;
  final IconData? icon;
  final String? assetPath;
  final VoidCallback onTap;
  final Color? iconColor;
  final double imageSize;

  const MenuCard.icon({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.iconColor,
    this.imageSize = 32,
  }) : assetPath = null;

  const MenuCard.asset({
    super.key,
    required this.title,
    required this.assetPath,
    required this.onTap,
    this.iconColor,
    this.imageSize = 40,
  }) : icon = null;

  @override
  Widget build(BuildContext context) {
    final colors = MizanColors.of(context);
    
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Card(
          color: colors.surface,
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // حاوية الصورة/الأيقونة
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colors.secondary.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: _buildContent(colors),
                ),
                const SizedBox(height: 12),
                // العنوان
                Text(
                  title,
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // دالة لبناء المحتوى (صورة أو أيقونة)
  Widget _buildContent(MizanColors colors) {
    if (assetPath != null) {
      // 🖼️ عرض صورة من assets
      return Image.asset(
        assetPath!,
        width: imageSize,
        height: imageSize,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          debugPrint('❌ خطأ في تحميل الصورة: $assetPath');
          return Icon(Icons.broken_image, color: colors.error, size: imageSize);
        },
      );
    } else {
      // 🔹 عرض أيقونة
      return Icon(
        icon ?? Icons.dashboard,
        size: imageSize,
        color: iconColor ?? colors.primary,
      );
    }
  }
}