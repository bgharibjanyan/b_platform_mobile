import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Counter bumped whenever the server rejects the token (401).
/// The account feature listens to it and resets its signed-in state.
class SessionEvents extends Notifier<int> {
  @override
  int build() => 0;

  void signedOut() => state = state + 1;
}

final sessionEventsProvider = NotifierProvider<SessionEvents, int>(
  SessionEvents.new,
);
