class TicketTrack {
  final String ticket_id;
  final String description;
  final String subject;
  final String date;
  final String notes;
  final String status;

  TicketTrack({
    required this.ticket_id,
    required this.description,
    required this.subject,
    required this.date,
    required this.notes,
    required this.status,
  });

  factory TicketTrack.fromJson(Map<String, dynamic> json) {
    return TicketTrack(
      ticket_id: json['ticket_id'],
      description: json['description'],
      subject: json['subject'],
      date: json['date'],
      notes: json['notes']??'N/A',
      status: json['status'],
    );
  }
}
