String maskPhoneNumber(String phone) {
  if (phone.length <= 4) return phone;

  final visibleDigits = phone.substring(phone.length - 4);
  final maskedPart = '*' * (phone.length - 5);

  return '+$maskedPart$visibleDigits';
}

// String maskPhoneNumberKeepPlus(String phone) {
//   if (phone.length <= 5) return phone;

//   if (phone.startsWith('+')) {
//     final visibleDigits = phone.substring(phone.length - 4);
//     final maskedPart = '*' * (phone.length - 5);
//     return '+$maskedPart$visibleDigits';
//   }

//   return maskPhoneNumber(phone);
// }
