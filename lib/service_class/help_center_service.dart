import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_endpoints.dart';
import '../model_class/ticket_track_model.dart';
import '../shared_preference/shared_preference.dart';

class HelpCentreService {
  static Future<bool> postTickets(
    String name,
    String email,
    String? number,
    String subject,
    String description,
    String page,
  ) async {
    try {
      final token = await UserPreferences.getToken();
      final response = await http.post(
        Uri.parse(
          page == 'help'
              ? ApiEndPoints.helpCentreUrl
              : ApiEndPoints.mentorSupportUrl,
        ),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(
          page == 'help'
              ? {
                "name": name,
                "email": email,
                "subject": subject,
                "description": description,
              }
              : {
                "name": name,
                "email": email,
                "alternate_number": number,
                "subject": subject,
                "description": description,
              },
        ),
      );
      print(response.statusCode);
      print(response.body);
      final responseData = jsonDecode(response.body);
      if (response.statusCode == 200 && responseData['status']) {
        return responseData['status'];
      }
      else if(! responseData['status']){
        return responseData['status'];
      }
      else {
        throw (response.statusCode);
      }
    } catch (e) {
      throw (e);
    }
  }

  static Future<List<TicketTrack>> ticketTracking(String email, page) async {
    try {
      final token = await UserPreferences.getToken();
      final response = await http.post(
        Uri.parse(
          page == 'help'
              ? ApiEndPoints.helpTicketUrl
              : ApiEndPoints.mentorTicketUrl,
        ),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({"email": email}),
      );
      print(response.body);
      if (response.statusCode == 200) {
        Map<String, dynamic> responseData = jsonDecode(response.body);

        if (responseData['status']) {
          if (responseData.containsKey('data')) {
            List<dynamic> data = responseData['data'];
            List<TicketTrack> ticketData =
                data.map((ticket) => TicketTrack.fromJson(ticket)).toList();

            print('$ticketData............................ticket');

            return ticketData;
          }
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception(e);
    }
  }
}
