import 'package:flutter/foundation.dart';
import '../models/progress_model.dart';
import '../services/firestore_service.dart';

class ProgressProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  List<Progress> _progressList = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Progress> get progressList => _progressList;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchUserProgress(String userId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final progress = await _firestoreService.getUserProgress(userId);
      _progressList = progress;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logProgress(Progress progress) async {
    try {
      await _firestoreService.logProgress(progress);
      _progressList.add(progress);
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }
}
