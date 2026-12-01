import 'package:flutter_test/flutter_test.dart';
import 'package:mambandamarket/api/auth_service.dart';
import 'package:mambandamarket/api/models.dart';

void main() {
  group('SyncReferral', () {
    test('a claim at sign-up carries the inviter name', () {
      final r = SyncReferral.fromJson({'ok': true, 'referrer_name': 'Bernard'})!;
      expect(r.ok, isTrue);
      expect(r.referrerName, 'Bernard');
    });

    test('an existing account is refused for good, and may not claim later', () {
      final r = SyncReferral.fromJson({
        'ok': false,
        'reason': 'window_closed',
        'final': true,
        'claim': {'eligible': false, 'closes_at': '2026-11-01T00:00:00Z'},
      })!;
      expect(r.ok, isFalse);
      expect(r.isFinal, isTrue);
      expect(r.canStillClaim, isFalse);
    });

    test('not-ready refusals keep the code for a retry', () {
      final r = SyncReferral.fromJson({'ok': false, 'reason': 'no_profile', 'final': false})!;
      expect(r.isFinal, isFalse);
    });

    test('an API without referral support says nothing', () {
      expect(SyncReferral.fromJson(null), isNull);
    });
  });

  group('ReferralSummary.canClaim', () {
    test('follows the server once it reports a claim window', () {
      expect(ReferralSummary.fromJson({'claim': {'eligible': false}}).canClaim, isFalse);
      expect(ReferralSummary.fromJson({'claim': {'eligible': true}}).canClaim, isTrue);
    });

    test('an older API falls back to "not referred yet"', () {
      expect(ReferralSummary.fromJson({}).canClaim, isTrue);
      expect(ReferralSummary.fromJson({'referred_by': 'u1'}).canClaim, isFalse);
    });
  });
}
