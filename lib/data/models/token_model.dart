class TokenModel {
  final String token;
  final String privatetoken;

  TokenModel(
    this.token,
    this.privatetoken,
  );

//ex for adding anothr constructor
  TokenModel.withToken(this.token) : privatetoken = '';
}
