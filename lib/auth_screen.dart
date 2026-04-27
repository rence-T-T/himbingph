import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthScreen extends StatefulWidget {
  @override
  State<AuthScreen> createState() => AuthScreenState();
}

class AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;
  bool isLoading = false;
  String errorMessage = '';

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

Future<void> handleEmailAuth() async {
    if (!mounted) return;                         
    setState(() {
      isLoading = true;
      errorMessage = '';
    });
    try {
      if (isLogin) {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
      } else {
        UserCredential cred = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
        await cred.user?.updateDisplayName(nameController.text.trim());
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) setState(() => errorMessage = e.message ?? 'An error occurred');
    } finally {
      if (mounted) setState(() => isLoading = false);  
    }
  }

  Future<void> handleGoogleSignIn() async {
    if (!mounted) return;                          
    setState(() => isLoading = true);
    try {
      final googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return;
      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      await FirebaseAuth.instance.signInWithCredential(credential);
    } catch (e) {
      if (mounted) setState(() => errorMessage = 'Google Sign-In failed');
    } finally {
      if (mounted) setState(() => isLoading = false);  
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A1A2E),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 60),
              Icon(Icons.nightlight_round, size: 64, color: Color(0xFF9B59B6)),
              SizedBox(height: 12),
              Text(
                'HIMBING PH',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 4),
              ),
              Text('Your Wind-Down Companion', style: TextStyle(color: Colors.white54)),
              SizedBox(height: 40),
              if (!isLogin) ...[
                buildField(nameController, 'Name', false),
                SizedBox(height: 12),
              ],
              buildField(emailController, 'Email', false),
              SizedBox(height: 12),
              buildField(passwordController, 'Password', true),
              if (errorMessage.isNotEmpty) ...[
                SizedBox(height: 8),
                Text(errorMessage, style: TextStyle(color: Colors.redAccent, fontSize: 12)),
              ],
              SizedBox(height: 20),
              isLoading
                  ? CircularProgressIndicator()
                  : Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: handleEmailAuth,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF9B59B6),
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: Text(isLogin ? 'Login' : 'Register', style: TextStyle(fontSize: 16)),
                          ),
                        ),
                        SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: handleGoogleSignIn,
                            icon: Icon(Icons.g_mobiledata, color: Colors.white),
                            label: Text('Continue with Google', style: TextStyle(color: Colors.white)),
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: Color(0xFF9B59B6)),
                              padding: EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                        ),
                        SizedBox(height: 16),
                        TextButton(
                          onPressed: () => setState(() => isLogin = !isLogin),
                          child: Text(
                            isLogin ? "Don't have an account? Register" : "Already have an account? Login",
                            style: TextStyle(color: Color(0xFF9B59B6)),
                          ),
                        ),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildField(TextEditingController controller, String label, bool obscure) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Color(0xFF2D2B55),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
    );
  }
}