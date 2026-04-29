import 'package:flutter/material.dart';
import 'package:mizan/utils/size_helper.dart';
import 'package:mizan/utils/theme/mizan_colors.dart';
import '../../models/currency_model.dart';
import '../widgets/custom_button.dart';

class CurrencyConverterScreen extends StatefulWidget {
  const CurrencyConverterScreen({super.key});

  @override
  State<CurrencyConverterScreen> createState() => _CurrencyConverterScreenState();
}

class _CurrencyConverterScreenState extends State<CurrencyConverterScreen> {
  Currency _fromCurrency = CurrencyData.allCurrencies.first;
  Currency _toCurrency = CurrencyData.allCurrencies[1];
  final _amountCtrl = TextEditingController();
  double? _result;

  void _convert() {
    final amount = double.tryParse(_amountCtrl.text);
    if (amount == null || amount <= 0) return;
    
    // التحويل عبر الدولار كوسيط
    final amountInUSD = amount / _fromCurrency.usdRate;
    final converted = amountInUSD * _toCurrency.usdRate;
    
    setState(() => _result = converted);
  }

  void _swapCurrencies() {
    setState(() {
      final temp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = temp;
      _result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = MizanColors.of(context);
    
    return Scaffold(
      appBar: AppBar(title: const Text('تحويل العملات') ,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(SizeHelper.responsivePadding(context)),
        child: Column(

          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            
            // من عملة
            _buildCurrencyDropdown(
              label: 'من',
              currency: _fromCurrency,
              onChanged: (c) => setState(() {
                _fromCurrency = c!;
                _result = null;
              }),
            ),
            const SizedBox(height: 16),
            
            // زر التبديل
            Center(
              child: IconButton(
                icon: Icon(Icons.swap_vert, color: colors.primary, size: 32),
                onPressed: _swapCurrencies,
                tooltip: 'تبديل',
              ),
            ),
            const SizedBox(height: 16),
            
            // إلى عملة
            _buildCurrencyDropdown(
              label: 'إلى',
              currency: _toCurrency,
              onChanged: (c) => setState(() {
                _toCurrency = c!;
                _result = null;
              }),
            ),
            const SizedBox(height: 24),
            
            // حقل المبلغ
            TextField(
              controller: _amountCtrl,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'المبلغ',
                prefixIcon: Icon(Icons.numbers, color: colors.accent),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: colors.surface,
              ),
              style: TextStyle(color: colors.onSurface),
            ),
            const SizedBox(height: 24),
            
            // زر التحويل
            CustomButton(
              text: 'تحويل',
              onPressed: _convert,
              icon: Icons.calculate,
            ),
            
            // النتيجة
            if (_result != null) ...[
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: colors.secondary),
                ),
                child: Column(
                  children: [
                    Text(
                      'النتيجة',
                      style: TextStyle(
                        color: colors.onSurface.withValues(alpha: 0.7),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${_result!.toStringAsFixed(2)} ${_toCurrency.code}',
                      style: TextStyle(
                        color: colors.primary,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCurrencyDropdown({
    required String label,
    required Currency currency,
    required void Function(Currency?)? onChanged,
  }) {
    final colors = MizanColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.secondary),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Currency>(
          value: currency,
          isExpanded: true,
          dropdownColor: colors.surface,
          icon: Icon(Icons.arrow_drop_down, color: colors.accent),
          style: TextStyle(color: colors.onSurface),
          items: CurrencyData.allCurrencies.map((c) {
            return DropdownMenuItem(
              value: c,
              child: Text('${c.arabicName} - ${c.code}'),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}