import 'package:flutter_test/flutter_test.dart';
import 'package:mambandamarket/api/mobile_money.dart';

void main() {
  test('operator by Cameroonian prefix, in any format', () {
    expect(mobileMoneyOperator('677123456'), 'mtn_momo');
    expect(mobileMoneyOperator('+237 650 12 34 56'), 'mtn_momo');
    expect(mobileMoneyOperator('237681234567'), 'mtn_momo');
    expect(mobileMoneyOperator('699 12 34 56'), 'orange_money');
    expect(mobileMoneyOperator('00237655123456'), 'orange_money');
    expect(mobileMoneyOperator('686123456'), 'orange_money');
    expect(mobileMoneyOperator('685123456'), isNull);
    expect(mobileMoneyOperator('46733123450'), isNull);
    expect(mobileMoneyOperator(''), isNull);
  });
}
