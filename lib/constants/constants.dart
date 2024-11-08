import 'package:flutter/material.dart';
import 'package:flutter_boilerplate/constants/api.dart';
import 'package:flutter_boilerplate/constants/insets.dart';

final Constants $constants = Constants();

@immutable
class Constants {
  Constants._privateConstructor();
  static final Constants _instance = Constants._privateConstructor();

  factory Constants() {
    return _instance;
  }

  late final api = API();

  late final insets = Insets();
}
