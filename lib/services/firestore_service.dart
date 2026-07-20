import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/drill_model.dart';
import '../models/workout_model.dart';
import '../models/progress_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // User operations
  Future<void> createUser(User user) async {
    try {
      await _firestore.collection('users').doc(user.uid).set(user.toJson());
    } catch (e) {
      throw Exception('Failed to create user: $e');
    }
  }

  Future<User?> getUser(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        return User.fromJson(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to fetch user: $e');
    }
  }

  Future<void> updateUser(User user) async {
    try {
      await _firestore.collection('users').doc(user.uid).update(user.toJson());
    } catch (e) {
      throw Exception('Failed to update user: $e');
    }
  }

  // Drill operations
  Future<List<Drill>> getDrillsByCategory(String category) async {
    try {
      final snapshot = await _firestore
          .collection('drills')
          .where('category', isEqualTo: category)
          .get();
      return snapshot.docs
          .map((doc) => Drill.fromJson(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch drills: $e');
    }
  }

  // Workout operations
  Future<Workout?> getTodayWorkout(int level, String position) async {
    try {
      final snapshot = await _firestore
          .collection('workouts')
          .where('level', isEqualTo: level)
          .where('position', isEqualTo: position)
          .limit(1)
          .get();
      if (snapshot.docs.isNotEmpty) {
        return Workout.fromJson(snapshot.docs.first.data());
      }
      return null;
    } catch (e) {
      throw Exception('Failed to fetch today\'s workout: $e');
    }
  }

  Future<List<Workout>> getAllWorkouts() async {
    try {
      final snapshot = await _firestore.collection('workouts').get();
      return snapshot.docs
          .map((doc) => Workout.fromJson(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch all workouts: $e');
    }
  }

  // Progress operations
  Future<List<Progress>> getUserProgress(String userId) async {
    try {
      final snapshot = await _firestore
          .collection('progress')
          .where('userId', isEqualTo: userId)
          .orderBy('date', descending: true)
          .get();
      return snapshot.docs
          .map((doc) => Progress.fromJson(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch progress: $e');
    }
  }

  Future<void> logProgress(Progress progress) async {
    try {
      await _firestore.collection('progress').add(progress.toJson());
    } catch (e) {
      throw Exception('Failed to log progress: $e');
    }
  }
}
