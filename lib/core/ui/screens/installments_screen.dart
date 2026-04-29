import 'package:flutter/material.dart';
import 'package:mizan/core/ui/dialogs/confirm_dialog.dart';
import 'package:mizan/providers/currency_provider.dart';
import 'package:mizan/utils/theme/mizan_colors.dart';
import 'package:provider/provider.dart';
import '../../models/installment_model.dart';
import '../widgets/installment_item.dart';
import '../dialogs/add_installment_dialog.dart';

class InstallmentsScreen extends StatelessWidget {
  const InstallmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = MizanColors.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('الأقساط')),
      body: Stack(
        children: [
         
          Positioned.fill(
            child: Image.asset(
              'assets/images/noquest.gif',
              fit: BoxFit.cover,
            ),
          ),
          Consumer<InstallmentProvider>(
            builder: (context, provider, _) {
              if (provider.installments.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 16),
                      Text('لا توجد أقساط مضافة بعد',
                       style: Theme.of(context).textTheme.bodyLarge,),
                    ],
                  ),
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: provider.installments.length,
                itemBuilder: (context, index) {
                  final item = provider.installments[index];
                  return InstallmentItem(
                    installment: item,
                    onTogglePaid: () => provider.togglePaid(item.id),
                    onDelete: () => _confirmDelete(context, item.id),
                  );
                },
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await showDialog<Installment>(
            context: context,
            builder: (_) => const AddInstallmentDialog(),
          );
          if (result != null) {
            context.read<InstallmentProvider>().addInstallment(result);
          }
        },
        
        child: const Icon(Icons.add),
      ),
    );
  }
// بدلاً من الكود القديم، استخدم:
void _confirmDelete(BuildContext context, String id) async {
  final confirmed = await ConfirmDialog.show(
    context: context,
    title: 'حذف القسط',
    content: 'هل أنت متأكد من حذف هذا القسط؟ لن يمكن التراجع عن هذا الإجراء.',
    confirmText: 'حذف',
    cancelText: 'إلغاء',
    isDestructive: true, // ✅ ليظهر باللون الأحمر
  );
  
  if (confirmed == true && context.mounted) {
    context.read<InstallmentProvider>().deleteInstallment(id);
  }
}
      
        
  }
