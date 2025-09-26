import 'dart:convert';

import 'package:flutter_super_hero_app/data/models/superhero_response.dart';
import 'package:http/http.dart' as http;

class Repositorio {

  Future<SuperheroResponse?> fetchSuperheroinfo (String name) async {
    final response  = await http.get(Uri.parse(
      "https://superheroapi.com/api/b91494d34252f212c80d99a7d3e757e1/search/$name"
      ));

    if(response.statusCode == 200) {
      var decodedJson = jsonDecode(response.body);
      SuperheroResponse superheroResponse = SuperheroResponse.fromJson(decodedJson);
      return superheroResponse;

    } else {
      return null;
    }
  }
}