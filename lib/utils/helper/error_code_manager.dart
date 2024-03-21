import 'package:hslms/common/config/app_packages.dart' show AppString;

class ErrorCodeManager {
  static String authErrorDecoder(String errorcode) {
    return errorcode == 'auth_ldap_noconnect_all' || errorcode == 'invalidlogin'
        ? AppString.invalidLoginPleaseTryAgain
        : AppString.pleaseTryAgainLater;
  }
}