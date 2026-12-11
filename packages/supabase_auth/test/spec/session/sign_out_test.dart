// Spec tests for auth.session.sign_out, scaffolded from supabase/sdk.
// The sync in `tool/spec-tests` adds stubs and owns the link above each test.
// Everything else is yours.

import 'package:http/http.dart' show ClientException;
import 'package:supabase_auth/supabase_auth.dart';
import 'package:supabase_test/spec_test.dart';
import 'package:supabase_test/supabase_test.dart';
import 'package:test/test.dart';

const _logout = '/auth/v1/logout';
const _token = '/auth/v1/token';

/// The error the Auth server answered with [statusCode] and, when given,
/// [errorCode].
Matcher _isServerError(int statusCode, [String? errorCode]) =>
    isA<SupabaseApiException>()
        .having((error) => error.statusCode, 'statusCode', statusCode)
        .having((error) => error.errorCode, 'errorCode', errorCode ?? anything);

/// The error of a sign-out whose token refresh the server rejected with
/// [statusCode] and [errorCode].
Matcher _isRefreshRejected(int statusCode, String errorCode) =>
    isA<AuthSessionsNotRevokedException>().having(
      (error) => error.cause,
      'cause',
      _isServerError(statusCode, errorCode),
    );

void main() {
  // The client of a mocked test, set up by signIn.
  late MockSupabaseHttpClient http;
  late AuthClient auth;
  late List<SignOutReason?> signOuts;

  /// Signs in a client that a mock server answers, with an access token that
  /// [expired] an hour ago or is valid for an hour, and records the reason of
  /// each sign-out event.
  Future<void> signIn({bool expired = false}) async {
    http = MockSupabaseHttpClient();
    auth = AuthClient(
      url: 'http://localhost:9999/auth/v1',
      httpClient: http,
      autoRefreshToken: false,
      asyncStorage: MemoryAuthAsyncStorage(),
      // A failed token refresh fails at once, without the backoff.
      retryOptions: const SupabaseRetryOptions(enabled: false),
    );
    addTearDown(auth.dispose);
    if (expired) {
      final exp = DateTime.now().subtract(const Duration(hours: 1));
      final accessToken = unsignedTestJwt({
        'sub': testUserId,
        'exp': exp.millisecondsSinceEpoch ~/ 1000,
      });
      auth.signInWithSession(
        Session.fromJson(testSessionResponseJson(accessToken: accessToken)),
      );
    } else {
      await signInTestUser(auth);
    }
    signOuts = [];
    auth.onAuthStateChange.listen((state) {
      if (state is AuthSignedOut) signOuts.add(state.reason);
    });
  }

  /// Answers the requests to [path] with [statusCode] and an error body that
  /// carries [errorCode].
  void answer(String path, int statusCode, [String? errorCode]) => http.stub(
    {'code': ?errorCode, 'message': 'Answered with $statusCode'},
    method: HttpMethod.post,
    path: path,
    statusCode: statusCode,
  );

  /// Fails the requests to [path] the way a lost network does.
  void failNetwork(String path) =>
      http.stubError(ClientException('Network is unreachable'), path: path);

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L352
  specTest(
    'auth.session.sign_out.default_scope_is_sent',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L359
  specTest(
    'auth.session.sign_out.access_token_is_bearer',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L365
  specTest(
    'auth.session.sign_out.invalid_scope_is_rejected',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L373
  specTest(
    'auth.session.sign_out.listener_throws_still_sends',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L392
  specTest(
    'auth.session.sign_out.local_no_session',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L393
  specTest(
    'auth.session.sign_out.global_no_session',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L396
  specTest(
    'auth.session.sign_out.others_no_session',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L406
  specTest(
    'auth.session.sign_out.local_removes_session_before_request',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L417
  specTest(
    'auth.session.sign_out.global_removes_session_after_answer',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L429
  specTest(
    'auth.session.sign_out.others_keeps_session',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L447
  specTest(
    'auth.session.sign_out.local_clears_auth_state',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L448
  specTest(
    'auth.session.sign_out.global_clears_auth_state',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L463
  specTest(
    'auth.session.sign_out.local_user_not_found',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L464
  specTest(
    'auth.session.sign_out.global_user_not_found',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L467
  specTest(
    'auth.session.sign_out.others_user_not_found',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L477
  specTest(
    'auth.session.sign_out.local_session_not_found',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L495
  specTest(
    'auth.session.sign_out.global_session_not_found',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L496
  specTest(
    'auth.session.sign_out.others_session_not_found',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L499
  specTest(
    'auth.session.sign_out.global_session_not_found_then_local',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L508
  specTest(
    'auth.session.sign_out.local_user_banned',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L525
  specTest(
    'auth.session.sign_out.global_user_banned',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L526
  specTest(
    'auth.session.sign_out.others_user_banned',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L540
  specTest(
    'auth.session.sign_out.local_403_bad_jwt',
    mock: true,
    () async {
      await signIn();
      answer(_logout, 403, 'bad_jwt');

      await expectLater(
        auth.signOut(scope: SignOutScope.local),
        throwsA(_isServerError(403, 'bad_jwt')),
      );
      expect(auth.currentSession, isNull);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L541
  specTest(
    'auth.session.sign_out.local_400_bad_jwt',
    mock: true,
    () async {
      await signIn();
      answer(_logout, 400, 'bad_jwt');

      await expectLater(
        auth.signOut(scope: SignOutScope.local),
        throwsA(_isServerError(400, 'bad_jwt')),
      );
      expect(auth.currentSession, isNull);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L542
  specTest(
    'auth.session.sign_out.local_401_no_authorization',
    mock: true,
    () async {
      await signIn();
      answer(_logout, 401, 'no_authorization');

      await expectLater(
        auth.signOut(scope: SignOutScope.local),
        throwsA(_isServerError(401, 'no_authorization')),
      );
      expect(auth.currentSession, isNull);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L543
  specTest(
    'auth.session.sign_out.local_404',
    mock: true,
    () async {
      await signIn();
      answer(_logout, 404);

      await expectLater(
        auth.signOut(scope: SignOutScope.local),
        throwsA(_isServerError(404)),
      );
      expect(auth.currentSession, isNull);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L544
  specTest(
    'auth.session.sign_out.local_500',
    mock: true,
    () async {
      await signIn();
      answer(_logout, 500);

      await expectLater(
        auth.signOut(scope: SignOutScope.local),
        throwsA(_isServerError(500)),
      );
      expect(auth.currentSession, isNull);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L557
  specTest(
    'auth.session.sign_out.global_403_bad_jwt',
    mock: true,
    () async {
      await signIn();
      final session = auth.currentSession;
      answer(_logout, 403, 'bad_jwt');

      await expectLater(
        auth.signOut(scope: SignOutScope.global),
        throwsA(_isServerError(403, 'bad_jwt')),
      );
      await pumpEventQueue();
      expect(auth.currentSession, session);
      expect(signOuts, isEmpty);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L558
  specTest(
    'auth.session.sign_out.global_400_bad_jwt',
    mock: true,
    () async {
      await signIn();
      final session = auth.currentSession;
      answer(_logout, 400, 'bad_jwt');

      await expectLater(
        auth.signOut(scope: SignOutScope.global),
        throwsA(_isServerError(400, 'bad_jwt')),
      );
      await pumpEventQueue();
      expect(auth.currentSession, session);
      expect(signOuts, isEmpty);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L559
  specTest(
    'auth.session.sign_out.global_401_no_authorization',
    mock: true,
    () async {
      await signIn();
      final session = auth.currentSession;
      answer(_logout, 401, 'no_authorization');

      await expectLater(
        auth.signOut(scope: SignOutScope.global),
        throwsA(_isServerError(401, 'no_authorization')),
      );
      await pumpEventQueue();
      expect(auth.currentSession, session);
      expect(signOuts, isEmpty);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L560
  specTest(
    'auth.session.sign_out.global_404',
    mock: true,
    () async {
      await signIn();
      final session = auth.currentSession;
      answer(_logout, 404);

      await expectLater(
        auth.signOut(scope: SignOutScope.global),
        throwsA(_isServerError(404)),
      );
      await pumpEventQueue();
      expect(auth.currentSession, session);
      expect(signOuts, isEmpty);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L561
  specTest(
    'auth.session.sign_out.global_500',
    mock: true,
    () async {
      await signIn();
      final session = auth.currentSession;
      answer(_logout, 500);

      await expectLater(
        auth.signOut(scope: SignOutScope.global),
        throwsA(_isServerError(500)),
      );
      await pumpEventQueue();
      expect(auth.currentSession, session);
      expect(signOuts, isEmpty);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L565
  specTest(
    'auth.session.sign_out.others_403_bad_jwt',
    mock: true,
    () async {
      await signIn();
      final session = auth.currentSession;
      answer(_logout, 403, 'bad_jwt');

      await expectLater(
        auth.signOut(scope: SignOutScope.others),
        throwsA(_isServerError(403, 'bad_jwt')),
      );
      await pumpEventQueue();
      expect(auth.currentSession, session);
      expect(signOuts, isEmpty);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L566
  specTest(
    'auth.session.sign_out.others_400_bad_jwt',
    mock: true,
    () async {
      await signIn();
      final session = auth.currentSession;
      answer(_logout, 400, 'bad_jwt');

      await expectLater(
        auth.signOut(scope: SignOutScope.others),
        throwsA(_isServerError(400, 'bad_jwt')),
      );
      await pumpEventQueue();
      expect(auth.currentSession, session);
      expect(signOuts, isEmpty);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L567
  specTest(
    'auth.session.sign_out.others_401_no_authorization',
    mock: true,
    () async {
      await signIn();
      final session = auth.currentSession;
      answer(_logout, 401, 'no_authorization');

      await expectLater(
        auth.signOut(scope: SignOutScope.others),
        throwsA(_isServerError(401, 'no_authorization')),
      );
      await pumpEventQueue();
      expect(auth.currentSession, session);
      expect(signOuts, isEmpty);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L568
  specTest(
    'auth.session.sign_out.others_404',
    mock: true,
    () async {
      await signIn();
      final session = auth.currentSession;
      answer(_logout, 404);

      await expectLater(
        auth.signOut(scope: SignOutScope.others),
        throwsA(_isServerError(404)),
      );
      await pumpEventQueue();
      expect(auth.currentSession, session);
      expect(signOuts, isEmpty);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L569
  specTest(
    'auth.session.sign_out.others_500',
    mock: true,
    () async {
      await signIn();
      final session = auth.currentSession;
      answer(_logout, 500);

      await expectLater(
        auth.signOut(scope: SignOutScope.others),
        throwsA(_isServerError(500)),
      );
      await pumpEventQueue();
      expect(auth.currentSession, session);
      expect(signOuts, isEmpty);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L572
  specTest(
    'auth.session.sign_out.local_network_failure',
    mock: true,
    () async {
      await signIn();
      failNetwork(_logout);

      await expectLater(
        auth.signOut(scope: SignOutScope.local),
        throwsA(isA<AuthRetryableFetchException>()),
      );
      expect(auth.currentSession, isNull);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L590
  specTest(
    'auth.session.sign_out.global_network_failure',
    mock: true,
    () async {
      await signIn();
      final session = auth.currentSession;
      failNetwork(_logout);

      await expectLater(
        auth.signOut(scope: SignOutScope.global),
        throwsA(isA<AuthRetryableFetchException>()),
      );
      await pumpEventQueue();
      expect(auth.currentSession, session);
      expect(signOuts, isEmpty);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L591
  specTest(
    'auth.session.sign_out.others_network_failure',
    mock: true,
    () async {
      await signIn();
      final session = auth.currentSession;
      failNetwork(_logout);

      await expectLater(
        auth.signOut(scope: SignOutScope.others),
        throwsA(isA<AuthRetryableFetchException>()),
      );
      await pumpEventQueue();
      expect(auth.currentSession, session);
      expect(signOuts, isEmpty);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L594
  specTest(
    'auth.session.sign_out.global_retry_after_failure',
    mock: true,
    () async {
      await signIn();
      http.stubStatuses([500, 204], method: HttpMethod.post, path: _logout);

      await expectLater(
        auth.signOut(scope: SignOutScope.global),
        throwsA(_isServerError(500)),
      );
      await auth.signOut(scope: SignOutScope.global);
      expect(auth.currentSession, isNull);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L605
  specTest(
    'auth.session.sign_out.local_expired_token',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L616
  specTest(
    'auth.session.sign_out.global_expired_token',
    mock: true,
    () async {
      await signIn(expired: true);
      http.stubSignIn();
      answer(_logout, 500);

      await expectLater(
        auth.signOut(scope: SignOutScope.global),
        throwsA(_isServerError(500)),
      );
      final session = auth.currentSession;
      expect(session?.isExpired, isFalse);
      expect(
        http.requestsTo(_logout).single.headers['authorization'],
        'Bearer ${session?.accessToken}',
      );
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L627
  specTest(
    'auth.session.sign_out.others_expired_token',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L639
  specTest(
    'auth.session.sign_out.local_refresh_token_not_found',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L649
  specTest(
    'auth.session.sign_out.global_refresh_token_not_found',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L660
  specTest(
    'auth.session.sign_out.others_refresh_token_not_found',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L675
  specTest(
    'auth.session.sign_out.local_refresh_session_expired',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L686
  specTest(
    'auth.session.sign_out.global_refresh_session_expired',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L698
  specTest(
    'auth.session.sign_out.others_refresh_session_expired',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L714
  specTest(
    'auth.session.sign_out.local_refresh_token_already_used',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L725
  specTest(
    'auth.session.sign_out.global_refresh_token_already_used',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L737
  specTest(
    'auth.session.sign_out.others_refresh_token_already_used',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L753
  specTest(
    'auth.session.sign_out.local_refresh_session_not_found',
    mock: true,
    () async {
      await signIn(expired: true);
      answer(_token, 400, 'session_not_found');

      await auth.signOut(scope: SignOutScope.local);
      expect(http.requestsTo(_logout), isEmpty);
      expect(auth.currentSession, isNull);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L774
  specTest(
    'auth.session.sign_out.local_refresh_429',
    mock: true,
    () async {
      await signIn(expired: true);
      answer(_token, 429, 'over_request_rate_limit');

      await expectLater(
        auth.signOut(scope: SignOutScope.local),
        throwsA(_isServerError(429, 'over_request_rate_limit')),
      );
      expect(http.requestsTo(_logout), isEmpty);
      expect(auth.currentSession, isNull);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L775
  specTest(
    'auth.session.sign_out.local_refresh_500',
    mock: true,
    () async {
      await signIn(expired: true);
      answer(_token, 500);

      await expectLater(
        auth.signOut(scope: SignOutScope.local),
        throwsA(_isServerError(500)),
      );
      expect(http.requestsTo(_logout), isEmpty);
      expect(auth.currentSession, isNull);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L776
  specTest(
    'auth.session.sign_out.local_refresh_network_failure',
    mock: true,
    () async {
      await signIn(expired: true);
      failNetwork(_token);

      await expectLater(
        auth.signOut(scope: SignOutScope.local),
        throwsA(isA<AuthRetryableFetchException>()),
      );
      expect(http.requestsTo(_logout), isEmpty);
      expect(auth.currentSession, isNull);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L791
  specTest(
    'auth.session.sign_out.global_refresh_session_not_found',
    mock: true,
    () async {
      await signIn(expired: true);
      answer(_token, 400, 'session_not_found');

      await expectLater(
        auth.signOut(scope: SignOutScope.global),
        throwsA(_isRefreshRejected(400, 'session_not_found')),
      );
      await pumpEventQueue();
      expect(http.requestsTo(_logout), isEmpty);
      expect(auth.currentSession, isNull);
      expect(signOuts, [SignOutReason.userInitiated]);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L792
  specTest(
    'auth.session.sign_out.global_refresh_429',
    mock: true,
    skip: SpecSkip.notImplemented,
    () async {
      await signIn(expired: true);
      answer(_token, 429, 'over_request_rate_limit');

      await expectLater(
        auth.signOut(scope: SignOutScope.global),
        throwsA(_isRefreshRejected(429, 'over_request_rate_limit')),
      );
      await pumpEventQueue();
      expect(http.requestsTo(_logout), isEmpty);
      expect(auth.currentSession, isNull);
      expect(signOuts, [SignOutReason.userInitiated]);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L807
  specTest(
    'auth.session.sign_out.others_refresh_session_not_found',
    mock: true,
    () async {
      await signIn(expired: true);
      answer(_token, 400, 'session_not_found');

      await expectLater(
        auth.signOut(scope: SignOutScope.others),
        throwsA(_isRefreshRejected(400, 'session_not_found')),
      );
      await pumpEventQueue();
      expect(http.requestsTo(_logout), isEmpty);
      expect(auth.currentSession, isNull);
      expect(signOuts, [SignOutReason.sessionExpired]);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L808
  specTest(
    'auth.session.sign_out.others_refresh_429',
    mock: true,
    skip: SpecSkip.notImplemented,
    () async {
      await signIn(expired: true);
      answer(_token, 429, 'over_request_rate_limit');

      await expectLater(
        auth.signOut(scope: SignOutScope.others),
        throwsA(_isRefreshRejected(429, 'over_request_rate_limit')),
      );
      await pumpEventQueue();
      expect(http.requestsTo(_logout), isEmpty);
      expect(auth.currentSession, isNull);
      expect(signOuts, [SignOutReason.sessionExpired]);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L822
  specTest(
    'auth.session.sign_out.global_refresh_500',
    mock: true,
    () async {
      await signIn(expired: true);
      final session = auth.currentSession;
      answer(_token, 500);

      await expectLater(
        auth.signOut(scope: SignOutScope.global),
        throwsA(_isServerError(500)),
      );
      expect(http.requestsTo(_logout), isEmpty);
      expect(auth.currentSession, session);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L823
  specTest(
    'auth.session.sign_out.global_refresh_network_failure',
    mock: true,
    () async {
      await signIn(expired: true);
      final session = auth.currentSession;
      failNetwork(_token);

      await expectLater(
        auth.signOut(scope: SignOutScope.global),
        throwsA(isA<AuthRetryableFetchException>()),
      );
      expect(http.requestsTo(_logout), isEmpty);
      expect(auth.currentSession, session);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L824
  specTest(
    'auth.session.sign_out.others_refresh_500',
    mock: true,
    () async {
      await signIn(expired: true);
      final session = auth.currentSession;
      answer(_token, 500);

      await expectLater(
        auth.signOut(scope: SignOutScope.others),
        throwsA(_isServerError(500)),
      );
      expect(http.requestsTo(_logout), isEmpty);
      expect(auth.currentSession, session);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L825
  specTest(
    'auth.session.sign_out.others_refresh_network_failure',
    mock: true,
    () async {
      await signIn(expired: true);
      final session = auth.currentSession;
      failNetwork(_token);

      await expectLater(
        auth.signOut(scope: SignOutScope.others),
        throwsA(isA<AuthRetryableFetchException>()),
      );
      expect(http.requestsTo(_logout), isEmpty);
      expect(auth.currentSession, session);
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L839
  specTest(
    'auth.session.sign_out.local_refresh_in_flight',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L840
  specTest(
    'auth.session.sign_out.global_refresh_in_flight',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L843
  specTest(
    'auth.session.sign_out.global_refresh_during_logout',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L862
  specTest(
    'auth.session.sign_out.local_ends_only_this_session',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L863
  specTest(
    'auth.session.sign_out.global_ends_every_session',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // https://github.com/supabase/sdk/blob/9066f3ff4f7bd6cb848412f9cbdc8cc2de85453a/packages/capability-matrix/specs/auth/session/sign_out.md?plain=1#L866
  specTest(
    'auth.session.sign_out.others_ends_every_other_session',
    skip: SpecSkip.notImplemented,
    () async {
      specTestNotImplemented();
    },
  );

  // spec-tests-insert: new stubs go above this line
}
