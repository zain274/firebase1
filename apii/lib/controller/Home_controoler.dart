import 'dart:convert';

import 'package:http/http.dart' as http;

getuser() async {
  var link = "https://jsonplaceholder.typicode.com/users";
  var abc = Uri.parse(link);
  var response = await http.get(abc);
  var responsedata = jsonDecode(response.body);
  return responsedata;
}
