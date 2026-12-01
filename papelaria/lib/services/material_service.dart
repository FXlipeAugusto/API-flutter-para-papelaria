import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;

class MaterialService {
  // Emulador Android: 10.0.2.2 | iOS / web / desktop: localhost
  // Dispositivo físico: troque pelo IP do computador que roda a API.
  static String get baseUrl {
    final host = (!kIsWeb && Platform.isAndroid) ? '10.0.2.2' : 'localhost';
    return 'http://$host:3000/materiais';
  }

  static const _headers = {'Content-Type': 'application/json'};

  // GET /materiais
  static Future<http.Response> listarMateriais() {
    return http.get(Uri.parse(baseUrl));
  }

  // POST /materiais
  static Future<http.Response> cadastrarMaterial(Map<String, dynamic> material) {
    return http.post(
      Uri.parse(baseUrl),
      headers: _headers,
      body: jsonEncode(material),
    );
  }

  // PUT /materiais/:id
  static Future<http.Response> atualizarMaterial(
      String id, Map<String, dynamic> material) {
    return http.put(
      Uri.parse('$baseUrl/$id'),
      headers: _headers,
      body: jsonEncode(material),
    );
  }

  // DELETE /materiais/:id
  static Future<http.Response> excluirMaterial(String id) {
    return http.delete(Uri.parse('$baseUrl/$id'));
  }
}
