import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:todo_cubit/app/features/data/models/user_model.dart';

import '../../../common/constants/app_strings.dart';

class AuthDatasource {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _store = FirebaseFirestore.instance;

  Future<UserCredential> signIn(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<UserModel> signUp({
    required String email,
    required String username,
    required String password,
  }) async {
    UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final userModel = UserModel(
      id: userCredential.user!.uid,
      username: username,
      email: email,
      profileImage: null,
      darkMode: false,
      
    );

    await _store
        .collection(AppStrings.userPath)
        .doc(userModel.id)
        .set(userModel.toMap());
    return userModel;
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  Future<void> sendEmailVerification() async {
    final user = _auth.currentUser;
    if (user != null && !user.emailVerified) {
      await user.sendEmailVerification();
    }
  }

  Future<Map<String, dynamic>?> getUserData(String uid) async {
    final doc = await _store.collection(AppStrings.userPath).doc(uid).get();
    return doc.data();
  }
  //burada böyle yapıp repositroyde user çekmek doğru mu
  Future<void> updateDarkMode(String uid, bool isDark) async {
    await _store.collection(AppStrings.userPath).doc(uid).update({
      'darkMode': isDark,
    });
  }

  
}
