import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ... (signUp, signIn, signOut methods remain the same) ...

  // --- 1. SIGN UP ---
  Future<User?> signUp({required String email, required String password, required String name}) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password
      );

      User? user = result.user;

      if (user != null) {
        await _firestore.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'name': name,
          'email': email,
          'createdAt': FieldValue.serverTimestamp(),
          'isProfileComplete': false,
          'photoUrl': '', // Initialize as empty
        });
      }
      return user;
    } on FirebaseAuthException catch (e) {
      throw e.message ?? "An unknown error occurred";
    }
  }

  // --- 2. SIGN IN ---
  Future<User?> signIn({required String email, required String password}) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
          email: email,
          password: password
      );
      return result.user;
    } on FirebaseAuthException catch (e) {
      throw e.message ?? "An unknown error occurred";
    }
  }

  // --- 3. SIGN OUT ---
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // --- 5. UPDATE USER PROFILE (Address, Phone & Photo) ---
  Future<void> updateAdditionalProfile({
    required String address,
    required String phoneNumber,
    required String photoUrl, // NEW PARAMETER
  }) async {
    User? user = _auth.currentUser;
    if (user != null) {
      await _firestore.collection('users').doc(user.uid).update({
        'address': address,
        'phoneNumber': phoneNumber,
        'photoUrl': photoUrl, // SAVE IT
        'isProfileComplete': true,
      });
    } else {
      throw "No user logged in";
    }
  }
}