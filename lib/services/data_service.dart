import 'dart:convert';
import 'package:flutter/services.dart';

class DataService {
  static Map<String, dynamic>? _cachedData;

  static Future<Map<String, dynamic>> loadData() async {
    if (_cachedData != null) return _cachedData!;
    
    final String response = await rootBundle.loadString('assets/data/medicine_feed.json');
    _cachedData = json.decode(response);
    return _cachedData!;
  }

  static Future<Map<String, dynamic>> getMedicineFeed() async {
    final data = await loadData();
    return data['medicineFeed'];
  }

  static Future<Map<String, dynamic>> getDoctorDetails() async {
    final data = await loadData();
    return data['doctorDetails'];
  }
}