import 'package:flutter/material.dart';
import 'package:vita_embryo/Login/Service/services.dart';
import 'package:vita_embryo/utils/tokenprovider.dart';

class Login extends StatefulWidget {
  const Login({super.key});
  @override
  State<Login> createState() {
    return _LoginState();
  }
}

class _LoginState extends State<Login> {
  LoginServices loginServices = LoginServices();
  String email = '', password = '';
  final _key = GlobalKey<FormState>();
  void showerrur(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _check() async {
    final validator = _key.currentState!.validate();
    if (validator) {
      _key.currentState!.save();
      var response = await loginServices.getToken(email, password);
      print(response);
      if (response != null) {
        await AccessTokenProvider.saveToken(response['token']);
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        showerrur("email/user name or password is incorrect");
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("email/user name or password is incorrect")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            // color: const Color.fromARGB(255, 10, 133, 149),
            gradient: LinearGradient(
              colors: [Color(0xFF5790D7), Color(0xFFFF7F66)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "login",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Card(
                color: Color(0x00F3F6FE),
                margin: EdgeInsets.all(20),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Form(
                    key: _key,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextFormField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return;
                            }
                            return null;
                          },
                          onSaved: (newValue) => email = newValue!,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            fillColor: Colors.white,
                            label: Row(
                              children: [
                                Icon(Icons.email, color: Colors.blue),
                                SizedBox(width: 10),
                                Text(
                                  "Email or user name",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        TextFormField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return;
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            border: OutlineInputBorder(),
                            label: Row(
                              children: [
                                Icon(Icons.lock, color: Colors.blue),
                                SizedBox(width: 10),
                                Text(
                                  "Password",
                                  style: TextStyle(color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                          obscureText: true,
                          onSaved: (newValue) => password = newValue!,
                        ),
                        SizedBox(height: 25),
                        ElevatedButton(
                          onPressed: _check,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF928AAF),
                            fixedSize: Size.fromWidth(350),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Text(
                              "Login",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
