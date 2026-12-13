import 'package:share_it/models/user_profile.dart';

class Session {
  UserProfile? user;
  String? token;

  void setLoggedIn(UserProfile nextUser, String nextToken) {
    user = nextUser;
    token = nextToken;
  }

  void updateUser(UserProfile nextUser) {
    user = nextUser;
  }

  void clear() {
    user = null;
    token = null;
  }
}
