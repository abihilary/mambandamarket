/// Which mobile money operator a Cameroonian number belongs to, by prefix:
/// MTN 67x, 650–654, 680–684; Orange 69x, 655–659, 686–689.
///
/// Mirrors the server (core-api lib/payment_rules.ts networkFor). The server
/// decides anyway — this only lets a screen name the right operator ("Pay with
/// Orange Money", "dial #150#") before the request goes out.
String? mobileMoneyOperator(String phone) {
  var d = phone.replaceAll(RegExp(r'[^\d]'), '');
  if (d.startsWith('00')) d = d.substring(2);
  if (d.length == 12 && d.startsWith('237')) d = d.substring(3);
  if (!RegExp(r'^6\d{8}$').hasMatch(d)) return null;
  final p2 = d.substring(0, 2);
  final p3 = int.parse(d.substring(0, 3));
  if (p2 == '67') return 'mtn_momo';
  if (p2 == '69') return 'orange_money';
  if (p3 >= 650 && p3 <= 654) return 'mtn_momo';
  if (p3 >= 655 && p3 <= 659) return 'orange_money';
  if (p3 >= 680 && p3 <= 684) return 'mtn_momo';
  if (p3 >= 686 && p3 <= 689) return 'orange_money';
  return null;
}

/// The operators that settle by a prompt on the payer's phone, polled by the app.
const mobileMoneyProviders = {'mtn_momo', 'orange_money'};
