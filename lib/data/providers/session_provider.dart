import 'package:hslms/common/config/app_packages.dart'
    show SharedPreferences, SiteInfoModel, TokenModel;

class SessionProvider {
  static storeSession(
      TokenModel tokenModel, SiteInfoModel siteInfoModel) async {
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString('token', tokenModel.token);
    await sharedPreferences.setString('privatetoken', tokenModel.privatetoken);
    await sharedPreferences.setInt('userid', siteInfoModel.userId);
    await sharedPreferences.setString('sitename', siteInfoModel.sitename);
    await sharedPreferences.setString('username', siteInfoModel.username);
    await sharedPreferences.setString('firstname', siteInfoModel.firstname);
    await sharedPreferences.setString('lastname', siteInfoModel.lastname);
    await sharedPreferences.setString('fullname', siteInfoModel.fullname);
    await sharedPreferences.setString('lang', siteInfoModel.lang);
    await sharedPreferences.setString('siteurl', siteInfoModel.siteUrl);
    await sharedPreferences.setInt('companyid', siteInfoModel.companyId);
    await sharedPreferences.setString(
        'userpictureurl', siteInfoModel.userPictureUrl);
    await sharedPreferences.setString(
        'getstreamtoken', tokenModel.getstreamToken);
    await sharedPreferences.setString('departmentid', tokenModel.departmentId);
  }

  invalidateSession() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.clear();
  }

  static Future<String> getToken() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString('token').toString();
  }

  static Future<String> getuserId() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getInt('userid').toString();
  }

  static Future<String?> getFirstname() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString('firstname');
  }

  static Future<String?> getFullname() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString('fullname');
  }

  static Future<int?> getCompanyId() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getInt('companyid');
  }

  static Future<String?> getUserPictureUrl() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString('userpictureurl');
  }

  static Future<String> getGetStreamToken() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString('getstreamtoken').toString();
  }

  static Future<String> getDepartmentId() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString('departmentid').toString();
  }

  static Future<bool> checkSessionAvailability() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.containsKey('token') &&
            sharedPreferences.containsKey('privatetoken')
        ? true
        : false;
  }
}
