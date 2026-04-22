import 'parents/model.dart';

class Midtrans extends Model {
  String token;
  String redirect_url;

  Midtrans({this.token, this.redirect_url});

  Midtrans.fromJson(Map<String, dynamic> json) {
    token = stringFromJson(json, "token");
    redirect_url = stringFromJson(json, "redirect_url");
  }

  @override
  Map<String, dynamic> toJson() {
    // TODO: implement toJson
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['token'] = this.token;
    data['redirect_url'] = this.redirect_url;
    return data;
  }

}