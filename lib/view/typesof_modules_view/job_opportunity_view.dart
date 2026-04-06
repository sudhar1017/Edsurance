import 'package:edsurance_app/controller/alert_controller.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../core/utils/network_handler.dart';
import '../../theme_colors/colors.dart';

import '../../widgets/network_lottie.dart';

class JobOpportunity extends StatefulWidget {
  final String name;
  final String type;
  final String page;

  const JobOpportunity({
    super.key,
    required this.name,
    required this.type,
    required this.page,
  });

  @override
  State<JobOpportunity> createState() => _JobOpportunityState();
}

class _JobOpportunityState extends State<JobOpportunity> {
  final NetworkHandler _networkHandler = NetworkHandler();
  bool _hasFetchedData = false;
  bool _isConnected = true;
  bool _isLoading = true;
  String formatDate(String dateStr) {
    DateTime? date;

    try {
      date = DateTime.parse(dateStr);
    } catch (_) {
      try {
        date = DateFormat('dd/MM/yyyy').parse(dateStr);
      } catch (_) {
        return 'Invalid date';
      }
    }

    return DateFormat('MMM dd, yyyy').format(date);
  }

  @override
  void initState() {
    _initConnectivity();
    super.initState();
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
    final controller = context.read<AlertController>();
    controller.clear();
    await controller.fetchAlertList(widget.name, widget.type);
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
    final alertModule = context.watch<AlertController>();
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
                    : alertModule.isAlert
                    ? ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: alertModule.alert.length,
                      itemBuilder: (context, index) {
                        final jobs = alertModule.alert[index];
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
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 20.0,
                                          ),
                                          child: Text(
                                            jobs.jobTitle,
                                            style: TextStyle(
                                              fontWeight: FontWeight.w800,
                                              fontSize: 16,
                                              color: Themes.themeColor,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Text(
                                          'Registration End date: ${formatDate(jobs.jobEndDate)}',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 12,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  /// Right Column
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        formatDate(jobs.jobStartDate),
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      const Icon(
                                        Icons.calendar_today,
                                        size: 24,
                                      ),
                                      const SizedBox(height: 10),
                                      ElevatedButton(
                                        onPressed: () async {
                                          final url = jobs.jobUrl;
                                          if (await canLaunchUrlString(url)) {
                                            if (jobs.jobTitle.contains('/')) {
                                              final title = jobs.jobTitle.split(
                                                ' ',
                                              );
                                              context.push(
                                                '/webView/${title[0]}/${widget.page}?url=$url',
                                              );
                                            } else {
                                              context.push(
                                                '/webView/${jobs.jobTitle}/${widget.page}?url=$url',
                                              );
                                            }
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
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                        ),
                                        child: const Text(
                                          "Apply Now",
                                          style: TextStyle(
                                            fontSize: 12,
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
                    : Center(child: Text('No Alerts available...')))
                : NetworkError(),
      ),
    );
  }
}
