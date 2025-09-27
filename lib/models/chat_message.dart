class ChatMessage {
  final String message;
  final bool isSender;
  final DateTime time;
  final String? filePath; // Local file path (optional)
  final bool isFile; // true if file

  ChatMessage({
    required this.message,
    required this.isSender,
    required this.time,
    this.filePath,
    this.isFile = false,
  });
}
