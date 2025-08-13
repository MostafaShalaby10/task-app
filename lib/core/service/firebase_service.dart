import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseService {
  // Private constructor
  FirebaseService._();

  // Singleton instance
  static final FirebaseService _instance = FirebaseService._();

  // Factory constructor to return the singleton instance
  factory FirebaseService() {
    return _instance;
  }
  final auth = FirebaseAuth.instance;
  final fireStore = FirebaseFirestore.instance;
}



