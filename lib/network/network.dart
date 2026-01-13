import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tracking_system/helper/UserData.dart';

class Network {
  // server ip

  // final String _url = 'http://172.16.18.109:8000/api/';
  // final String _site_url = 'http://54.169.168.202:8000';
  final String _url = 'http://54.169.168.202:8000/api/';
  final String _site_url = 'http://54.169.168.202:8000';

  var token;
  getSiteUrl() {
    return _site_url;
  }

  _getToken() async {
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    token = localStorage.getString('token');
  }

  postData(data, apiUrl) async {
    UserData.isLoading = true;
    Uri fullUrl = Uri.parse(_url + apiUrl);
    await _getToken();
    var res = await http.post(
      fullUrl,
      body: jsonEncode(data),
      headers: _setHeaders(),
    );
    UserData.isLoading = false;
    return res;
  }

  postDataOpen(data, apiUrl) async {
    UserData.isLoading = true;
    Uri fullUrl = Uri.parse(_url + apiUrl);
    var res = await http.post(
      fullUrl,
      body: jsonEncode(data),
      headers: _setHeadersOpen(),
    );
    UserData.isLoading = false;
    return res;
  }

  getData(apiUrl) async {
    UserData.isLoading = true;
    Uri fullUrl = Uri.parse(_url + apiUrl);
    await _getToken();
    var res = await http.get(fullUrl, headers: _setHeaders());
    UserData.isLoading = false;
    return res;
  }

  getDataOpen(apiUrl) async {
    UserData.isLoading = true;
    Uri fullUrl = Uri.parse(_url + apiUrl);
    var res = await http.get(fullUrl);
    UserData.isLoading = false;
    return res;
  }

  _setHeaders() => {
        'Content-type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token'
      };
  _setHeadersOpen() => {
        'Content-type': 'application/json',
        'Accept': 'application/json',
      };
}
