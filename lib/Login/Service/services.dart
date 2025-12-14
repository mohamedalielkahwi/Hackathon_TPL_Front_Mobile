import 'package:vita_embryo/API/endpoint.dart';
import 'package:vita_embryo/API/httpclient.dart';

class LoginServices {
  String? login;
  final HttpClient api;
  LoginServices():api =HttpClient();
  Future<dynamic> getToken(String email,String password) async {
    try{
      String endpoint = EndPoint.login;
      // print('endpoint $endpoint');
      // print("---------------------startting login ---------------------");
      var reponse = await api.post(endpoint,body:{"usernameEmail": email,"plainPassword":password});
      // print('response from api ${reponse}');
      return reponse;
    }catch(e){
      print(e);
    }
  }
}