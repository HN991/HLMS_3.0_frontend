class TokenModel {
  String token;
  String privatetoken;

  TokenModel(
    this.token,
    this.privatetoken,
  );

  TokenModel.fromJSon(Map<String, dynamic> json)
      : token = json['token'] as String,
        privatetoken = json['privatetoken'] as String;

  Map<String, dynamic> toJson() => {
        'token': token,
        'privatetoken': privatetoken,
      };

//ex for adding anothr constructor
//  SessionModel.withToken(this.token) : privatetoken = '';
}
