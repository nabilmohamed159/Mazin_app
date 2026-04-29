import 'package:flutter/material.dart';
import 'package:mizan/core/models/currency_model.dart';
import 'package:mizan/providers/auth_provider.dart';
import 'package:mizan/utils/constants.dart';
import 'package:mizan/utils/size_helper.dart';
import 'package:mizan/utils/theme/mizan_colors.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../models/user_model.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _salaryCtrl = TextEditingController();
  final _balanceCtrl = TextEditingController();
  
  String _selectedCountry = 'مصر';
  bool _isLoading = false;
  
  // ✅ جديد: متغيرات التحكم في إظهار/إخفاء الراتب والرصيد
  bool _showSalary = false;
  bool _showBalance = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _salaryCtrl.dispose();
    _balanceCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() => _isLoading = true);
    
    try {
      final user = UserModel(
        id: const Uuid().v4(),
        name: _nameCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        salary: double.tryParse(_salaryCtrl.text) ?? 0,
        balance: double.tryParse(_balanceCtrl.text) ?? 0,
        country: _selectedCountry,
      );
      
      final userProvider = context.read<UserProvider>();
      final success = await userProvider.register(user);
      
      if (success && mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('حدث خطأ أثناء التسجيل')),
        );
      }
    } catch (e) {
      debugPrint('❌ Registration error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('حدث خطأ غير متوقع')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // ✅ دالة مساعدة لبناء حقل مالي مع زر العين (بدون نافذة)
Widget _buildFinancialField({
  required String label,
  required TextEditingController controller,
  required bool isVisible,
  required VoidCallback onToggle,
  required IconData icon,
}) {
  return CustomTextField(
    label: label,
    controller: controller,
    keyboardType: TextInputType.numberWithOptions(decimal: true),
    prefixIcon: icon,
    validator: Validators.number,
    
    // ✅ زر العين: يتغير شكله حسب الحالة
    suffixIcon: Icon(
      isVisible ? Icons.visibility : Icons.visibility_off,
      size: 20,
    ),
    onSuffixTap: onToggle,
    
    // ✅ إخفاء النص بـ ••••• لو مخفي (بدون نافذة!)
    obscureText: !isVisible,
  );
}

// ❌ احذف دالة _showNumberDialog تماماً (مش محتاجينها)

  
  @override
  Widget build(BuildContext context) {
    final colors = MizanColors.of(context);
    
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: SizeHelper.responsivePadding(context)),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
                
                // الشعار / العنوان
                Image.asset("assets/images/login.gif", height: 120),
                const SizedBox(height: 16),
                Text(
                  'ميزان',
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    fontFamily: AppFonts.lemonada,
                    color: colors.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'أنشئ حسابك الجديد',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: colors.onSurface.withValues(alpha: 0.8),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                
                // الحقول العادية
                CustomTextField(
                  label: 'الاسم الكامل',
                  controller: _nameCtrl,
                  prefixIcon: Icons.person_outline,
                  validator: (v) => Validators.minLength(v, 3),
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'البريد الإلكتروني',
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.email_outlined,
                  validator: Validators.email,
                ),
                const SizedBox(height: 16),
                
                // ✅ حقل الراتب مع زر العين
                _buildFinancialField(
                  label: 'الراتب الشهري',
                  controller: _salaryCtrl,
                  isVisible: _showSalary,
                  onToggle: () => setState(() => _showSalary = !_showSalary),
                  icon: Icons.attach_money,
                ),
                const SizedBox(height: 16),
                
                // ✅ حقل الرصيد مع زر العين
                _buildFinancialField(
                  label: 'الرصيد الحالي',
                  controller: _balanceCtrl,
                  isVisible: _showBalance,
                  onToggle: () => setState(() => _showBalance = !_showBalance),
                  icon: Icons.account_balance_wallet_outlined,
                ),
                const SizedBox(height: 16),
                
                // اختيار الدولة
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: colors.secondary),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedCountry,
                      isExpanded: true,
                      dropdownColor: colors.surface,
                      icon: Icon(Icons.arrow_drop_down, color: colors.accent),
                      style: TextStyle(color: colors.onSurface),
                      items: CurrencyData.allCurrencies.map((currency) {
                        return DropdownMenuItem(
                          value: currency.arabicName,
                          child: Text('${currency.arabicName} - ${currency.code}'),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selectedCountry = value);
                        }
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                
                // زر التسجيل
                CustomButton(
                  text: 'تسجيل',
                  onPressed: _handleRegister,
                  isLoading: _isLoading,
                  icon: Icons.check_circle_outline,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}