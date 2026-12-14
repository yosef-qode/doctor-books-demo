import 'package:flutter/material.dart';

import '../state/demo_state.dart';
import '../theme/app_theme.dart';
import '../widgets/states.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _email = TextEditingController(text: 'student@example.com');
  final TextEditingController _password = TextEditingController();
  bool _obscure = true;
  bool _busy = false;
  bool _failed = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _failed = false);
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _busy = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _busy = false);
    // Demo only: any password of 4+ characters gets in.
    Navigator.of(context).pushReplacementNamed('/home');
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDark = DemoState.instance.isDark;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Center(
                      child: Container(
                        width: 76,
                        height: 76,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: <Color>[AppTheme.seed, AppTheme.accent],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Icon(Icons.play_circle_fill_rounded,
                            color: Colors.white, size: 40),
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      'منصة المحاضرات',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.displaySmall,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'سجّل دخولك وكمّل مذاكرتك من أي جهاز',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 32),
                    Text('البريد الإلكتروني', style: theme.textTheme.labelLarge),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      textDirection: TextDirection.ltr,
                      decoration: const InputDecoration(
                        hintText: 'name@example.com',
                        prefixIcon: Icon(Icons.alternate_email, size: 20),
                      ),
                      validator: (String? value) {
                        final String v = (value ?? '').trim();
                        if (v.isEmpty) return 'اكتب البريد الإلكتروني';
                        if (!v.contains('@')) return 'البريد مش مظبوط';
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    Text('كلمة السر', style: theme.textTheme.labelLarge),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _password,
                      obscureText: _obscure,
                      textDirection: TextDirection.ltr,
                      decoration: InputDecoration(
                        hintText: '••••••••',
                        prefixIcon: const Icon(Icons.lock_outline, size: 20),
                        suffixIcon: IconButton(
                          onPressed: () => setState(() => _obscure = !_obscure),
                          icon: Icon(
                            _obscure
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            size: 20,
                          ),
                        ),
                      ),
                      validator: (String? value) {
                        if ((value ?? '').length < 4) {
                          return 'كلمة السر لازم 4 حروف على الأقل';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: TextButton(
                        onPressed: () => showDialog<void>(
                          context: context,
                          builder: (BuildContext context) => AlertDialog(
                            title: const Text('نسيت كلمة السر'),
                            content: const Text(
                                'ده نموذج تجريبي، استعادة كلمة السر هتشتغل مع الباك إند في مرحلة بعد كده.'),
                            actions: <Widget>[
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: const Text('تمام'),
                              ),
                            ],
                          ),
                        ),
                        child: const Text('نسيت كلمة السر؟'),
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (_failed)
                      const Padding(
                        padding: EdgeInsets.only(bottom: 12),
                        child: Text(
                          'البريد أو كلمة السر مش مظبوطين.',
                          style: TextStyle(color: Color(0xFFFF6B8A), fontSize: 13),
                        ),
                      ),
                    FilledButton(
                      onPressed: _busy ? null : _submit,
                      child: _busy
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.4,
                                color: Colors.white,
                              ),
                            )
                          : const Text('تسجيل الدخول'),
                    ),
                    const SizedBox(height: 14),
                    OutlinedButton.icon(
                      onPressed: () => Navigator.of(context)
                          .pushReplacementNamed('/home'),
                      icon: const Icon(Icons.explore_outlined, size: 18),
                      label: const Text('دخول سريع للتجربة'),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text('معندكش حساب؟', style: theme.textTheme.bodyMedium),
                        TextButton(
                          onPressed: () => ScaffoldMessenger.of(context)
                              .showSnackBar(const SnackBar(
                                  content: Text('التسجيل هيتبني مع الباك إند.'))),
                          child: const Text('اعمل حساب'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Center(
                      child: Pill(
                        label: isDark ? 'الوضع الداكن شغال' : 'الوضع الفاتح شغال',
                        icon: isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
