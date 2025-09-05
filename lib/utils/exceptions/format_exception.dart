
class XFormatException implements Exception {
  final String message;
  XFormatException([this.message = "An expected format error occured, please check your input"]);

  factory XFormatException.fromMessage(String message){
    return XFormatException(message);
  }

  String get formatedMessage => message;

  factory XFormatException.fromCode(String code){
    switch(code){
      case 'invalid-email-format':
      return XFormatException('The email address format is invalid. Please enter a valid email. ');
      case 'invalid-phone-number-format':
      return XFormatException('The provided phone number format is invalid. Please enter a valid number. ');
      case 'invalid-date-format':
      return XFormatException('The date format is invalid. Please enter a valid date.');
      case 'invalid-url-format':
      return XFormatException('The URL format is invalid. Please enter a valid URL.');
      case 'invalid-credit-card-format':
      return XFormatException('The credit card format is invalid. Please enter a valid credit card number. ');
      case 'invalid-numeric-format':
      return XFormatException('The input should be a valid numeric format.');
      default:
        return XFormatException();
    }
  }
}