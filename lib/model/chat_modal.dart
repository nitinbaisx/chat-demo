class ChatMessage {
  String text;
  String messageType;
  String timeStamp;
  bool isSent;
  String? imagePath;

  ChatMessage({
    required this.text,
    required this.messageType,
    required this.timeStamp,
    required this.isSent,
    this.imagePath,
  });

  Map<String, dynamic> toMap() => {
        'text': text,
        'messageType': messageType,
        'timestamp': timeStamp,
        'isSent': isSent ? 1 : 0,
        'imagePath': imagePath ?? '',
      };
  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      text: map['text'] as String? ?? '',
      messageType: map['messageType'] as String? ?? '',
      timeStamp: map['timestamp'] as String? ?? '',
      isSent: map['isSent'] == 1,
      imagePath: map['imagePath'] as String?,
    );
  }
}
