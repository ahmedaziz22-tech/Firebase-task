import 'package:cloud_firestore/cloud_firestore.dart';

class Post {
  final String id;
  final String userId;
  final String userName;
  final String content;
  final DateTime createdAt;
  final int likesCount;
  final int commentsCount;

  Post({
    required this.id,
    required this.userId,
    required this.userName,
    required this.content,
    required this.createdAt,
    required this.likesCount,
    required this.commentsCount,
  });

  factory Post.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return Post(
      id: doc.id,
      userId: data['userId'] ?? '',
      userName: data['username'] ?? 'Anonymous',
      content: data['postText'] ?? '',
      createdAt: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      likesCount: (data['likesCount'] ?? 0) is int
          ? data['likesCount']
          : (data['likesCount'] as num?)?.toInt() ?? 0,
      commentsCount: (data['commentsCount'] ?? 0) is int
          ? data['commentsCount']
          : (data['commentsCount'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'username': userName,
      'postText': content,
      'timestamp': Timestamp.fromDate(createdAt),
      'likesCount': likesCount,
      'commentsCount': commentsCount,
    };
  }
}
