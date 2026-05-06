import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';

import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserCredential> login(String email, String password);

  Future<UserCredential> register(String email, String password);

  Future<UserCredential> signInWithGoogle();

  Future<void> logout();

  User? getCurrentUser();

  Future<void> saveUserProfile(UserModel user);

  Future<UserModel?> getUserProfile(String uid);

  Future<void> sendPasswordResetEmail(String email);
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  AuthRemoteDataSourceImpl(
    this._firebaseAuth,
    this._firestore,
  );

  @override
  Future<UserCredential> login(String email, String password) {
    return _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<UserCredential> register(String email, String password) {
    return _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<void> logout() async {
    // Sign out from Firebase
    await _firebaseAuth.signOut();
    // Also attempt to sign out from Google (best-effort)
    try {
      final googleSignIn = GoogleSignIn();
      await googleSignIn.signOut();
    } catch (_) {}
  }

  @override
  User? getCurrentUser() => _firebaseAuth.currentUser;

  @override
  Future<void> saveUserProfile(UserModel user) async {
    await _firestore.collection('users').doc(user.id).set(user.toJson());
  }

  @override
  Future<UserModel?> getUserProfile(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (doc.exists && doc.data() != null) {
      return UserModel.fromJson(doc.data()!);
    }
    return null;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await _firebaseAuth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<UserCredential> signInWithGoogle() async {
    // 1. Trigger the Google Authentication flow
    final googleSignIn = GoogleSignIn(scopes: ['email', 'profile']);
    // Ensure the account chooser is shown by signing out any previously
    // cached Google account on this client instance. This forces the
    // account picker to appear so the user can choose a different email.
    try {
      await googleSignIn.signOut();
    } catch (_) {}

    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

    if (googleUser == null) {
      throw FirebaseAuthException(
        code: 'ERROR_ABORTED_BY_USER',
        message: AppStrings.signInAborted,
      );
    }

    // 2. Obtain auth details from the request
    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    // 3. Create a new credential for Firebase
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    // 4. Sign in to Firebase with the credential
    final userCredential = await _firebaseAuth.signInWithCredential(credential);

    // 5. Ensure user document exists in Firestore
    final userModel = UserModel.fromFirebaseUser(userCredential.user!);
    await _firestore.collection('users').doc(userModel.id).set(userModel.toJson());

    return userCredential;
  }
}
