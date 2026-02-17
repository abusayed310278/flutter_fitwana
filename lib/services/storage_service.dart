import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../features/onboarding/models/onboarding_models.dart';

/// A service class for managing local storage using SharedPreferences.
/// This class follows the Singleton pattern to ensure only one instance is used throughout the app.
class StorageService {
  // Private constructor to prevent direct instantiation.
  StorageService._();

  // THE FIX:
  // Initialize the single instance by calling the PRIVATE constructor, not the factory one.
  // This breaks the infinite recursion loop.
  static final StorageService _instance = StorageService._();

  // A static getter for easy, safe access to the single instance.
  static StorageService get instance => _instance;

  static late SharedPreferences _prefs;

  /// Initializes the SharedPreferences instance.
  /// Must be called once at app startup, e.g., in main().
  static Future<void> init() async {
    print('StorageService: init() called');
    try {
      _prefs = await SharedPreferences.getInstance();
      print('StorageService: SharedPreferences initialized successfully');
    } catch (e) {
      print('StorageService: Error initializing SharedPreferences: $e');
      rethrow;
    }
  }

  // --- Define Keys ---
  static const String _usernameKey = 'username';
  static const String _isDarkModeKey = 'isDarkMode';
  static const String _workoutCountKey = 'workoutCount';
  static const String _hasCompleteOnboardKey = "hasCompleteOnboard";
  static const String _languageCodeKey = 'language_code';
  static const String _countryCodeKey = 'country_code';
  static const String _authTokenKey = 'auth_token';
  static const String _asGuest = 'asGuest';
  static const String _userDataKey = 'user_data';
  static const String _onboardingDataKey = 'onboarding_data';

  /// Clears all data from SharedPreferences. Useful for logout.
  Future<void> clearAll() async {
    await _prefs.clear();
  }
  Future<void> clearGuestMode() async {
    await _prefs.remove(_asGuest);
  }

  // --- Onboarding Data ---
  Future<void> saveOnboardingData(OnboardingData data) async {
    final jsonString = jsonEncode(data.toJson());
    await _prefs.setString(_onboardingDataKey, jsonString);
  }

  OnboardingData? getOnboardingData() {
    final jsonString = _prefs.getString(_onboardingDataKey);
    if (jsonString != null) {
      try {
        final jsonMap = jsonDecode(jsonString);
        return OnboardingData(
          username: jsonMap['username'] ?? '',
          gender: jsonMap['gender'] ?? '',
          healthConditions: List<String>.from(jsonMap['health_conditions'] ?? []),
          preferredWorkoutTypes: List<String>.from(jsonMap['preferred_workout_types'] ?? []),
          trainingLocation: jsonMap['training_location'] ?? '',
          fitnessGoals: List<String>.from(jsonMap['fitness_goals'] ?? []),
          trainingLevel: jsonMap['training_level'] ?? '',
          weeklyTrainingObjective: jsonMap['weekly_training_objective'] ?? '',
          equipmentAvailability: List<String>.from(jsonMap['equipment_availability'] ?? []),
          nutritionKnowledgeLevel: jsonMap['nutrition_knowledge_level'] ?? '',
          preferredRecipeType: jsonMap['preferred_recipe_type'] ?? '',
          weightKg: (jsonMap['weight_kg'] is int) ? jsonMap['weight_kg'].toDouble() : jsonMap['weight_kg'] ?? 0.0,
          heightCm: (jsonMap['height_cm'] is int) ? jsonMap['height_cm'].toDouble() : jsonMap['height_cm'] ?? 0.0,
        );
      } catch (e) {
        print('Error parsing onboarding data: $e');
        return null;
      }
    }
    return null;
  }

  // --- Onboarding Status ---
  Future<void> setOnboardingStatus(bool hasCompleted) async {
    print('StorageService: Setting onboarding status to $hasCompleted');
    await _prefs.setBool(_hasCompleteOnboardKey, hasCompleted);
  }

  bool hasCompletedOnboarding() {
    final result = _prefs.getBool(_hasCompleteOnboardKey) ?? false;
    print('StorageService: hasCompletedOnboarding() returning $result');
    return result;
  }

  // --- Language Preference ---
  Future<void> setLanguageCode(String languageCode) async {
    await _prefs.setString(_languageCodeKey, languageCode);
  }

  String? getLanguageCode() {
    return _prefs.getString(_languageCodeKey);
  }

  Future<void> setCountryCode(String countryCode) async {
    await _prefs.setString(_countryCodeKey, countryCode);
  }

  String? getCountryCode() {
    return _prefs.getString(_countryCodeKey);
  }

  // --- Username ---
  Future<void> setUsername(String username) async {
    await _prefs.setString(_usernameKey, username);
  }

  String getUsername() {
    return _prefs.getString(_usernameKey) ?? 'Guest';
  }

  // --- Dark Mode Preference ---
  Future<void> setDarkMode(bool isDarkMode) async {
    await _prefs.setBool(_isDarkModeKey, isDarkMode);
  }

  bool isDarkMode() {
    return _prefs.getBool(_isDarkModeKey) ?? false;
  }

  // --- Workout Count (Example with int) ---
  Future<void> setWorkoutCount(int count) async {
    await _prefs.setInt(_workoutCountKey, count);
  }

  int getWorkoutCount() {
    return _prefs.getInt(_workoutCountKey) ?? 0;
  }

  // --- Authentication Management ---
  Future<void> saveAuthToken(String token) async {
    await _prefs.setString(_authTokenKey, token);
  }
  Future<void> setAsGuest(bool isGuest) async {
    await _prefs.setBool(_asGuest, isGuest);
  }
  bool? getAsGuest()  {
    return  _prefs.getBool(_asGuest);
  }

  String? getAuthToken() {
    return _prefs.getString(_authTokenKey);
  }

  Future<void> saveUserData(Map<String, dynamic> userData) async {
    await _prefs.setString(_userDataKey, jsonEncode(userData));
  }

  Map<String, dynamic>? getUserData() {
    final userDataString = _prefs.getString(_userDataKey);
    if (userDataString != null) {
      try {
        return jsonDecode(userDataString);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  Future<void> clearAuthData() async {
    await _prefs.remove(_authTokenKey);
    await _prefs.remove(_userDataKey);
  }

  bool isLoggedIn() {
    return getAuthToken() != null && getAuthToken()!.isNotEmpty;
  }
}