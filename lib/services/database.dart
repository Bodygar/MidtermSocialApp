import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService {
  // Reference to your "posts" collection in Firestore
  final CollectionReference posts = FirebaseFirestore.instance.collection('posts');

  // Function to add a post
  Future<void> addPost(String message) {
    return posts.add({
      'message': message,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}