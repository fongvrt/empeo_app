class TeamMember {
  final String id;
  final String displayName;
  final String role;
  final String? avatarUrl; 
  final int avatarColor;
  final String initials;

  const TeamMember({
    required this.id,
    required this.displayName,
    required this.role,
    this.avatarUrl,
    required this.avatarColor,
    required this.initials,
  });
}