import 'package:flutter/material.dart';
import 'package:vita_embryo/init.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Init(),
    ),
  );
}
