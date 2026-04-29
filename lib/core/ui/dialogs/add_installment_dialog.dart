import 'package:flutter/material.dart';
import 'package:mizan/utils/constants.dart';
import '../../models/installment_model.dart';
import '../widgets/custom_text_field.dart';

class AddInstallmentDialog extends StatefulWidget {
  const AddInstallmentDialog({super.key});

  @override
  State<AddInstallmentDialog> createState() => _AddInstallmentDialogState();
}

class _AddInstallmentDialogState extends State<AddInstallmentDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 30));

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final newInstallment = Installment(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleCtrl.text.trim(),
        amount: double.parse(_amountCtrl.text),
        dueDate: _selectedDate,
        notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
      );
      Navigator.of(context).pop(newInstallment);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('إضافة قسط جديد'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(label: 'عنوان القسط', controller: _titleCtrl, validator: Validators.required),
              const SizedBox(height: 12),
              CustomTextField(label: 'المبلغ', controller: _amountCtrl, keyboardType: TextInputType.number, validator: Validators.number),
              const SizedBox(height: 12),
              ListTile(
                title: Text('تاريخ الاستحقاق: ${_selectedDate.toString().split(' ')[0]}'),
                trailing: const Icon(Icons.calendar_today),
                onTap: _pickDate,
                contentPadding: EdgeInsets.zero,
              ),
              const SizedBox(height: 12),
              CustomTextField(label: 'ملاحظات (اختياري)', controller: _notesCtrl),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')),
        ElevatedButton(onPressed: _submit, child: const Text('إضافة')),
      ],
    );
  }
}