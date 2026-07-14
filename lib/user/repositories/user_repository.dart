import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dev_journel/user/models/user_model.dart';

class UserRepository {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<UserModel> getUser(String uid) async {
    final doc = await firestore.collection('users').doc(uid).get();

    final data = doc.data();
    if (data == null) throw StateError('User profile not found.');
    return UserModel.fromJson(data, uid);
  }

  Stream<UserModel?> watchUser(String uid) =>
      firestore.collection('users').doc(uid).snapshots().map((doc) {
        final data = doc.data();
        return data == null ? null : UserModel.fromJson(data, uid);
      });

  Future<void> updateUser(UserModel user, String uid) async {
    await firestore.collection('users').doc(uid).set(
      user.toJson(),
      SetOptions(merge: true),
    );
  }
}
