import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_model.dart'; // 🌸 PANGGIL USER MODEL KAMU YANG UDAH ADA

class AuthProvider extends ChangeNotifier {
  UserModel? _userModel;
  UserModel? get userModel => _userModel;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // 🌸 CHECK CURRENT USER (Auto login kalau udah pernah login)
  Future<void> checkAuth() async {
    User? user = _auth.currentUser;
    if (user != null) {
      await _fetchUserData(user.uid);
    }
    notifyListeners();
  }

  // 🌸 FETCH USER DATA FROM FIRESTORE
  Future<void> _fetchUserData(String uid) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection('users')
          .doc(uid)
          .get();
      if (doc.exists) {
        // 🌸 PAKAI FROMMAP DARI USER MODEL KAMU
        _userModel = UserModel.fromMap(doc.data() as Map<String, dynamic>);
      }
    } catch (e) {
      debugPrint('Error fetching user data: $e');
    }
  }

  Future<void> refreshUserData() async {
    final user = _auth.currentUser;

    if (user == null) return;

    await _fetchUserData(user.uid);

    notifyListeners();
  }

  // 🌸 LOGIN
  Future<bool> signIn({required String email, required String password}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // 1. Login ke Firebase Auth
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      // 2. Ambil data user dari Firestore
      await _fetchUserData(userCredential.user!.uid);

      _isLoading = false;
      notifyListeners();
      return true; // Berhasil login
    } on FirebaseAuthException catch (e) {
      _isLoading = false;

      // Handling error Firebase biar user friendly
      if (e.code == 'user-not-found') {
        _errorMessage = 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        _errorMessage = 'Wrong password provided.';
      } else if (e.code == 'invalid-email') {
        _errorMessage = 'The email address is badly formatted.';
      } else {
        _errorMessage = e.message;
      }

      notifyListeners();
      return false; // Gagal login
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  // 🌸 REGISTER (SIGN UP)
  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // 1. Buat akun di Firebase Auth
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(
            email: email.trim(),
            password: password,
          );

      final uid = userCredential.user!.uid;

      // 2. Siapin data default buat user baru di Firestore
      UserModel newUser = UserModel(
        uid: uid,
        email: email.trim(),
        name: name.trim(),
        waterIntake: 0,
        waterGoal: 2.5, // Default goal
        calories: 0,
        calorieGoal: 0, // Default goal
        workouts: 0,
        sleepHours: 0,
      );

      // 3. Save data user ke Firestore
      await _firestore.collection('users').doc(uid).set(newUser.toMap());

      // 4. Update state lokal
      _userModel = newUser;

      _isLoading = false;
      notifyListeners();
      return true; // Berhasil daftar
    } on FirebaseAuthException catch (e) {
      _isLoading = false;

      // Handling error Firebase
      if (e.code == 'weak-password') {
        _errorMessage = 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        _errorMessage = 'The account already exists for that email.';
      } else {
        _errorMessage = e.message;
      }

      notifyListeners();
      return false; // Gagal daftar
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> signInWithGoogle() async {
    try {
      _isLoading = true;
      notifyListeners();

      final GoogleAuthProvider googleProvider = GoogleAuthProvider();

      UserCredential userCredential = await _auth.signInWithPopup(
        googleProvider,
      );

      final user = userCredential.user;

      if (user != null) {
        final doc = await _firestore.collection('users').doc(user.uid).get();

        if (!doc.exists) {
          _userModel = UserModel(
            uid: user.uid,
            email: user.email ?? '',
            name: user.displayName ?? 'User',
            waterIntake: 0,
            waterGoal: 2.5,
            calories: 0,
            calorieGoal: 0,
            workouts: 0,
            sleepHours: 0,
          );

          await _firestore
              .collection('users')
              .doc(user.uid)
              .set(_userModel!.toMap());
        } else {
          _userModel = UserModel.fromMap(doc.data()!);
        }
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  // 🌸 LOGOUT
  Future<void> signOut() async {
    await _auth.signOut();
    _userModel = null;
    notifyListeners();
  }
}
