import 'package:edsurance_app/controller/ticket_track_controller.dart';
import 'package:flutter/material.dart';
import 'package:girix_code_gauge/girix_code_gauge.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../theme_colors/colors.dart';

class SupportTicketTrack extends StatefulWidget {
  final String email;
  const SupportTicketTrack({super.key, required this.email});

  @override
  State<SupportTicketTrack> createState() => _SupportTicketTrackState();
}

class _SupportTicketTrackState extends State<SupportTicketTrack> {
  double status(String data) {
    switch (data) {
      case 'Contacted':
        return 50;
      case 'Closed':
        return 100;
      default:
        return 0;
    }
  }

  Color activeColor(String data) {
    switch (data) {
      case 'Contacted':
        return Color(0xFFFDD017);
      case 'Closed':
        return Colors.green;
      default:
        return Themes.themeColor;
    }
  }

  @override
  void initState() {
    context.read<TicketTrackController>().clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TicketTrackController>().fetchTicketTracks(
        widget.email,
        'support',
      );
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    const TextStyle textStyle = TextStyle(fontSize: 12, color: Colors.black);
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final ticket = context.watch<TicketTrackController>();
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(onPressed: () => context.pop()),
          title: const Text('Support Track Ticket'),
        ),
        body:
            ticket.ticketTracks.isNotEmpty
                ? SingleChildScrollView(
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: ticket.ticketTracks.length,
                    itemBuilder: (context, index) {
                      final data = ticket.ticketTracks[index];
                      return Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.05,
                          vertical: height * 0.02,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (0 == index)
                              Text(
                                'Details',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                            Padding(
                              padding: EdgeInsets.only(
                                top: 0 == index ? height * 0.01 : 0,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: width * 0.2,
                                    child: Text(
                                      'Ticked_Id',
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  ),
                                  Expanded(child: Text(':  ${data.ticket_id}')),
                                ],
                              ),
                            ),

                            Padding(
                              padding: EdgeInsets.only(top: height * 0.01),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: width * 0.2,
                                    child: Text(
                                      'Request',
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(':  ${data.description}'),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: height * 0.01),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: width * 0.2,
                                    child: Text(
                                      'Subject',
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  ),
                                  Expanded(child: Text(':  ${data.subject}')),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: height * 0.01),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: width * 0.2,
                                    child: Text(
                                      'Notes',
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  ),
                                  Text(':  '),
                                  Expanded(child: Text('${data.notes}')),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: height * 0.01),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: width * 0.2,
                                    child: Text(
                                      'Date',
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  ),
                                  Expanded(child: Text(':  ${data.date}')),
                                ],
                              ),
                            ),

                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: width * 0.05,
                              ),
                              child: SizedBox(
                                width: width * 0.8,
                                child: GxStepperLinearGauge(
                                  style: ProgressLinearStyle(
                                    color: activeColor(data.status),
                                    thickness: 4,
                                  ),
                                  value: GaugeValue(
                                    value: status(data.status),
                                    min: 0,
                                    max: 100,
                                  ),
                                  stepperPointers: [
                                    StepperPointer(
                                      label: GaugeLabel(
                                        label: 'Open',
                                        style: textStyle,
                                      ),
                                    ),
                                    StepperPointer(
                                      label: GaugeLabel(
                                        label: 'Contacted',
                                        style: textStyle,
                                      ),
                                    ),
                                    StepperPointer(
                                      label: GaugeLabel(
                                        label: 'Closed',
                                        style: textStyle,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (ticket.ticketTracks.length - 1 != index)
                              Padding(
                                padding: EdgeInsets.only(top: height * 0.04),
                                child: Divider(
                                  height: 0.3,
                                  color: Colors.black38,
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                )
                : ticket.isTicket
                ? Center(child: Text('No Tickets...'))
                : Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
