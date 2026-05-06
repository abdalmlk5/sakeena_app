import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

@module
abstract class FirebaseModule {
  @lazySingleton
  FirebaseAuth get firebaseAuth => FirebaseAuth.instance;

  @lazySingleton
  FirebaseFirestore get firestore => FirebaseFirestore.instance;

  @lazySingleton
  GoogleSignIn get googleSignIn {
    final signIn = GoogleSignIn.instance;
    // Replace 'YOUR_WEB_CLIENT_ID' with the ID from Firebase Console
    signIn.initialize(
      serverClientId:
          '460704102064-vsk86e9699f1pmsl687qip6p65ididid.apps.googleusercontent.com',
    );
    return signIn;
  }
}
