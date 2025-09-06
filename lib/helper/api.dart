import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class Api {
  final Dio _dio = Dio();

  // Get request method
  Future<dynamic> get({required String url, @required String? token}) async {
    Map<String, dynamic> headers = {
      'Content-Type': 'application/x-www-form-urlencoded',
      'Accept': 'application/json',
    };
    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    // Fetching data from the API
    Response response = await _dio.get(url,options: Options(headers: headers));
    // Check if the response is successful
    if (response.statusCode == 200) {
      // Get the data from the response and decode it to JSON
      return response.data; // List<dynamic> or Map<String, dynamic>, so it's a dynamic type
    } else {
      // If the response is not successful, throw an exception
      throw Exception(
        'Failed to load data due to status code: ${response.statusCode}',
      );
    }
  }

  // Post request method
  Future<dynamic> post({
    required String url,
    @required dynamic body,
    @required String? token,
  }) async {
    Map<String, dynamic> headers = {
      'Content-Type': 'application/x-www-form-urlencoded',
      'Accept': 'application/json',
    };
    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    // Post request to the API
    Response response = await _dio.post(
      url,
      data: body,
      options: Options(headers: headers),
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> data = response.data;
      return data;
    } else {
      throw Exception(
        'Failed to post data due to status code: ${response.statusCode} with body ${jsonDecode(response.data)}',
      );
    }
  }

 Future<dynamic> put({
    required String url,
    @required dynamic body,
    @required String? token,
  }) async {
    Map<String, dynamic> headers = {
      'Content-Type': 'application/x-www-form-urlencoded',
      'Accept': 'application/json',
    };
    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    // Post request to the API
    Response response = await _dio.put(
      url,
      data: body,
      options: Options(headers: headers),
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> data = response.data;
      return data;
    } else {
      throw Exception(
        'Failed to update data due to status code: ${response.statusCode} with body ${response.data}',
      );
    }
  }

}
