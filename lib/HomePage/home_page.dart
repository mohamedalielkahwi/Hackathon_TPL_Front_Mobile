import 'package:flutter/material.dart';
import 'package:vita_embryo/utils/tokenprovider.dart';
import 'package:vita_embryo/utils/tokenprovider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<void> logOut() async {
    final tokenProvider = context.read<AccessTokenProvider>();
    await tokenProvider.clearTokens();
    if (mounted) {
      Navigator.pushReplacementNamed(context, "/Login");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Color(0xFF5790D7),
        title: Text(
          "Hello",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: logOut,
            icon: Icon(Icons.exit_to_app, color: Colors.white),
          ),
        ],
      ),
      body: Container(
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
        child: Center(child: Text("hello")),
      ),
    );
  }
}
