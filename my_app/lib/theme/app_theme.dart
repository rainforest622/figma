import 'package:flutter/material.dart';

class AppColors {
  // 紫色系
  static const purple900 = Color(0xFF581C87);
  static const purple800 = Color(0xFF6B21A8);
  static const purple700 = Color(0xFF7E22CE);
  static const purple600 = Color(0xFF9333EA);
  static const purple500 = Color(0xFFA855F7);
  
  // 粉色系
  static const pink800 = Color(0xFF9F1239);
  static const pink500 = Color(0xFFEC4899);
  static const pink400 = Color(0xFFF472B6);
  static const pink300 = Color(0xFFF9A8D4);
  static const pink200 = Color(0xFFFBCFE8);
  
  // 橙色系
  static const orange700 = Color(0xFFC2410C);
  static const orange500 = Color(0xFFF97316);
  static const orange400 = Color(0xFFFB923C);
  static const orange300 = Color(0xFFFDBA74);
  
  // 黄色系
  static const yellow400 = Color(0xFFFACC15);
  static const yellow300 = Color(0xFFFDE047);
  static const yellow200 = Color(0xFFFEF08A);
  
  // 青色系
  static const cyan400 = Color(0xFF22D3EE);
  static const cyan300 = Color(0xFF67E8F9);
  
  // 绿色系
  static const green400 = Color(0xFF4ADE80);
  
  // 渐变色
  static const backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [purple900, pink800, orange700],
  );
}
