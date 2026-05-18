class User {
  final String id;
  final String email;
  final String displayName;
  final String? avatarUrl;     
  final String companyCode;    

  const User({
    required this.id,
    required this.email,
    required this.displayName,
    this.avatarUrl,
    required this.companyCode,
  });
}