class ErrorCodeManager {
  static String authErrorDecoder(String errorcode) {
    return errorcode == 'auth_ldap_noconnect_all' || errorcode == 'invalidlogin'
        ? 'Invalid login, please try again'
        : 'please try again later';
  }
}
