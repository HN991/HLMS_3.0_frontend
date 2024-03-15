class SiteInfoModel {
  int userid;
  String sitename;
  String username;
  String firstname;
  String lastname;
  String fullname;
  String lang;
  String siteurl;

  SiteInfoModel.fromJSon(Map<String, dynamic> json)
      : userid = json['userid'],
        sitename = json['sitename'],
        username = json['username'],
        firstname = json['firstname'],
        lastname = json['lastname'],
        fullname = json['fullname'],
        lang = json['lang'],
        siteurl = json['siteurl'];

  Map<String, dynamic> toJson() => {
        'userid': userid,
        'sitename': sitename,
        'username': username,
        'firstname': firstname,
        'lastname': lastname,
        'fullname': fullname,
        'lang': lang,
        'siteurl': siteurl,
      };
}
