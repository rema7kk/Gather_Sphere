import 'package:get/get.dart';

class ValidatorHelper {
  static String? emptyValidator(Object? value, {String? message}) {
    String? strValue = value?.toString();
    if (strValue == null || strValue.trim().isEmpty) {
      return message?.tr ?? "Required field.".tr;
    }
    return null;
  }

  static bool isEmptyValidator(String? value) {
    return value == null || value.trim().isEmpty;
  }

  static String? emailValidator(String? value, {String? message}) {
    if (isEmptyValidator(value)) {
      return "Email cannot empty.".tr;
    }
    if (!GetUtils.isEmail(value!)) {
      return message ?? "Invalid email format.".tr;
    }
    return null;
  }

  static String? passwordValidator(String? value,
      {bool isRequired = true, int min = 6, max = 30, String? confirmPass}) {
    if (isRequired && isEmptyValidator(value)) {
      return "Password cannot empty.".tr;
    }
    if (!isEmptyValidator(value) && GetUtils.isLengthLessThan(value!, min)) {
      return "The password must be greater than $min characters.".tr;
    }
    if (!isEmptyValidator(value) && GetUtils.isLengthGreaterThan(value, max)) {
      return "Too long password.".tr;
    }
    if (confirmPass != null && value != confirmPass) {
      return "password does not match.".tr;
    }
    return null;
  }

  static String? phoneValidator(String? value, {bool isRequired = true}) {
    if (isEmptyValidator(value)) {
      return isRequired ? "Required field.".tr : null;
    }
    if (!GetUtils.hasMatch(value!, r'^\+?[0-9]*$')){
      return "The phone number must be numbers only.".tr;
    }
    // if (isRequired && )
    if (GetUtils.isLengthLessThan(value, 9)) {
      return "The phone number is too short.".tr;
    }
    if (GetUtils.isLengthGreaterThan(value, 15)) {
      return "The phone number is too long.".tr;
    }
    return null;
  }

  static String? numberValidator(String? value, 
      {int min = 1, int max = 100, String? shortMsg, String? longMsg, bool isRequired = true}) {
    if (isEmptyValidator(value)) {
      return isRequired ? "Required field.".tr : null;
    }
    if (!GetUtils.hasMatch(value!, r'[0-9]*$')){
      return "It must be numbers only.".tr;
    }
    return lengthValidator(value, min: min, max: max, longMsg: longMsg, shortMsg: shortMsg, isRequired: isRequired);
  }

  static String? lengthValidator(String? value,
      {int min = 4, int max = 250, String? shortMsg, String? longMsg, bool isRequired = true}) {
    if (isRequired && isEmptyValidator(value)) {
      return "Required field.".tr;
    }
    if (GetUtils.isLengthLessThan(value!, min)) {
      return shortMsg?.tr ?? "Too short.".tr;
    }
    if (GetUtils.isLengthGreaterThan(value, max)) {
      return longMsg?.tr ?? "Too long.".tr;
    }
    return null;
  }

  static String getNumricOnly(String value, {bool isDouble = false, bool allowDelimeter = true}){
    var numericOnlyStr = '';
    for (var i = 0; i < value.length; i++) {
      if (GetUtils.isNumericOnly(value[i]) || (isDouble && value[i] == '.') || (allowDelimeter && value[i] == ',')) {
        numericOnlyStr += value[i];
      }
    }
    return numericOnlyStr;
  }
}