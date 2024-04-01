import 'dart:html';

class SiteInfoModel {
  int userId;
  String sitename;
  String username;
  String firstname;
  String lastname;
  String fullname;
  String lang;
  String siteUrl;
  int companyId;
  String userPictureUrl;

  SiteInfoModel.fromJSon(Map<String, dynamic> json)
      : userId = json['userid'],
        sitename = json['sitename'],
        username = json['username'],
        firstname = json['firstname'],
        lastname = json['lastname'],
        fullname = json['fullname'],
        lang = json['lang'],
        siteUrl = json['siteurl'],
        companyId = json['companyid'],
        userPictureUrl = json['userpictureurl'];

  Map<String, dynamic> toJson() => {
        'userid': userId,
        'sitename': sitename,
        'username': username,
        'firstname': firstname,
        'lastname': lastname,
        'fullname': fullname,
        'lang': lang,
        'siteurl': siteUrl,
        'companyid': companyId,
        'userpictureurl': userPictureUrl
      };
}
