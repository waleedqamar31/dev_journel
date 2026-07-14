import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../user/models/user_model.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final credentials = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final firebaseUser = credentials.user!;

    final user = UserModel(
      id: firebaseUser.uid,
      name: firebaseUser.displayName ?? '',
      email: firebaseUser.email ?? email,
      bio: '',
      imgUrl: '',
    );
    final document = _firestore.collection('users').doc(user.id);
    if (!(await document.get()).exists) await document.set(user.toJson());
    return user;
  }

  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final credentials = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await credentials.user!.updateDisplayName(name);

    final user = UserModel(
      id: credentials.user!.uid,
      name: name,
      email: email,
      bio: '',
      imgUrl: '',
    );

    await _firestore.collection('users').doc(user.id).set({
      ...user.toJson(),
      'createdAt': FieldValue.serverTimestamp(),
    });

    return user;
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
