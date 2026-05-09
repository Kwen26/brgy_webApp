import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'admin.dart';
import 'staff.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();

  bool _loading = false;
  bool _hidePassword = true;
  bool _isLogin = true;

  // ROLE
  String _selectedRole = "Staff";

  static const Color primaryBlue = Color(0xFF2F6BBA);

  // ================= AUTH =================

  Future<void> handleAuth() async {

    // VALIDATION
    if (_emailCtrl.text.isEmpty || _passwordCtrl.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter email and password"),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    try {

      setState(() {
        _loading = true;
      });

      // ================= REGISTER =================

      if (!_isLogin) {

        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _emailCtrl.text.trim(),
          password: _passwordCtrl.text.trim(),
        );

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Account Created Successfully"),
            backgroundColor: Colors.green,
          ),
        );
      }

      // ================= LOGIN =================

      else {

        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: _emailCtrl.text.trim(),
          password: _passwordCtrl.text.trim(),
        );
      }

      if (!mounted) return;

      // ================= ADMIN =================

      if (_selectedRole == "Admin") {

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const AdminDashboard(),
          ),
        );
      }

      // ================= STAFF =================

      else {

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const StaffDashboard(),
          ),
        );
      }

    }

    // ================= FIREBASE ERRORS =================

    on FirebaseAuthException catch (e) {

      String errorMessage = "Authentication Failed";

      if (e.code == 'user-not-found') {
        errorMessage = "User not found";
      }

      else if (e.code == 'wrong-password') {
        errorMessage = "Wrong password";
      }

      else if (e.code == 'email-already-in-use') {
        errorMessage = "Email already exists";
      }

      else if (e.code == 'weak-password') {
        errorMessage = "Password must be at least 6 characters";
      }

      else if (e.code == 'invalid-email') {
        errorMessage = "Invalid email";
      }

      else if (e.code == 'invalid-credential') {
        errorMessage = "Invalid email or password";
      }

      else {
        errorMessage = e.message ?? "Authentication Error";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: Colors.red,
        ),
      );

      print("ERROR CODE: ${e.code}");
      print("ERROR MESSAGE: ${e.message}");
    }

    // ================= OTHER ERRORS =================

    catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.red,
        ),
      );

      print(e.toString());
    }

    finally {

      if (mounted) {

        setState(() {
          _loading = false;
        });
      }
    }
  }

  // ================= UI =================

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFF5F7FB),

      body: Center(

        child: SingleChildScrollView(

          child: Container(

            width: 400,
            padding: const EdgeInsets.all(25),

            decoration: BoxDecoration(

              color: Colors.white,

              borderRadius: BorderRadius.circular(20),

              boxShadow: [

                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),

            child: Column(

              mainAxisSize: MainAxisSize.min,

              children: [

                // ================= TITLE =================

                const Icon(
                  Icons.account_balance,
                  size: 70,
                  color: primaryBlue,
                ),

                const SizedBox(height: 15),

                const Text(
                  'Barangay Web Record System',

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(

                  _isLogin
                      ? "LOGIN ACCOUNT"
                      : "CREATE ACCOUNT",

                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 25),

                // ================= ROLE =================

                DropdownButtonFormField<String>(

                  value: _selectedRole,

                  items: const [

                    DropdownMenuItem(
                      value: "Admin",
                      child: Text("Admin"),
                    ),

                    DropdownMenuItem(
                      value: "Staff",
                      child: Text("Staff"),
                    ),
                  ],

                  onChanged: (value) {

                    setState(() {
                      _selectedRole = value!;
                    });
                  },

                  decoration: InputDecoration(

                    labelText: "Select Role",

                    prefixIcon: const Icon(Icons.person),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // ================= EMAIL =================

                TextField(

                  controller: _emailCtrl,

                  decoration: InputDecoration(

                    labelText: 'Email',

                    prefixIcon: const Icon(Icons.email),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // ================= PASSWORD =================

                TextField(

                  controller: _passwordCtrl,
                  obscureText: _hidePassword,

                  decoration: InputDecoration(

                    labelText: 'Password',

                    prefixIcon: const Icon(Icons.lock),

                    suffixIcon: IconButton(

                      icon: Icon(
                        _hidePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),

                      onPressed: () {

                        setState(() {
                          _hidePassword = !_hidePassword;
                        });
                      },
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // ================= BUTTON =================

                SizedBox(

                  width: double.infinity,
                  height: 50,

                  child: ElevatedButton(

                    onPressed: _loading
                        ? null
                        : handleAuth,

                    style: ElevatedButton.styleFrom(

                      backgroundColor: primaryBlue,
                      foregroundColor: Colors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    child: _loading

                        ? const CircularProgressIndicator(
                            color: Colors.white,
                          )

                        : Text(

                            _isLogin
                                ? 'LOGIN'
                                : 'REGISTER',

                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),

                const SizedBox(height: 15),

                // ================= SWITCH =================

                TextButton(

                  onPressed: () {

                    setState(() {
                      _isLogin = !_isLogin;
                    });
                  },

                  child: Text(

                    _isLogin
                        ? "No account? Register here"
                        : "Already have account? Login",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}