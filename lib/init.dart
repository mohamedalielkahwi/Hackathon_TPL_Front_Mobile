import 'package:flutter/material.dart';
import 'package:vita_embryo/HomePage/home_page.dart';
import 'package:vita_embryo/Login/View/login.dart';
import 'package:vita_embryo/utils/tokenprovider.dart';

class Init extends StatefulWidget {
  const Init({super.key});

  @override
  State<Init> createState() => _InitState();
}

class _InitState extends State<Init> {
  String? accesToken;
  @override
  void initState() {
    super.initState();
    _checkToken();
  }

  Future<void> _checkToken() async {
    accesToken = await AccessTokenProvider.getToken();
    print("this is the token $accesToken");
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => accesToken == null ? Login()  : HomePage(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
