import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:knowevent/models/event_model.dart';
import 'package:knowevent/models/participant_model.dart';
import 'package:knowevent/models/session_detail_model.dart';
import 'package:knowevent/models/session_model.dart';

class EventRepository {
  // final String _baseUrl = 'http://localhost:8080';
  //final String _baseUrl = 'https://buffer-wishes-seekers-touch.trycloudflare.com';
  final String _baseUrl = 'https://verde-eur-reviewed-hear.trycloudflare.com';

  Future<List<Event>> getEvents() async {
    final response = await http.get(Uri.parse('$_baseUrl/events'));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => Event.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load events');
    }
  }

  Future<Event> getEvent(int eventId) async {
    final response = await http.get(Uri.parse('$_baseUrl/events/$eventId'));

    if (response.statusCode == 200) {
      return Event.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load event');
    }
  }

  Future<List<Session>> getEventSessions(int eventId) async {
    final response = await http.get(Uri.parse('$_baseUrl/events/sessions/$eventId'));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => Session.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load sessions');
    }
  }

  Future<List<Participant>> getEventParticipants(int eventId) async {
    final response = await http.get(Uri.parse('$_baseUrl/events/participants/$eventId'));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => Participant.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load participants');
    }
  }

  Future<SessionDetail> getSessionDetails(int sessionId) async {
    final response = await http.get(Uri.parse('$_baseUrl/sessions/$sessionId'));

    if (response.statusCode == 200) {
      return SessionDetail.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load session details');
    }
  }

  Future<List<Participant>> getSessionParticipants(int sessionId) async {
    final response = await http.get(Uri.parse('$_baseUrl/sessions/participants/$sessionId'));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => Participant.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load session participants');
    }
  }
}
