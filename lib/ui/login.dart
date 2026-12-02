import 'package:flutter/material.dart';
import 'app_session.dart';
import 'app_theme.dart';
import 'register.dart';
import 'profile_setup.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _hidePassword = true;
  bool _isGoogleLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (_formKey.currentState == null || !_formKey.currentState!.validate()) {
      return;
    }
    final inputEmail = _emailController.text.trim();
    String derivedName = inputEmail.split('@').first;
    if (derivedName.isNotEmpty) {
      derivedName = derivedName[0].toUpperCase() + derivedName.substring(1);
    } else {
      derivedName = 'Pengguna';
    }
    AppSession.instance.setProfile(name: derivedName, email: inputEmail);
    final s = AppSession.instance;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => HomeScreen(
          userName: s.userName,
          userEmail: s.userEmail,
          age: s.age,
          gender: s.gender,
        ),
      ),
    );
  }

  void _loginWithGoogle() async {
    if (_isGoogleLoading) return;
    setState(() => _isGoogleLoading = true);

    final account = await _showGoogleAccountPicker();

    if (!mounted) return;
    setState(() => _isGoogleLoading = false);
    if (account == null) return;

    final name = account['name'] ?? 'Pengguna';
    final email = account['email'] ?? 'email@gmail.com';
    AppSession.instance.setProfile(name: name, email: email);

    final s = AppSession.instance;
    if (s.age == '-' && s.gender == '-') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ProfileSetupScreen(
            userName: name,
            email: email,
          ),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomeScreen(
            userName: s.userName,
            userEmail: s.userEmail,
            age: s.age,
            gender: s.gender,
          ),
        ),
      );
    }
  }

  dynamic _showGoogleAccountPicker() {
    final accounts = [
      {'name': 'Siti Triyana', 'email': 'siti.triyana@gmail.com'},
      {'name': 'Pengguna SkinBalance', 'email': 'skinbalance.user@gmail.com'},
    ];

    return showDialog(
      context: context,
      builder: (dialogContext) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: Colors.white,
        child: Padding(
          padding: EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GoogleLogo(size: 28),
              SizedBox(height: 12),
              Text(
                'Pilih akun Google',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 4),
              Text(
                'untuk melanjutkan ke SkinBalance',
                style: TextStyle(fontSize: 12.5, color: AppColors.inkSoft),
              ),
              SizedBox(height: 16),
              for (final acc in accounts) ...[
                ListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: 8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  leading: CircleAvatar(
                    backgroundColor: AppColors.blush,
                    child: Text(
                      acc['name']![0],
                      style: TextStyle(
                        color: AppColors.coral,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  title: Text(acc['name']!,
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                  subtitle: Text(acc['email']!,
                      style:
                          TextStyle(fontSize: 12, color: AppColors.inkSoft)),
                  onTap: () => Navigator.pop(dialogContext, acc),
                ),
                Divider(height: 1, color: AppColors.line),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: 300,
            decoration: BoxDecoration(
              gradient: kBrandGradient,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
            ),
          ),
          Positioned(
            top: -40,
            right: -30,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(Icons.spa_rounded,
                          color: AppColors.coral, size: 34),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Masuk ke SkinBalance',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Kenali kulitmu, rawat dengan tepat.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                    SizedBox(height: 40),
                    SoftCard(
                      padding: EdgeInsets.all(22),
                      radius: 28,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FieldLabel('Email'),
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              hintText: 'nama@email.com',
                              prefixIcon: Icon(Icons.mail_outline_rounded),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Email harus diisi';
                              }
                              if (!value.contains('@') || !value.contains('.')) {
                                return 'Format email tidak valid';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 18),
                          FieldLabel('Kata sandi'),
                          TextFormField(
                            controller: _passwordController,
                            obscureText: _hidePassword,
                            decoration: InputDecoration(
                              hintText: 'Kata sandi',
                              prefixIcon: Icon(Icons.lock_outline_rounded),
                              suffixIcon: IconButton(
                                icon: Icon(_hidePassword
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined),
                                onPressed: () =>
                                    setState(() => _hidePassword = !_hidePassword),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Kata sandi harus diisi';
                              }
                              if (value.length < 8) {
                                return 'Kata sandi minimal 8 karakter';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 26),
                          PrimaryButton(label: 'Masuk', onPressed: _login),
                          SizedBox(height: 18),
                          Row(
                            children: [
                              Expanded(child: Divider(color: AppColors.line)),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12),
                                child: Text(
                                  'atau',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.inkSoft,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Expanded(child: Divider(color: AppColors.line)),
                            ],
                          ),
                          SizedBox(height: 18),
                          GoogleSignInButton(
                            loading: _isGoogleLoading,
                            onPressed: _loginWithGoogle,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24),
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Belum punya akun? ',
                              style: TextStyle(
                                  fontSize: 13, color: AppColors.inkSoft)),
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => RegisterScreen()),
                            ),
                            child: Text(
                              'Daftar',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: AppColors.coral,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}