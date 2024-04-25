class ErrorModel {
  String error;
  String errorcode;

  ErrorModel(
    this.error,
    this.errorcode,
  );

  ErrorModel.fromJSon(Map<String, dynamic> json)
      : error = json['error'] as String,
        errorcode = json['errorcode'] as String;

  Map<String, dynamic> toJson() => {
        'error': error,
        'errorcode': errorcode,
      };
}

// {
//     "error": "Web service is not available. (It doesn't exist or might be disabled.)",
//     "errorcode": "servicenotavailable",
//     "stacktrace": "* line 93 of /login/token.php: moodle_exception thrown\n",
//     "debuginfo": "\nError code: servicenotavailable",
//     "reproductionlink": "https://hslmsnew.headstartcloud.com/"
// }


// {
//     "error": "Invalid login, please try again",
//     "errorcode": "invalidlogin",
//     "stacktrace": "* line 113 of /login/token.php: moodle_exception thrown\n",
//     "debuginfo": "\nError code: invalidlogin",
//     "reproductionlink": "https://hslmsnew.headstartcloud.com/"
// }

// {
//     "error": "LDAP-module cannot connect to any servers: No LDAP Host URL, Version or User Type specified in your LDAP settings",
//     "errorcode": "auth_ldap_noconnect_all",
//     "stacktrace": "* line 1997 of /auth/ldap/auth.php: moodle_exception thrown\n* line 193 of /auth/ldap/auth.php: call to auth_plugin_ldap->ldap_connect()\n* line 4437 of /lib/moodlelib.php: call to auth_plugin_ldap->user_login()\n* line 59 of /login/token.php: call to authenticate_user_login()\n",
//     "debuginfo": "\nError code: auth_ldap_noconnect_all",
//     "reproductionlink": "https://hslmsnew.headstartcloud.com/"
// }