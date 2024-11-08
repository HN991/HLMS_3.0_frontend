class TokenModel {
  String token;
  String privatetoken;
  String getstreamToken;
  String departmentId;

  TokenModel(
    this.token,
    this.privatetoken,
    this.getstreamToken,
    this.departmentId,
  );

  TokenModel.fromJSon(Map<String, dynamic> json)
      : token = json['token'] as String,
        privatetoken = json['privatetoken'] as String,
        getstreamToken = (json['getstreamtoken'] as String?) ?? '',
        departmentId = json['departmentid'] as String;

  Map<String, dynamic> toJson() => {
        'token': token,
        'privatetoken': privatetoken,
        'getstreamtoken': getstreamToken,
        'departmentid': departmentId,
      };

//ex for adding anothr constructor
//  SessionModel.withToken(this.token) : privatetoken = '';
}
