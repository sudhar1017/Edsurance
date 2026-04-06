class MeetingListModel {
  final String meetingTitle;
  final String meetingUrl;
  final String meetingHost;
  final String meetingDate;
  final String meetingTime;

  MeetingListModel({
    required this.meetingTitle,
    required this.meetingUrl,
    required this.meetingHost,
    required this.meetingDate,
    required this.meetingTime,
  });

  factory MeetingListModel.fromJson(Map<String, dynamic> json) {
    return MeetingListModel(
      meetingTitle: json['meeting_title'],
      meetingUrl: json['meeting_link'],
      meetingHost: json['meeting_host']??'N/A',
      meetingDate: json['meeting_date'],
      meetingTime: json['meeting_time'],
    );
  }
}
