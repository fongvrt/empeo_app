import '../entities/team_member.dart';
import '../repositories/i_team_repo.dart';

class GetTeamMembers {
  final ITeamRepo _repo;
  GetTeamMembers(this._repo);
  
  Future<List<TeamMember>> call() => _repo.getTeamMembers();
}

class SearchMembers {
  final ITeamRepo _repo;
  SearchMembers(this._repo);
  
  Future<List<TeamMember>> call(String query) => _repo.searchMembers(query);
}

class GetRecentSearches {
  final ITeamRepo _repo;
  GetRecentSearches(this._repo);
  
  Future<List<TeamMember>> call() => _repo.getRecentSearches();
}

class SaveRecentSearch {
  final ITeamRepo _repo;
  SaveRecentSearch(this._repo);
  
  Future<void> call(TeamMember member) => _repo.saveRecentSearch(member);
}