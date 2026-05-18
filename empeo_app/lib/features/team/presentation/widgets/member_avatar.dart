import 'package:flutter/material.dart';
import 'package:empeo_app/features/team/domain/entities/team_member.dart';

class MemberAvatar extends StatelessWidget {
  final TeamMember member;
  final double size;
  final double fontSize;

  const MemberAvatar({
    super.key,
    required this.member,
    this.size = 44,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    if (member.avatarUrl != null) {
      return CircleAvatar(
        radius: size / 2,
        backgroundImage: NetworkImage(member.avatarUrl!),
      );
    }

    return CircleAvatar(
      radius: size / 2,
      backgroundColor: Color(member.avatarColor),
      child: Text(
        member.initials,
        style: TextStyle(
          color: Colors.white,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}