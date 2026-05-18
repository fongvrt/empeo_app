import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:empeo_app/features/team/domain/entities/team_member.dart';
import 'package:empeo_app/features/team/presentation/providers/team_provider.dart';
import 'package:empeo_app/features/team/presentation/widgets/member_avatar.dart';

class TeamScreen extends ConsumerStatefulWidget {
  const TeamScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TeamScreenState();
}

class _TeamScreenState extends ConsumerState<TeamScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(teamProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _SearchBar(
                controller: _searchController,
                onChanged: (q) => ref.read(teamProvider.notifier).onSearch(q),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: state.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _searchController.text.isNotEmpty
                      ? _MemberList(
                          members: state.displayedMembers,
                          onTap: (m) => ref.read(teamProvider.notifier).onMemberTapped(m),
                        )
                      : _FullContent(state: state),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Search Bar Component ─────────────────────────────────────────────────────
class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _SearchBar({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Search staff name, role, or email',
        hintStyle: TextStyle(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          fontSize: 14,
        ),
        prefixIcon: Icon(
          Icons.search,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          size: 20,
        ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      ),
    );
  }
}

// ── Full Content Component ───────────────────────────────────────────────────
class _FullContent extends StatelessWidget {
  final TeamState state;

  const _FullContent({required this.state});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        if (state.recentSearches.isNotEmpty) ...[
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Recent Searches',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
          ),
          const SizedBox(height: 12),
          _RecentSearchRow(members: state.recentSearches),
          const SizedBox(height: 20),
        ],
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Own Team',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),
        ),
        const SizedBox(height: 4),
        _MemberList(members: state.members, onTap: (_) {}),
      ],
    );
  }
}

// ── Recent Search Row Component ──────────────────────────────────────────────
class _RecentSearchRow extends StatelessWidget {
  final List<TeamMember> members;

  const _RecentSearchRow({required this.members});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: members.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (_, i) {
          final m = members[i];
          return Column(
            children: [
              MemberAvatar(member: m, size: 48, fontSize: 13),
              const SizedBox(height: 4),
              SizedBox(
                width: 52,
                child: Text(
                  m.displayName.split(' ').first,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ── Member List Component ────────────────────────────────────────────────────
class _MemberList extends StatelessWidget {
  final List<TeamMember> members;
  final void Function(TeamMember) onTap;

  const _MemberList({required this.members, required this.onTap});

  @override
  Widget build(BuildContext context) {
    if (members.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 48),
          child: Text(
            'ไม่พบรายชื่อที่ค้นหา',
            style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: members.length,
      itemBuilder: (_, i) => _MemberTile(
        member: members[i],
        onTap: () => onTap(members[i]),
      ),
    );
  }
}

// ── Member Tile Component ────────────────────────────────────────────────────
class _MemberTile extends StatelessWidget {
  final TeamMember member;
  final VoidCallback onTap;

  const _MemberTile({required this.member, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            MemberAvatar(member: member, size: 44, fontSize: 13),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    member.displayName,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    member.role,
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}