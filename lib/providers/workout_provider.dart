import 'package:flutter/foundation.dart';
import '../models/workout_model.dart';
import '../services/firestore_service.dart';

class WorkoutProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  Workout? _todayWorkout;
  List<Workout> _allWorkouts = [];
  bool _isLoading = false;
  String? _errorMessage;

  Workout? get todayWorkout => _todayWorkout;
  List<Workout> get allWorkouts => _allWorkouts;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchTodayWorkout(int level, String position) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final workout = await _firestoreService.getTodayWorkout(level, position);
      _todayWorkout = workout;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchAllWorkouts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final workouts = await _firestoreService.getAllWorkouts();
      _allWorkouts = workouts;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
}
