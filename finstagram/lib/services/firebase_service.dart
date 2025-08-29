

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseService {
  final String USER_COLLECTION = "users";
  Map? currentUser;

  FirebaseAuth _auth = FirebaseAuth.instance;
  FirebaseStorage _storage = FirebaseStorage.instance;
  FirebaseFirestore _firestore = FirebaseFirestore.instance;

  FirebaseService();

  Future<bool> loginUser(
    {
      required String username,
      required String password,
    }
  ) async {
    currentUser = null;
    try {
      print("Auth Service: ${_auth.app.options.toString()}");
      print("Attempting to authenticate user - $username");
      UserCredential _credentials = await _auth.signInWithEmailAndPassword(email: username, password: password);
      if (_credentials.user != null ) {
        print("Authenticated user - $username");
        currentUser = await getUserData(uid: _credentials.user!.uid);
        return true;
      } else {
        print("Authentication for user - $username - failed");
        return false;
      }
    } on Exception catch (e) {
      print("Error while authenticating user $username - $e");
      return false;
    }
  }

  Future<Map> getUserData(
    {
      required String uid,
    }
  ) async {
    DocumentSnapshot _doc = await _firestore.collection(USER_COLLECTION).doc(uid).get();
    return _doc.data() as Map;
  }
}