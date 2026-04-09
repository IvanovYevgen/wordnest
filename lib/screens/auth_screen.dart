import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../l10n/app_localizations.dart';
import '../services/auth_service.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final AuthService _authService = AuthService();
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isLogin = true;
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  String? _errorMessage;

  AppLocalizations get t {
    // Use device locale to pick language for auth screen
    final locale = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
    const supported = {'ru', 'uk', 'bg', 'zh', 'es', 'fr', 'de', 'it', 'pt', 'pl', 'cs', 'ro', 'nl', 'sv', 'tr'};
    return AppLocalizations.of(supported.contains(locale) ? locale : 'en');
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() { _isLoading = true; _errorMessage = null; });
    try {
      if (_isLogin) {
        await _authService.signInWithEmail(_emailController.text.trim(), _passwordController.text);
      } else {
        await _authService.registerWithEmail(_emailController.text.trim(), _passwordController.text);
      }
    } on FirebaseAuthException catch (e) {
      setState(() { _errorMessage = _getErrorMessage(e.code); });
    } catch (e) {
      setState(() { _errorMessage = e.toString(); });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _signInWithGoogle() async {
    setState(() { _isLoading = true; _errorMessage = null; });
    try {
      final result = await _authService.signInWithGoogle();
      if (result == null && mounted) {
        setState(() { _errorMessage = t.googleSignInCancelled; });
      }
    } on FirebaseAuthException catch (e) {
      setState(() { _errorMessage = _getErrorMessage(e.code); });
    } catch (e) {
      setState(() { _errorMessage = 'Google Sign-In error: ${e.toString()}'; });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _resetPassword() async {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      setState(() => _errorMessage = t.enterEmailFirst);
      return;
    }
    try {
      await _authService.resetPassword(email);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(t.passwordResetSent), backgroundColor: Colors.green),
        );
      }
    } on FirebaseAuthException catch (e) {
      setState(() => _errorMessage = _getErrorMessage(e.code));
    } catch (e) {
      setState(() => _errorMessage = e.toString());
    }
  }

  String _getErrorMessage(String code) {
    switch (code) {
      case 'user-not-found': return t.noAccountFound;
      case 'wrong-password': return t.incorrectPassword;
      case 'email-already-in-use': return t.emailAlreadyInUse;
      case 'weak-password': return t.weakPassword;
      case 'invalid-email': return t.invalidEmail;
      case 'too-many-requests': return t.tooManyAttempts;
      case 'invalid-credential': return t.invalidCredential;
      default: return t.errorOccurred(code);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = t;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(Icons.nest_cam_wired_stand, size: 72, color: theme.colorScheme.primary),
                const SizedBox(height: 12),
                Text('WordNest', textAlign: TextAlign.center, style: theme.textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
                const SizedBox(height: 4),
                Text(loc.learnSubtitle, textAlign: TextAlign.center, style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[600])),
                const SizedBox(height: 36),

                // Tab switch
                Container(
                  decoration: BoxDecoration(color: theme.colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    children: [
                      _buildTab(loc.signIn, _isLogin, () => setState(() { _isLogin = true; _errorMessage = null; }), theme),
                      _buildTab(loc.register, !_isLogin, () => setState(() { _isLogin = false; _errorMessage = null; }), theme),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                if (_errorMessage != null)
                  Container(
                    padding: const EdgeInsets.all(12), margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(color: Colors.red[50], borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.red[200]!)),
                    child: Row(children: [
                      Icon(Icons.error_outline, color: Colors.red[700], size: 20),
                      const SizedBox(width: 8),
                      Expanded(child: Text(_errorMessage!, style: TextStyle(color: Colors.red[700], fontSize: 13))),
                    ]),
                  ),

                Form(
                  key: _formKey,
                  child: Column(children: [
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(labelText: loc.email, prefixIcon: const Icon(Icons.email_outlined), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return loc.pleaseEnterEmail;
                        if (!v.contains('@') || !v.contains('.')) return loc.pleaseEnterValidEmail;
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      textInputAction: _isLogin ? TextInputAction.done : TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: loc.password, prefixIcon: const Icon(Icons.lock_outlined),
                        suffixIcon: IconButton(icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility), onPressed: () => setState(() => _obscurePassword = !_obscurePassword)),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) return loc.pleaseEnterPassword;
                        if (v.length < 6) return loc.passwordTooShort;
                        return null;
                      },
                    ),
                    if (!_isLogin) ...[
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _confirmPasswordController,
                        obscureText: _obscureConfirm,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          labelText: loc.confirmPassword, prefixIcon: const Icon(Icons.lock_outlined),
                          suffixIcon: IconButton(icon: Icon(_obscureConfirm ? Icons.visibility_off : Icons.visibility), onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm)),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        validator: (v) => v != _passwordController.text ? loc.passwordsDoNotMatch : null,
                      ),
                    ],
                  ]),
                ),

                if (_isLogin)
                  Align(alignment: Alignment.centerRight, child: TextButton(onPressed: _isLoading ? null : _resetPassword, child: Text(loc.forgotPassword))),

                const SizedBox(height: 16),
                SizedBox(
                  height: 52,
                  child: FilledButton(
                    onPressed: _isLoading ? null : _submitForm,
                    style: FilledButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    child: _isLoading
                        ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : Text(_isLogin ? loc.signIn : loc.createAccount, style: const TextStyle(fontSize: 16)),
                  ),
                ),
                const SizedBox(height: 20),

                Row(children: [
                  Expanded(child: Divider(color: Colors.grey[300])),
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Text(loc.or, style: TextStyle(color: Colors.grey[500]))),
                  Expanded(child: Divider(color: Colors.grey[300])),
                ]),
                const SizedBox(height: 20),

                SizedBox(
                  height: 52,
                  child: OutlinedButton.icon(
                    onPressed: _isLoading ? null : _signInWithGoogle,
                    style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    icon: const Icon(Icons.g_mobiledata, size: 28),
                    label: Text(loc.continueWithGoogle, style: const TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String label, bool active, VoidCallback onTap, ThemeData theme) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(color: active ? theme.colorScheme.primary : Colors.transparent, borderRadius: BorderRadius.circular(12)),
          child: Text(label, textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w600, color: active ? theme.colorScheme.onPrimary : theme.colorScheme.onSurfaceVariant)),
        ),
      ),
    );
  }
}
