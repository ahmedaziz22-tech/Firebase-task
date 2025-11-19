class Comment {
  final String id;
  final String userId;
  final String userName;
  final String commentText;
  final DateTime createdAt;

  Comment({
    required this.id,
    required this.userId,
    required this.userName,
    required this.commentText,
    required this.createdAt,
  });

  factory Comment.fromRealtimeDatabase(String id, Map<dynamic, dynamic> data) {
    return Comment(
      id: id,
      userId: data['userId']?.toString() ?? '',
      userName: data['userName']?.toString() ?? 'Anonymous',
      commentText: data['commentText']?.toString() ?? '',
      createdAt: data['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch((data['createdAt'] as num).toInt())
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'userName': userName,
      'commentText': commentText,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }
}
