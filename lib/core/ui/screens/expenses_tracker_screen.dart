import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:mizan/core/models/user_model.dart';
import 'package:mizan/providers/auth_provider.dart';
import 'package:mizan/providers/currency_provider.dart';
import 'package:mizan/utils/size_helper.dart';
import 'package:mizan/utils/theme/mizan_colors.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';



class ExpensesTrackerScreen extends StatefulWidget {
  const ExpensesTrackerScreen({super.key});

  @override
  State<ExpensesTrackerScreen> createState() => _ExpensesTrackerScreenState();
}

class _ExpensesTrackerScreenState extends State<ExpensesTrackerScreen> {
  // نسب المصروفات الأساسية
  double _fixed = 50;
  double _variable = 30;
  double _savings = 20;
  
  // نسبة الأقساط (تُحسب تلقائياً)
  double _installmentsPercent = 0;
  
  // بيانات الاسقاط السنوي
  double _monthlySavings = 0;
  double _projectedYearly = 0;
  double _totalInstallmentsYearly = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _calculateData();
  }

  void _calculateData() {
    final user = context.read<UserProvider>().user;
    final installments = context.read<InstallmentProvider>().installments;
    
    if (user != null) {
      // حساب نسبة الأقساط من الراتب
      final unpaidInstallments = installments
          .where((i) => !i.isPaid)
          .fold(0.0, (sum, i) => sum + i.amount);
      
      if (user.salary > 0) {
        _installmentsPercent = (unpaidInstallments / user.salary * 100).clamp(0, 100);
      }
      
      // حساب الادخار الشهري المتوقع
      _monthlySavings = user.salary * (_savings / 100);
      
      // الاسقاط السنوي
      _projectedYearly = _monthlySavings * 12;
      _totalInstallmentsYearly = unpaidInstallments * 12;
    }
  }

  void _updateChart(double fixed, double variable, double savings) {
    setState(() {
      _fixed = fixed;
      _variable = variable;
      _savings = savings;
      _calculateData(); // إعادة الحساب بعد التعديل
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = MizanColors.of(context);
    final user = context.watch<UserProvider>().user;
    final currencyFormat = NumberFormat.currency(locale: 'ar_EG', symbol: 'ج.م ');
    
    // تجهيز بيانات الرسم البياني
    final sections = <PieChartSectionData>[
      PieChartSectionData(
        value: _fixed,
        title: '${_fixed.toStringAsFixed(0)}%',
        color: colors.primary,
        radius: 50,
        titleStyle: TextStyle(color: colors.onPrimary, fontWeight: FontWeight.bold, fontSize: 14),
      ),
      PieChartSectionData(
        value: _variable,
        title: '${_variable.toStringAsFixed(0)}%',
        color: colors.secondary,
        radius: 50,
        titleStyle: TextStyle(color: colors.onPrimary, fontWeight: FontWeight.bold, fontSize: 14),
      ),
      PieChartSectionData(
        value: _savings,
        title: '${_savings.toStringAsFixed(0)}%',
        color: colors.accent,
        radius: 50,
        titleStyle: TextStyle(color: colors.onPrimary, fontWeight: FontWeight.bold, fontSize: 14),
      ),
    ];
    
    // ✅ إضافة قسم الأقساط لو فيه أقساط غير مدفوعة
    if (_installmentsPercent > 0) {
      sections.add(
        PieChartSectionData(
          value: _installmentsPercent,
          title: '${_installmentsPercent.toStringAsFixed(0)}%',
          color: colors.error, // لون مميز للأقساط
          radius: 50,
          titleStyle: TextStyle(color: colors.onPrimary, fontWeight: FontWeight.bold, fontSize: 12),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('تنظيم المصروفات')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(SizeHelper.responsivePadding(context)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 📊 الرسم البياني
            _buildChartCard(colors, sections),
            const SizedBox(height: 20),
            
            // 📋 مفتاح الألوان (Legend)
            _buildLegend(colors),
            const SizedBox(height: 24),
            
            // 💰 كارت الاسقاط السنوي (الميزة الجديدة ✨)
            _buildProjectionCard(colors, currencyFormat, user),
            const SizedBox(height: 24),
            
            // 📦 كارت ملخص الأقساط (الميزة الجديدة ✨)
            if (_installmentsPercent > 0)
              _buildInstallmentsSummaryCard(colors, currencyFormat),
            
            const SizedBox(height: 32),
            
            // ✏️ زر تعديل النسب
            ElevatedButton.icon(
              onPressed: () => _showAdjustDialog(context),
              icon: const Icon(Icons.edit_note),
              label: const Text('تعديل النسب'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🎨 كارت الرسم البياني
  Widget _buildChartCard(MizanColors colors, List<PieChartSectionData> sections) {
    return Card(
      color: colors.surface,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'توزيع المصروفات الشهرية',
              style: TextStyle(
                color: colors.onSurface,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 250,
              child: PieChart(
                PieChartData(
                  sections: sections,
                  sectionsSpace: 3,
                  centerSpaceRadius: 45,
                  startDegreeOffset: 270,
                  borderData: FlBorderData(show: false),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 📋 مفتاح الألوان
  Widget _buildLegend(MizanColors colors) {
    return Column(
      children: [
        _legendRow(colors.primary, 'المصروفات الثابتة', _fixed, colors),
        _legendRow(colors.secondary, 'المصروفات المتغيرة', _variable, colors),
        _legendRow(colors.accent, 'الادخار', _savings, colors),
        if (_installmentsPercent > 0)
          _legendRow(colors.error, 'الأقساط المستحقة', _installmentsPercent, colors),
      ],
    );
  }

  Widget _legendRow(Color color, String label, double value, dynamic colors) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(width: 18, height: 18, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(5))),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: TextStyle(color: colors.onSurface, fontSize: 14))),
          Text('${value.toStringAsFixed(1)}%', style: TextStyle(color: colors.onSurface, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // 💰 كارت الاسقاط السنوي (✨ الميزة الجديدة)
  Widget _buildProjectionCard(MizanColors colors, NumberFormat fmt, UserModel? user) {
    return Card(
      color: colors.surface,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.trending_up, color: colors.success, size: 24),
                const SizedBox(width: 8),
                Text(
                  'متوقع الادخار السنوي',
                  style: TextStyle(color: colors.onSurface, fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // الشبكة: شهري / سنوي
            Row(
              children: [
                Expanded(
                  child: _infoBox(
                    colors,
                    title: 'ادخار شهري',
                    value: fmt.format(_monthlySavings),
                    subtitle: '(${_savings.toStringAsFixed(0)}% من الراتب)',
                    icon: Icons.calendar_month,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _infoBox(
                    colors,
                    title: 'بعد سنة',
                    value: fmt.format(_projectedYearly),
                    subtitle: 'بدون فوائد',
                    icon: Icons.account_balance_wallet,
                    isHighlight: true,
                  ),
                ),
              ],
            ),
            
            // ملاحظة صغيرة
            if (user != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  'بناءً على راتبك: ${fmt.format(user.salary)}',
                  style: TextStyle(color: colors.onSurface.withValues(alpha: 0.6), fontSize: 12),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // 📦 كارت ملخص الأقساط (✨ الميزة الجديدة)
  Widget _buildInstallmentsSummaryCard(MizanColors colors, NumberFormat fmt) {
    final installments = context.watch<InstallmentProvider>().installments;
    final unpaid = installments.where((i) => !i.isPaid).toList();
    final totalUnpaid = unpaid.fold(0.0, (sum, i) => sum + i.amount);
    
    return Card(
      color: colors.surface,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.receipt_long, color: colors.error, size: 24),
                const SizedBox(width: 8),
                Text(
                  'ملخص الأقساط',
                  style: TextStyle(color: colors.onSurface, fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: _infoBox(
                    colors,
                    title: 'متبقٍ حالياً',
                    value: fmt.format(totalUnpaid),
                    subtitle: '${unpaid.length} أقساط',
                    icon: Icons.pending_actions,
                    valueColor: colors.error,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _infoBox(
                    colors,
                    title: 'توقع سنوي',
                    value: fmt.format(totalUnpaid * 12),
                    subtitle: 'لو اتكررت',
                    icon: Icons.calendar_today,
                  ),
                ),
              ],
            ),
            
            // شريط تقدم بسيط
            if (context.watch<UserProvider>().user?.salary != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('نسبة الأقساط من الراتب', style: TextStyle(color: colors.onSurface.withValues(alpha: 0.7), fontSize: 12)),
                        Text('${_installmentsPercent.toStringAsFixed(1)}%', style: TextStyle(color: colors.error, fontWeight: FontWeight.bold, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: _installmentsPercent / 100,
                        backgroundColor: colors.secondary.withValues(alpha: 0.3),
                        valueColor: AlwaysStoppedAnimation<Color>(colors.error),
                        minHeight: 6,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  // 🧱 مكون صغير لعرض المعلومات
  Widget _infoBox(
    MizanColors colors, {
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    bool isHighlight = false,
    Color? valueColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isHighlight ? colors.primary.withValues(alpha: 0.1) : colors.surface.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isHighlight ? colors.primary : colors.secondary.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: isHighlight ? colors.primary : colors.accent),
              const SizedBox(width: 6),
              Text(title, style: TextStyle(color: colors.onSurface.withValues(alpha: 0.8), fontSize: 12)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? (isHighlight ? colors.primary : colors.onSurface),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(subtitle, style: TextStyle(color: colors.onSurface.withValues(alpha: 0.6), fontSize: 11)),
        ],
      ),
    );
  }

  // ✏️ نافذة تعديل النسب
  void _showAdjustDialog(BuildContext context) {
    final colors = MizanColors.of(context);
    final fCtrl = TextEditingController(text: _fixed.toString());
    final vCtrl = TextEditingController(text: _variable.toString());
    final sCtrl = TextEditingController(text: _savings.toString());

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: colors.surface,
        title: Text('تعديل النسب', style: TextStyle(color: colors.onSurface)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildInputField(fCtrl, 'المصروفات الثابتة (%)', colors),
              const SizedBox(height: 12),
              _buildInputField(vCtrl, 'المصروفات المتغيرة (%)', colors),
              const SizedBox(height: 12),
              _buildInputField(sCtrl, 'الادخار (%)', colors),
              const SizedBox(height: 16),
              Text(
                'مجموع النسب يجب أن يساوي 100%',
                style: TextStyle(color: colors.accent, fontSize: 12, fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('إلغاء', style: TextStyle(color: colors.onSurface)),
          ),
          ElevatedButton(
            onPressed: () {
              final f = double.tryParse(fCtrl.text) ?? 0;
              final v = double.tryParse(vCtrl.text) ?? 0;
              final s = double.tryParse(sCtrl.text) ?? 0;
              
              if ((f + v + s - 100).abs() < 0.1) {
                _updateChart(f, v, s);
                Navigator.pop(ctx);
              } else {
                ScaffoldMessenger.of(ctx).showSnackBar(
                  SnackBar(
                    content: Text('المجموع يجب أن يساوي 100% (الحالي: ${(f + v + s).toStringAsFixed(1)}%)'),
                    backgroundColor: colors.error,
                  ),
                );
              }
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(TextEditingController ctrl, String label, MizanColors colors) {
    return TextField(
      controller: ctrl,
      keyboardType: TextInputType.number,
      style: TextStyle(color: colors.onSurface),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: colors.onSurface.withValues(alpha: 0.7)),
        filled: true,
        fillColor: colors.surface.withValues(alpha: 0.5),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),
    );
  }
}