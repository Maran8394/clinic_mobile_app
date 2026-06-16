import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AuthStage { onboarding, login, otp, authenticated }

class AppFlowController extends Notifier<AuthStage> {
  @override
  AuthStage build() => AuthStage.onboarding;

  void showLogin() => state = AuthStage.login;

  void showOTP() => state = AuthStage.otp;

  void backToLogin() => state = AuthStage.login;

  void backToOnboarding() => state = AuthStage.onboarding;

  void login() => state = AuthStage.authenticated;

  void logout() => state = AuthStage.login;
}

final appFlowProvider = NotifierProvider<AppFlowController, AuthStage>(
  AppFlowController.new,
);

class BottomNavController extends Notifier<int> {
  @override
  int build() => 0;

  void setIndex(int index) => state = index;
}

final bottomNavProvider = NotifierProvider<BottomNavController, int>(
  BottomNavController.new,
);
