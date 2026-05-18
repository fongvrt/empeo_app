import '../entities/team_member.dart';

abstract class ITeamRepo {
  Future<List<TeamMember>> getTeamMembers();
  Future<List<TeamMember>> searchMembers(String query);
  Future<List<TeamMember>> getRecentSearches();
  Future<void> saveRecentSearch(TeamMember member);
}