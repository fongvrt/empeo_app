import 'package:flutter/material.dart';
import 'package:empeo_app/features/team/domain/entities/team_member.dart';
import 'package:empeo_app/features/team/domain/repositories/i_team_repo.dart';

class MockTeamRepo implements ITeamRepo {
  static final _members = [
    TeamMember(
      id: '1',
      displayName: 'Praewa Nantapinij',
      role: 'Part-time Officer',
      avatarUrl: null,
      avatarColor: Colors.amber.value,
      initials: 'PN',
    ),
    TeamMember(
      id: '2',
      displayName: 'Sarayut Pasakul',
      role: 'Part-time Officer',
      avatarUrl: null,
      avatarColor: Colors.blueGrey.value,
      initials: 'SP',
    ),
    TeamMember(
      id: '3',
      displayName: 'Rat Sangkrajang',
      role: 'IT',
      avatarUrl: null,
      avatarColor: Colors.brown.shade300.value,
      initials: 'RS',
    ),
    TeamMember(
      id: '4',
      displayName: 'Pornpawit Suttha',
      role: 'Department Manager',
      avatarUrl: null,
      avatarColor: Colors.black87.value,
      initials: 'PS',
    ),
    TeamMember(
      id: '5',
      displayName: 'Nakornnnnn Sakornnnnn',
      role: 'Department Manager',
      avatarUrl: null,
      avatarColor: Colors.grey.shade400.value,
      initials: 'NS',
    ),
    TeamMember(
      id: '6',
      displayName: 'Test Onboard',
      role: 'Part-time Officer',
      avatarUrl: null,
      avatarColor: Colors.teal.value,
      initials: 'บอน',
    ),
    TeamMember(
      id: '7',
      displayName: 'Nonta Kaornjak',
      role: 'Part-time Officer',
      avatarUrl: null,
      avatarColor: Colors.purple.value,
      initials: 'สา',
    ),
    TeamMember(
      id: '8',
      displayName: 'Newfeed Feednew',
      role: 'Part-time Officer',
      avatarUrl: null,
      avatarColor: Colors.orange.value,
      initials: 'feed',
    ),
    TeamMember(
      id: '9',
      displayName: 'Pong Thanakorn',
      role: 'All rounder',
      avatarUrl: null,
      avatarColor: Colors.blueGrey.shade200.value,
      initials: 'PT',
    ),
    TeamMember(
      id: '10',
      displayName: 'Testtestwork Work',
      role: 'All rounder',
      avatarUrl: null,
      avatarColor: Colors.green.shade800.value,
      initials: 'จี',
    ),
    TeamMember(
      id: '11',
      displayName: 'Testtest Nodataworkin',
      role: 'All rounder',
      avatarUrl: null,
      avatarColor: Colors.indigo.value,
      initials: 'นน',
    ),
    TeamMember(
      id: '12',
      displayName: 'Thitaporn Longji',
      role: 'All rounder',
      avatarUrl: null,
      avatarColor: Colors.deepPurple.value,
      initials: 'ธิตา',
    ),
    TeamMember(
      id: '13',
      displayName: 'Testonboard8 Onboard8',
      role: 'All rounder',
      avatarUrl: null,
      avatarColor: Colors.blueGrey.shade300.value,
      initials: 'T8',
    ),
  ];

  final List<TeamMember> _recentSearches = [
    _members[2], 
    _members[4], 
    _members[6], 
    _members[7], 
    _members[1], 
  ];

  @override
  Future<List<TeamMember>> getTeamMembers() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _members;
  }

  @override
  Future<List<TeamMember>> searchMembers(String query) async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (query.isEmpty) return _members;
    final q = query.toLowerCase();
    return _members.where((m) =>
        m.displayName.toLowerCase().contains(q) ||
        m.role.toLowerCase().contains(q)).toList();
  }

  @override
  Future<List<TeamMember>> getRecentSearches() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _recentSearches;
  }

  @override
  Future<void> saveRecentSearch(TeamMember member) async {
    _recentSearches.removeWhere((m) => m.id == member.id);
    _recentSearches.insert(0, member);
    if (_recentSearches.length > 5) _recentSearches.removeLast();
  }
}