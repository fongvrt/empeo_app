import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:empeo_app/features/team/domain/entities/team_member.dart';
import 'package:empeo_app/features/team/domain/repositories/i_team_repo.dart';
import 'package:empeo_app/features/team/domain/usecases/team_usecases.dart';
import 'package:empeo_app/mock/mock_team_repo.dart';

// ── 1. Data & Use Case Providers ─────────────────────────────────────────────
final teamRepoProvider = Provider<ITeamRepo>((ref) => MockTeamRepo());

final getTeamMembersProvider = Provider(
  (ref) => GetTeamMembers(ref.read(teamRepoProvider)),
);
final searchMembersProvider = Provider(
  (ref) => SearchMembers(ref.read(teamRepoProvider)),
);
final getRecentSearchesProvider = Provider(
  (ref) => GetRecentSearches(ref.read(teamRepoProvider)),
);
final saveRecentSearchProvider = Provider(
  (ref) => SaveRecentSearch(ref.read(teamRepoProvider)),
);

// ── 2. Team State ─────────────────────────────────────────────────────────────
class TeamState {
  final List<TeamMember> members;
  final List<TeamMember> recentSearches;
  final bool isLoading;
  final String searchQuery;

  const TeamState({
    this.members = const [],
    this.recentSearches = const [],
    this.isLoading = false,
    this.searchQuery = '',
  });

  List<TeamMember> get displayedMembers {
    if (searchQuery.isEmpty) return members;
    final q = searchQuery.toLowerCase();
    return members.where((m) =>
        m.displayName.toLowerCase().contains(q) ||
        m.role.toLowerCase().contains(q)).toList();
  }

  TeamState copyWith({
    List<TeamMember>? members,
    List<TeamMember>? recentSearches,
    bool? isLoading,
    String? searchQuery,
  }) {
    return TeamState(
      members: members ?? this.members,
      recentSearches: recentSearches ?? this.recentSearches,
      isLoading: isLoading ?? this.isLoading,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

// ── 3. Team Notifier ──────────────────────────────────────────────────────────
class TeamNotifier extends Notifier<TeamState> {
  @override
  TeamState build() {
    Future.microtask(() => loadData());
    return const TeamState(isLoading: true);
  }

  Future<void> loadData() async {
    state = state.copyWith(isLoading: true);
    final members = await ref.read(getTeamMembersProvider).call();
    final recent = await ref.read(getRecentSearchesProvider).call();
    state = state.copyWith(
      members: members,
      recentSearches: recent,
      isLoading: false,
    );
  }

  void onSearch(String query) {
    state = state.copyWith(searchQuery: query);
  }

  Future<void> onMemberTapped(TeamMember member) async {
    await ref.read(saveRecentSearchProvider).call(member);
    final recent = await ref.read(getRecentSearchesProvider).call();
    state = state.copyWith(recentSearches: recent);
  }
}

// ── 4. Global Provider ────────────────────────────────────────────────────────
final teamProvider = NotifierProvider<TeamNotifier, TeamState>(
  TeamNotifier.new,
);