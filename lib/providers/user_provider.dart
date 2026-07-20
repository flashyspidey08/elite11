import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/firestore_service.dart';

class UserProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  User? _user;
  bool _isLoading = false;
  String? _errorMessage;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> createUser({
    required String uid,
    required String name,
    required int age,
    required String position,
    required String dominantFoot,
    required double height,
    required double weight,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = User(
        uid: uid,
        name: name,
        age: age,
        position: position,
        dominantFoot: dominantFoot,
        level: 1,
        xp: 0,
        streak: 0,
        overallRating: 0.0,
        height: height,
        weight: weight,
        createdAt: DateTime.now(),
      );

      await _firestoreService.createUser(user);
      _user = user;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchUser(String uid) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = await _firestoreService.getUser(uid);
      _user = user;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateUser(User user) async {
    try {
      await _firestoreService.updateUser(user);
      _user = user;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }
}
