import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mizan/utils/theme/mizan_colors.dart';
import '../../models/installment_model.dart';

class InstallmentItem extends StatelessWidget {
  final Installment installment;
  final VoidCallback? onTogglePaid;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const InstallmentItem({
    super.key,
    required this.installment,
    this.onTogglePaid,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final colors = MizanColors.of(context);
    final formatter = DateFormat('yyyy-MM-dd', 'ar');
    final isOverdue = installment.isOverdue;

    return Card(
      color: colors.surface,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Checkbox(
          value: installment.isPaid,
          onChanged: (_) => onTogglePaid?.call(),
          checkColor: colors.onPrimary,
        ),
        title: Text(
          installment.title,
          style: TextStyle(
            color: colors.onSurface,
            fontWeight: FontWeight.w600,
            decoration: installment.isPaid ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              '${installment.amount.toStringAsFixed(2)} ج.م',
              style: TextStyle(
                color: isOverdue && !installment.isPaid ? colors.error : colors.accent,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'تاريخ الاستحقاق: ${formatter.format(installment.dueDate)}',
              style: TextStyle(
                color: colors.onSurface.withOpacity(0.7),
                fontSize: 12,
              ),
            ),
            if (installment.notes != null && installment.notes!.isNotEmpty)
              Text(
                installment.notes!,
                style: TextStyle(color: colors.onSurface.withOpacity(0.6), fontSize: 11),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          icon: Icon(Icons.more_vert, color: colors.onSurface),
          color: colors.surface,
          onSelected: (value) {
            if (value == 'edit') onEdit?.call();
            if (value == 'delete') onDelete?.call();
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'edit', child: Text('تعديل')),
            const PopupMenuItem(value: 'delete', child: Text('حذف', style: TextStyle(color: Colors.red))),
          ],
        ),
      ),
    );
  }
}