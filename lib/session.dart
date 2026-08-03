/// Tracks whether the current user is logged in or browsing as a guest.
/// One shared instance for the whole app — same singleton pattern as
/// ApiService, so any screen can check `Session().isGuest` without
/// passing a flag through every constructor.
class Session {
  Session._internal();
  static final Session instance = Session._internal();
  factory Session() => instance;

  bool isGuest = true;
  String? authToken;
  String? userId;

  void loginAs({required String token, required String userId}) {
    isGuest = false;
    authToken = token;
    this.userId = userId;
  }

  void continueAsGuest() {
    isGuest = true;
    authToken = null;
    userId = null;
  }
}