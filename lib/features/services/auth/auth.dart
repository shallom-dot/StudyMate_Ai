import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
 final FirebaseAuth _auth = FirebaseAuth.instance;
 Stream<User?> get authStateChanges => _auth.authStateChanges();
 final FirebaseFirestore _firestore =
    FirebaseFirestore.instance;
  // Add your authentication methods here


  
bool _googleSignInInitialized = false;

Future<void> saveUserProfile({
  required User user,
  required String fullName,
}) async {
  final userRef = _firestore
      .collection('users')
      .doc(user.uid);

  // Avoid overwriting an existing profile on a retry.
  final existingProfile = await userRef.get();

  if (existingProfile.exists) {
    return;
  }

  await userRef.set({
    'uid': user.uid,
    'fullName': fullName.trim(),
    'email': user.email,
    'createdAt': FieldValue.serverTimestamp(),
  });
}

Future<User?> signInWithGoogle() async {
  try {
    if (!_googleSignInInitialized) {
      await GoogleSignIn.instance.initialize(
        serverClientId:
            '641319568025-5n0h1orbvbq9vlviehcmpfs0a07vp6uq.apps.googleusercontent.com',
      );

      _googleSignInInitialized = true;
    }

    final GoogleSignInAccount googleUser =
        await GoogleSignIn.instance.authenticate();

    final GoogleSignInAuthentication googleAuth =
        googleUser.authentication;

    final String? idToken = googleAuth.idToken;

    if (idToken == null) {
      throw FirebaseAuthException(
        code: 'missing-google-id-token',
        message: 'Google sign-in did not return an ID token.',
      );
    }

    final credential = GoogleAuthProvider.credential(
      idToken: idToken,
    );

    final userCredential =
        await _auth.signInWithCredential(credential);

    return userCredential.user;
  } on FirebaseAuthException {
    rethrow;
  } catch (error) {
    rethrow;
  }
}


Future<User?> signInWithEmailAndPassword(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
      password: password,
    );
    return userCredential.user;
  } on FirebaseAuthException {
    rethrow;
  }
  }

 
Future<User?> signUpWithEmailAndPassword(
  String email,
  String password, {
  required String fullName,
}) async {
  try {
    final userCredential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = userCredential.user;

    await user?.updateDisplayName(fullName.trim());
       await user?.reload();

    return user;
  } on FirebaseAuthException {
    rethrow;
  }
}


  Future<void> signOut() async {
    await _auth.signOut();
  }


Future signInAnonymously() async {
    try {
      UserCredential userCredential = await _auth.signInAnonymously();
      return userCredential.user;
    } catch (e) {
      print('Error signing in anonymously: $e');
      return null;
    }
  }


Future<void> sendPasswordResetEmail(String email) async {
  try {
    await _auth.sendPasswordResetEmail(email: email.trim());
  } on FirebaseAuthException {
    rethrow;
  }
}


}