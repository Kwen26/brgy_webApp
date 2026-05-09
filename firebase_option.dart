import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Convert a plain username + role into an email for Firebase Auth.
  /// e.g. "admin" + "Admin" → "admin.admin@brgycabad.local"
  static String toEmail(String username, String role) {
    final cleanUsername = username.toLowerCase().replaceAll(' ', '_');
    final cleanRole = role.toLowerCase(); 
    
    return '$cleanUsername.$cleanRole@brgycabad.local';
  }

  /// Sign in with username (converted to email) and password.
  static Future<UserCredential> signIn(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  /// Sign out the current user.
  static Future<void> signOut() async {
    await _auth.signOut();
  }

  /// Get the currently signed-in user (null if not signed in).
  static User? get currentUser => _auth.currentUser;

  /// Stream that emits auth state changes.
  static Stream<User?> get authStateChanges => _auth.authStateChanges();

  // ── Admin helpers (run once to create users) ───────────────────────────────

  /// Create a new user account in Firebase Auth.
  /// Call this from a trusted admin screen or Firebase console.
  static Future<UserCredential> createUser(
    String username,
    String role,
    String password,
  ) async {
    final email = toEmail(username, role);
    return await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  /// Reset password via email (if using real email addresses).
  static Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }
}