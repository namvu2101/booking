import 'package:flutter/material.dart';
import 'package:new_app/shared/widgets/widgets.dart';
import 'package:provider/provider.dart';
import 'auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Future<void> _handleLogin(BuildContext context, Future<void> Function() loginMethod) async {
    try {
      AppDialog.show(
        context: context,
        title: 'Đang tải...',
        customContent: const Center(
          heightFactor: 1,
          child: CircularProgressIndicator(),
        ),
      );
      
      await loginMethod();
      
      if (context.mounted) {
        Navigator.pop(context); // close loading dialog
        Navigator.pop(context, true); // return back with success flag array
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context); // close loading dialog
        AppToast.show(context, e.toString(), type: ToastType.error);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Đăng nhập System")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              const Icon(Icons.sports_soccer, size: 80, color: Colors.green),
              const SizedBox(height: 24),
              const Text(
                'Chào mừng bạn!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              
              AppInput(
                label: "Email",
                placeholder: "Nhập email của bạn",
                onChanged: (val) => emailCtrl.text = val,
                validator: (val) => val == null || val.isEmpty ? 'Vui lòng nhập Email' : null,
              ),
              AppInput(
                label: "Mật khẩu",
                placeholder: "Nhập mật khẩu",
                keyboardType: TextInputType.visiblePassword,
                onChanged: (val) => passCtrl.text = val,
                validator: (val) => val == null || val.isEmpty ? 'Vui lòng nhập mật khẩu' : null,
              ),
              const SizedBox(height: 20),
              
              AppButton(
                text: "Đăng nhập",
                width: double.infinity,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _handleLogin(context, () => auth.login(emailCtrl.text, passCtrl.text));
                  }
                },
              ),
              const SizedBox(height: 24),
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('Hoặc', style: TextStyle(color: Colors.grey)),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 24),
              
              AppButton(
                text: "Đăng nhập với Google",
                icon: const Icon(Icons.g_mobiledata, color: Colors.red, size: 32),
                type: AppButtonType.outlined,
                textColor: Colors.black87,
                width: double.infinity,
                onPressed: () => _handleLogin(context, () => auth.loginWithGoogle()),
              ),
              const SizedBox(height: 16),
              
              AppButton(
                text: "Đăng nhập với Apple",
                icon: const Icon(Icons.apple, color: Colors.black, size: 24),
                type: AppButtonType.outlined,
                textColor: Colors.black87,
                width: double.infinity,
                onPressed: () => _handleLogin(context, () => auth.loginWithApple()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
