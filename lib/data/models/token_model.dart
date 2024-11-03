class TokenModel {
  String token;
  String privateToken;
  String getstreamToken;
  String departmentId;

  TokenModel(
    this.token,
    this.privateToken,
    this.getstreamToken,
    this.departmentId,
  );

  TokenModel.fromJSon(Map<String, dynamic> json)
      : token = json['token'] as String,
        privateToken = json['privatetoken'] as String,
        getstreamToken = (json['getstreamtoken'] as String?) ?? '',
        departmentId = json['departmentid'] as String;

  Map<String, dynamic> toJson() => {
        'token': token,
        'privatetoken': privateToken,
        'getstreamtoken': getstreamToken,
        'departmentid': departmentId,
      };

//ex for adding anothr constructor
//  SessionModel.withToken(this.token) : privatetoken = '';
}
