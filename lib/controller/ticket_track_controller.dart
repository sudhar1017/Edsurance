import 'package:flutter/material.dart';

import '../model_class/ticket_track_model.dart';
import '../service_class/help_center_service.dart';

class TicketTrackController extends ChangeNotifier {
  List<TicketTrack> _ticketTracks = [];
  bool _isTicket = false;
  List<TicketTrack> get ticketTracks => _ticketTracks;
  bool get isTicket => _isTicket;

  Future<void> fetchTicketTracks(String email, page) async {
    try {
      final ticketTracks = await HelpCentreService.ticketTracking(email, page);

      if (ticketTracks.isNotEmpty) {
        print('$_ticketTracks.............notempty');
        ticketTracks.sort((a, b) {
          // Split "24-07-25 1:32PM" into [date, time]
          final aParts = a.date.split(' ');
          final bParts = b.date.split(' ');

          final aDateParts = aParts[0].split('-'); // [24, 07, 25]
          final bDateParts = bParts[0].split('-'); // [24, 07, 25]

          final aDate = DateTime(
            int.parse('20${aDateParts[2]}'), // Convert 25 → 2025
            int.parse(aDateParts[1]),
            int.parse(aDateParts[0]),
          );

          final bDate = DateTime(
            int.parse('20${bDateParts[2]}'),
            int.parse(bDateParts[1]),
            int.parse(bDateParts[0]),
          );

          return bDate.compareTo(aDate); // Descending order
        });

        _ticketTracks = ticketTracks;
        print(ticketTracks[0].status);
        notifyListeners();
      } else {
        _isTicket = true;
        notifyListeners();
      }
    } catch (e) {
      print(_ticketTracks);
      print('Error fetching ticket tracks: $e');
    }
  }

  void clear() {
    _ticketTracks = [];
    _isTicket = false;
    notifyListeners();
  }
}
