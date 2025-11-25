import 'package:rxdart/rxdart.dart';

import 'custom_auth_manager.dart';

class SmartFinaceProAuthUser {
  SmartFinaceProAuthUser({required this.loggedIn, this.uid});

  bool loggedIn;
  String? uid;
}

/// Generates a stream of the authenticated user.
BehaviorSubject<SmartFinaceProAuthUser> smartFinaceProAuthUserSubject =
    BehaviorSubject.seeded(SmartFinaceProAuthUser(loggedIn: false));
Stream<SmartFinaceProAuthUser> smartFinaceProAuthUserStream() =>
    smartFinaceProAuthUserSubject
        .asBroadcastStream()
        .map((user) => currentUser = user);
