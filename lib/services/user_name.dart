import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

/// Helper widget + utility for displaying the current user's name
class UserName {
  /// Get the current user's name quickly (returns displayName or 'User')
  static String get current {
    final user = FirebaseAuth.instance.currentUser;
    return user?.displayName ?? 'User';
  }

  /// Get the first word of the user's name (e.g. "Aditya Singh" → "Aditya")
  static String get firstName {
    final name = current;
    return name.split(' ').first;
  }

  /// Stream the user's name from Firestore (for live updates after edit)
  static Stream<String> streamName() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return Stream.value('User');
    return FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .snapshots()
        .map((snap) {
      final data = snap.data();
      if (data == null) return user.displayName ?? 'User';
      return (data['fullName'] ?? user.displayName ?? 'User').toString();
    });
  }
}

/// Reactive widget that shows the current user's name
class UserNameText extends StatelessWidget {
  final TextStyle? style;
  final String prefix;
  final bool firstNameOnly;
  final int? maxLines;

  const UserNameText({
    super.key,
    this.style,
    this.prefix = '',
    this.firstNameOnly = false,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<String>(
      stream: UserName.streamName(),
      initialData: UserName.current,
      builder: (ctx, snap) {
        var name = snap.data ?? 'User';
        if (firstNameOnly) name = name.split(' ').first;
        return Text(
          '$prefix$name',
          style: style,
          maxLines: maxLines,
          overflow: maxLines != null ? TextOverflow.ellipsis : null,
        );
      },
    );
  }
}
