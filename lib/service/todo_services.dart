import 'dart:convert';

import 'package:certenz/constants/endpoint.dart';
import 'package:certenz/model/todo.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class TodoServices {
  final _baseUrl = Endpoints.baseUrl;

  Future<TodoModel?> getTodoList() async {
    try {
      final uri = Uri.parse('$_baseUrl${Endpoints.todoEndpoint}');

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final decode = jsonDecode(response.body);
        final todo = decode['data'];
        debugPrint('$decode');
        return TodoModel.fromJson(todo);
      } else {
        return null;
      }
    } catch (e) {
      debugPrint('e');
    }
  }
}
