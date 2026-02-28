import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/employee_bloc.dart';
import 'bloc/employee_event.dart';
import 'bloc/employee_state.dart';
import 'repository/employee_repository.dart';
import 'model/employee_model.dart';

class EmployeePage extends StatelessWidget {
  const EmployeePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EmployeeBloc(
        EmployeeRepository(baseUrl: 'https://kinematically-polymorphonuclear-grover.ngrok-free.dev'),
      )..add(const FetchEmployees()),
      child: const _EmployeeView(),
    );
  }
}

class _EmployeeView extends StatefulWidget {
  const _EmployeeView();

  @override
  State<_EmployeeView> createState() => _EmployeeViewState();
}

class _EmployeeViewState extends State<_EmployeeView> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  bool _filterActiveOnly = false;
  bool _filterFlaggedOnly = false;
  int? _selectedIndex;
  EmployeeSort _sort = EmployeeSort.nameAsc;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _query = _searchController.text.trim();
        _selectedIndex = null;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Employee> _applyFilters(List<Employee> source) {
    final q = _query.toLowerCase();
    Iterable<Employee> list = source;
    if (_filterActiveOnly) list = list.where((e) => e.isActive);
    if (_filterFlaggedOnly) list = list.where((e) => e.isFlagged);
    if (q.isNotEmpty) {
      list = list.where((e) {
        return e.name.toLowerCase().contains(q) ||
            e.email.toLowerCase().contains(q) ||
            e.designation.toLowerCase().contains(q);
      });
    }
    final sorted = list.toList();
    switch (_sort) {
      case EmployeeSort.nameAsc:
        sorted.sort((a, b) => a.name.compareTo(b.name));
        break;
      case EmployeeSort.nameDesc:
        sorted.sort((a, b) => b.name.compareTo(a.name));
        break;
      case EmployeeSort.joinDateAsc:
        sorted.sort((a, b) => a.joinDate.compareTo(b.joinDate));
        break;
      case EmployeeSort.joinDateDesc:
        sorted.sort((a, b) => b.joinDate.compareTo(a.joinDate));
        break;
    }
    return sorted;
  }

  int _yearsOfService(Employee e) {
    final now = DateTime.now();
    final diff = now.difference(e.joinDate).inDays;
    return diff ~/ 365;
  }

  Widget _buildSearchAndFilters(ColorScheme cs, TextTheme tt) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: cs.onSurfaceVariant),
                hintText: 'Search by name, email, designation',
                isDense: true,
                filled: true,
                fillColor: cs.surfaceVariant,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
              ),
            ),
          ),
          const SizedBox(width: 12),
          ToggleButtons(
            isSelected: [_filterActiveOnly, _filterFlaggedOnly],
            onPressed: (i) {
              setState(() {
                if (i == 0) _filterActiveOnly = !_filterActiveOnly;
                if (i == 1) _filterFlaggedOnly = !_filterFlaggedOnly;
                _selectedIndex = null;
              });
            },
            borderRadius: BorderRadius.circular(8),
            selectedColor: cs.onPrimary,
            fillColor: cs.primary,
            color: cs.onSurfaceVariant,
            children: [
              Padding(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), child: Text('Active', style: tt.labelLarge)),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), child: Text('Flagged', style: tt.labelLarge)),
            ],
          ),
          const SizedBox(width: 12),
          PopupMenuButton<EmployeeSort>(
            onSelected: (v) => setState(() => _sort = v),
            itemBuilder: (_) => [
              const PopupMenuItem(value: EmployeeSort.nameAsc, child: Text('Name ↑')),
              const PopupMenuItem(value: EmployeeSort.nameDesc, child: Text('Name ↓')),
              const PopupMenuItem(value: EmployeeSort.joinDateAsc, child: Text('Join Date ↑')),
              const PopupMenuItem(value: EmployeeSort.joinDateDesc, child: Text('Join Date ↓')),
            ],
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: cs.surfaceVariant,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.sort, size: 18, color: cs.onSurfaceVariant),
                  const SizedBox(width: 8),
                  Text('Sort', style: tt.labelLarge?.copyWith(color: cs.onSurface)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmployeeCard(Employee e, int index, ColorScheme cs, TextTheme tt, bool selected) {
    final flagFill = cs.primary.withOpacity(0.08);
    final flagBorder = cs.primary;
    return InkWell(
      onTap: () => setState(() => _selectedIndex = index),
      child: Container(
        decoration: BoxDecoration(
          color: selected ? cs.surfaceVariant : null,
          border: Border(left: BorderSide(color: e.isFlagged ? flagBorder : Colors.transparent, width: 4)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: cs.primaryContainer,
              foregroundColor: cs.onPrimaryContainer,
              child: Text(e.name.isNotEmpty ? e.name[0].toUpperCase() : '?', style: tt.labelLarge),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(e.name, style: tt.titleMedium?.copyWith(color: cs.onSurface))),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: e.isFlagged ? flagFill : cs.surfaceVariant,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${_yearsOfService(e)}y',
                          style: tt.labelSmall?.copyWith(color: e.isFlagged ? cs.primary : cs.onSurfaceVariant),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(child: Text('${e.designation} • ${e.email}', style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant))),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              children: [
                Icon(e.isActive ? Icons.check_circle : Icons.remove_circle, color: e.isActive ? cs.primary : cs.onSurfaceVariant, size: 18),
                const SizedBox(height: 8),
                Icon(e.isFlagged ? Icons.flag : Icons.outlined_flag, color: e.isFlagged ? cs.primary : cs.onSurfaceVariant, size: 18),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildListPanel(List<Employee> list, ColorScheme cs, TextTheme tt, bool isRailMode) {
    return Column(
      children: [
        _buildSearchAndFilters(cs, tt),
        Expanded(
          child: Material(
            color: cs.background,
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: list.length,
              separatorBuilder: (_, __) => Divider(height: 1, color: cs.onSurface.withOpacity(0.06)),
              itemBuilder: (context, index) {
                final e = list[index];
                final selected = _selectedIndex == index;
                return _buildEmployeeCard(e, index, cs, tt, selected);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailPanel(Employee e, ColorScheme cs, TextTheme tt) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(radius: 34, backgroundColor: cs.primaryContainer, foregroundColor: cs.onPrimaryContainer, child: Text(e.name.isNotEmpty ? e.name[0].toUpperCase() : '?', style: tt.headlineSmall)),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(e.name, style: tt.headlineSmall?.copyWith(color: cs.onSurface)),
                        const SizedBox(height: 6),
                        Text(e.designation, style: tt.titleMedium?.copyWith(color: cs.onSurfaceVariant)),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.message_outlined),
                        label: const Text('Message'),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.edit), label: const Text('Edit')),
                    ],
                  )
                ],
              ),
              const SizedBox(height: 20),
              Wrap(spacing: 16, runSpacing: 8, children: [
                _detailChip('Email', e.email, cs, tt),
                _detailChip('Joined', '${e.joinDate.toLocal().toIso8601String().split('T').first}', cs, tt),
                _detailChip('Active', e.isActive ? 'Yes' : 'No', cs, tt),
                _detailChip('Flagged', e.isFlagged ? 'Yes' : 'No', cs, tt),
                _detailChip('Tenure', '${_yearsOfService(e)} years', cs, tt),
              ]),
              const SizedBox(height: 18),
              Text('Notes', style: tt.titleMedium),
              const SizedBox(height: 8),
              Text('No notes available.', style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailChip(String label, String value, ColorScheme cs, TextTheme tt) {
    return Chip(
      backgroundColor: cs.surfaceVariant,
      label: Text('$label: $value', style: tt.bodySmall?.copyWith(color: cs.onSurface)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme cs = theme.colorScheme;
    final TextTheme tt = theme.textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Employees'),
        backgroundColor: cs.surface,
        foregroundColor: cs.onSurface,
        elevation: 1,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<EmployeeBloc>().add(const RefreshEmployees()),
            tooltip: 'Refresh',
          ),
          IconButton(
            icon: const Icon(Icons.download_outlined),
            onPressed: () {},
            tooltip: 'Export',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: BlocBuilder<EmployeeBloc, EmployeeState>(
        builder: (context, state) {
          if (state.status == EmployeeStatus.loading || state.status == EmployeeStatus.initial) {
            return Center(child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation(cs.primary)));
          }

          if (state.status == EmployeeStatus.failure) {
            return Center(child: Text(state.errorMessage, style: tt.bodyLarge?.copyWith(color: cs.error)));
          }

          final all = state.employees;
          if (all.isEmpty) {
            return Center(child: Text('No employees found', style: tt.bodyLarge?.copyWith(color: cs.onSurfaceVariant)));
          }

          final filtered = _applyFilters(all);

          return LayoutBuilder(builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 1000;
            if (isWide) {
              return Row(
                children: [
                  SizedBox(width: 320, child: _buildListPanel(filtered, cs, tt, true)),
                  VerticalDivider(width: 1, color: cs.onSurface.withOpacity(0.06)),
                  Expanded(
                    child: _selectedIndex != null && _selectedIndex! < filtered.length
                        ? _buildDetailPanel(filtered[_selectedIndex!], cs, tt)
                        : Center(child: Text('Select an employee to view details', style: tt.bodyLarge?.copyWith(color: cs.onSurfaceVariant))),
                  ),
                ],
              );
            } else {
              return Column(
                children: [
                  Expanded(child: _buildListPanel(filtered, cs, tt, false)),
                ],
              );
            }
          });
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<EmployeeBloc>().add(const RefreshEmployees()),
        backgroundColor: cs.primary,
        foregroundColor: cs.onPrimary,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}

enum EmployeeSort { nameAsc, nameDesc, joinDateAsc, joinDateDesc }