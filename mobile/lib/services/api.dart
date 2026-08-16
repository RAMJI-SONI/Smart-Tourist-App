import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';

class ApiService {
  // Android emulator -> 10.0.2.2. Physical phone -> replace with your PC LAN IP.
  static const baseUrl = 'http://10.0.2.2:4000';
  Future<String?> _token() async => (await SharedPreferences.getInstance()).getString('token');
  Future<Map<String,String>> _headers() async => {'Content-Type':'application/json','Authorization':'Bearer ${await _token() ?? ''}'};
  Future<Tourist> register(String name,String phone,String emergency,String nationality) async {
    final r=await http.post(Uri.parse('$baseUrl/api/auth/register'),headers:{'Content-Type':'application/json'},body:jsonEncode({'name':name,'phone':phone,'emergencyContact':emergency,'nationality':nationality}));
    if(r.statusCode>=300) throw Exception(jsonDecode(r.body)['message']??'Registration failed');
    final j=jsonDecode(r.body); final p=await SharedPreferences.getInstance(); await p.setString('token',j['token']); await p.setString('touristId',j['tourist']['id']); return Tourist.fromJson(j['tourist']);
  }
  Future<Tourist> login(String id) async {
    final r=await http.post(Uri.parse('$baseUrl/api/auth/login'),headers:{'Content-Type':'application/json'},body:jsonEncode({'touristId':id}));
    if(r.statusCode>=300) throw Exception(jsonDecode(r.body)['message']??'Login failed'); final j=jsonDecode(r.body); final p=await SharedPreferences.getInstance(); await p.setString('token',j['token']); await p.setString('touristId',j['tourist']['id']); return Tourist.fromJson(j['tourist']);
  }
  Future<Map<String,dynamic>> me() async { final r=await http.get(Uri.parse('$baseUrl/api/me'),headers:await _headers()); if(r.statusCode>=300) throw Exception('Session expired'); return jsonDecode(r.body); }
  Future<LocationPoint> sendLocation(double lat,double lng,double accuracy,double speed) async { final r=await http.post(Uri.parse('$baseUrl/api/location'),headers:await _headers(),body:jsonEncode({'latitude':lat,'longitude':lng,'accuracy':accuracy,'speed':speed})); if(r.statusCode>=300) throw Exception(jsonDecode(r.body)['message']??'Location update failed'); return LocationPoint.fromJson(jsonDecode(r.body)['location']); }
  Future<Map<String,dynamic>> panic() async { final r=await http.post(Uri.parse('$baseUrl/api/incidents/panic'),headers:await _headers()); if(r.statusCode>=300) throw Exception(jsonDecode(r.body)['message']??'Panic failed'); return jsonDecode(r.body); }
  Future<List<dynamic>> incidents() async { final r=await http.get(Uri.parse('$baseUrl/api/incidents'),headers:await _headers()); if(r.statusCode>=300) throw Exception('Unable to load incidents'); return jsonDecode(r.body)['incidents']; }
  Future<void> logout() async { final p=await SharedPreferences.getInstance(); await p.remove('token'); await p.remove('touristId'); }
}
