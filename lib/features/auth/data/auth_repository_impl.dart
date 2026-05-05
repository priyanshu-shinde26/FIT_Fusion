import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/api_result.dart';
import '../domain/entities/user.dart';
import '../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SharedPreferences prefs;
  
  AuthRepositoryImpl({required this.prefs});

  static const String _userSessionKey = 'fit_event_user_session';

  @override
  Future<ApiResult<User>> login(String email, String password) async {
    try {
      final credentials = await firebase.FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = User(
        id: credentials.user!.uid,
        email: credentials.user!.email ?? '',
        displayName: credentials.user!.displayName ?? 'User',
      );
      _saveSession(user);
      return ApiResult.success(user);
    } on firebase.FirebaseAuthException catch (e) {
      return ApiResult.failure(AuthFailure(e.message ?? 'Firebase Auth Error'));
    } catch (e) {
      return ApiResult.failure(AuthFailure(e.toString()));
    }
  }

  @override
  Future<ApiResult<User>> signup(String email, String password, String name) async {
    try {
      final credentials = await firebase.FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email, 
        password: password
      );
      await credentials.user!.updateDisplayName(name);
      final user = User(
        id: credentials.user!.uid,
        email: credentials.user!.email ?? '',
        displayName: name,
      );
      _saveSession(user);
      return ApiResult.success(user);
    } on firebase.FirebaseAuthException catch (e) {
      return ApiResult.failure(AuthFailure(e.message ?? 'Firebase Auth Error'));
    } catch (e) {
      return ApiResult.failure(AuthFailure(e.toString()));
    }
  }

  @override
  Future<ApiResult<void>> logout() async {
    try {
      await firebase.FirebaseAuth.instance.signOut();
      await GoogleSignIn().signOut();
      await prefs.remove(_userSessionKey);
      return ApiResult.success(null);
    } catch (e) {
      return ApiResult.failure(AuthFailure(e.toString()));
    }
  }

  @override
  Future<ApiResult<User>> getCurrentUser() async {
    try {
      // Check Firebase Auth first for single source of truth
      final firebaseUser = firebase.FirebaseAuth.instance.currentUser;
      if (firebaseUser != null) {
        final user = User(
          id: firebaseUser.uid,
          email: firebaseUser.email ?? '',
          displayName: firebaseUser.displayName ?? 'User',
        );
        _saveSession(user); // refresh local session
        return ApiResult.success(user);
      }

      // Fallback to local session if Firebase offline
      final userStr = prefs.getString(_userSessionKey);
      if (userStr != null) {
        final map = json.decode(userStr);
        final user = User(
          id: map['id'],
          email: map['email'],
          displayName: map['displayName']
        );
        return ApiResult.success(user);
      }
      return ApiResult.failure(const AuthFailure('No user logged in'));
    } catch (e) {
      return ApiResult.failure(AuthFailure(e.toString()));
    }
  }

  @override
  Future<ApiResult<User>> socialLogin(String provider) async {
    try {
      firebase.UserCredential? userCredential;

      if (provider.toLowerCase() == 'google') {
        final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
        if (googleUser == null) {
          return ApiResult.failure(const AuthFailure('Google sign in cancelled'));
        }

        final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
        final credential = firebase.GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
        userCredential = await firebase.FirebaseAuth.instance.signInWithCredential(credential);

      } else if (provider.toLowerCase() == 'apple') {
        final appleCredential = await SignInWithApple.getAppleIDCredential(
          scopes: [
            AppleIDAuthorizationScopes.email,
            AppleIDAuthorizationScopes.fullName,
          ],
        );
        final oauthProvider = firebase.OAuthProvider('apple.com');
        final credential = oauthProvider.credential(
          idToken: appleCredential.identityToken,
          accessToken: appleCredential.authorizationCode,
        );
        userCredential = await firebase.FirebaseAuth.instance.signInWithCredential(credential);
      } else {
        return ApiResult.failure(const AuthFailure('Unsupported provider'));
      }

      if (userCredential.user != null) {
        final user = User(
          id: userCredential.user!.uid,
          email: userCredential.user!.email ?? '',
          displayName: userCredential.user!.displayName ?? '$provider User',
        );
        _saveSession(user);
        return ApiResult.success(user);
      } else {
        return ApiResult.failure(const AuthFailure('Failed to retrieve user data from provider'));
      }
    } on firebase.FirebaseAuthException catch (e) {
      return ApiResult.failure(AuthFailure(e.message ?? 'Firebase Auth Error'));
    } catch (e) {
      return ApiResult.failure(AuthFailure(e.toString()));
    }
  }

  void _saveSession(User user) {
    prefs.setString(_userSessionKey, json.encode({
      'id': user.id,
      'email': user.email,
      'displayName': user.displayName,
    }));
  }
}
