class BoardService {
  final String board;

  BoardService({required this.board});

  factory BoardService.fromJson(Map<String, dynamic> json) {
    return BoardService(board: json['name']);
  }
}
