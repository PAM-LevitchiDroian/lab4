import 'dart:convert';
import 'package:flutter/services.dart';

abstract class LocalDataSource {
  Future<Map<String, dynamic>> getFeedData();
  Future<Map<String, dynamic>> getDoctorDetailsData();
}

class LocalDataSourceImpl implements LocalDataSource {
  @override
  Future<Map<String, dynamic>> getFeedData() async {
    try {
      final String response = await rootBundle.loadString('assets/data/medicine_feed.json');
      final data = json.decode(response);
      return data['medicineFeed'];
    } catch (e) {
      throw Exception('JSON Load Error: $e');
    }
  }

  @override
  Future<Map<String, dynamic>> getDoctorDetailsData() async {
    try {
      final String response = await rootBundle.loadString('assets/data/medicine_feed.json');
      final data = json.decode(response);
      return data['doctorDetails'];
    } catch (e) {
      throw Exception('JSON Load Error: $e');
    }
  }
}