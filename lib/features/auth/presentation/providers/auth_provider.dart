import 'package:flutter/material.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/signup_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository repository;
  final LoginUseCase loginUseCase;
  final SignupUseCase signupUseCase;
  final LogoutUseCase logoutUseCase;

  User? _user;
  bool _isLoading = false;
  String? _errorMessage;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  AuthProvider({
    required this.repository,
    required this.loginUseCase,
    required this.signupUseCase,
    required this.logoutUseCase,
  });

  Future<void> checkSession() async {
    _isLoading = true;
    notifyListeners();

    final result = await repository.getCurrentUser();
    if (result.isSuccess) {
      _user = result.data;
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await loginUseCase(LoginParams(email: email, password: password));
    
    _isLoading = false;
    if (result.isSuccess) {
      _user = result.data;
      notifyListeners();
      return true;
    } else {
      _errorMessage = result.failure?.message;
      notifyListeners();
      return false;
    }
  }

  Future<bool> signup(String email, String password, String name) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await signupUseCase(SignupParams(email: email, password: password, name: name));
    
    _isLoading = false;
    if (result.isSuccess) {
      _user = result.data;
      notifyListeners();
      return true;
    } else {
      _errorMessage = result.failure?.message;
      notifyListeners();
      return false;
    }
  }

  Future<bool> socialLogin(String provider) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await repository.socialLogin(provider);
    
    _isLoading = false;
    if (result.isSuccess) {
      _user = result.data;
      notifyListeners();
      return true;
    } else {
      _errorMessage = result.failure?.message;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    await logoutUseCase(NoParams());
    _user = null;
    notifyListeners();
  }
}
