import 'package:edsurance_app/controller/meeting_controller.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../core/utils/network_handler.dart';
import '../../theme_colors/colors.dart';

import '../../widgets/network_lottie.dart';

class VideoCounseling extends StatefulWidget {
  final String name;
  final String type;
  final String page;
  const VideoCounseling({
    super.key,
    required this.name,
    required this.type,
    required this.page,
  });

  @override
  State<VideoCounseling> createState() => _VideoCounselingState();
}

class _VideoCounselingState extends State<VideoCounseling> {
  final NetworkHandler _networkHandler = NetworkHandler();
  bool _hasFetchedData = false;
  bool _isConnected = true;
  bool _isLoading = true;

  String dat(String inputDate) {
    DateTime dateTime = DateTime.parse(inputDate);

    String formattedDate = DateFormat("dd-MM-yyyy").format(dateTime);
    return formattedDate;
  }

  @override
  void initState() {
    super.initState();
    _initConnectivity();
  }

  void _initConnectivity() async {
    _isConnected = await _networkHandler.checkInitialConnection();
    if (_isConnected) {
      await _fetchData();
    } else {
      setState(() {
        _isConnected = false;
      });
    }

    _networkHandler.listenToConnectivity(
      onConnected: () async {
        if (!_hasFetchedData) {
          setState(() {
            _isConnected = true;
            _isLoading = true;
          });
          await _fetchData();
        }
      },
      shouldFetch: !_hasFetchedData,
    );
  }

  Future<void> _fetchData() async {
    final controller = context.read<MeetingController>();
    await controller.fetchMeetingList(widget.name, widget.type);
    setState(() {
      _hasFetchedData = true;
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _networkHandler.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final meetingData = context.watch<MeetingController>();

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.name),
          leading: BackButton(
            onPressed: () {
              context.pop();
            },
          ),
        ),

        body:
            _isConnected
                ? (_isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : meetingData.isMeeting
                    ? ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: meetingData.meeting.length,
                      itemBuilder: (context, index) {
                        final meeting = meetingData.meeting[index];
                        return Card(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          margin: const EdgeInsets.only(bottom: 15),
                          elevation: 2,
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          meeting.meetingTitle,
                                          style: TextStyle(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 16,
                                            color: Themes.themeColor,
                                          ),
                                        ),
                                        Text(
                                          "Host Name : ${meeting.meetingHost}",
                                          style: TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16,
                                          ),
                                        ),
                                        Text(
                                          "Date : ${dat(meeting.meetingDate)}",
                                          style: TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16,
                                          ),
                                        ),
                                        Text(
                                          "Time : ${meeting.meetingTime}",
                                          style: TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const SizedBox(height: 6),
                                      const Icon(
                                        Icons.video_camera_back_rounded,
                                        size: 30,
                                      ),
                                      const SizedBox(height: 10),
                                      ElevatedButton(
                                        onPressed: () async {
                                          final url = meeting.meetingUrl;
                                          if (await canLaunchUrlString(url)) {
                                            context.push(
                                              '/webView/${meeting.meetingTitle}/${widget.page}?url=$url',
                                            );
                                          } else {
                                            if (!context.mounted) return;
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'Could not open the link',
                                                ),
                                              ),
                                            );
                                          }
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Themes.themeColor,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                          ),
                                          minimumSize: Size(
                                            width * 0.2,
                                            height * 0.04,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                        ),
                                        child: const Text(
                                          "Join",
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    )
                    : Center(child: Text('No Live Interaction available...')))
                : NetworkError(),
      ),
    );
  }
}
