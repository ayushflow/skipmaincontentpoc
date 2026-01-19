import 'package:flutter/material.dart';

import '../components/app_header.dart';
import '../components/app_navbar.dart';
import '../components/main_content_focus_target.dart';
import '../components/section_card.dart';
import '../components/skip_to_main_content_link.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.currentLocation});

  final String currentLocation;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _selectedYear = '2024-25';
  bool _showOnlyPending = false;
  final List<String> _chips = ['Draft', 'Filed', 'Pending', 'Refunded'];
  final Set<String> _selectedChips = {'Filed'};
  final FocusNode _mainContentFocusNode = FocusNode();

  @override
  void dispose() {
    _mainContentFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SkipToMainContentLink(targetFocusNode: _mainContentFocusNode),
          const AppHeader(),
          AppNavBar(currentLocation: widget.currentLocation),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: MainContentFocusTarget(
                    focusNode: _mainContentFocusNode,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Return Dashboard',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Track submissions, continue drafts, and start a new filing.',
                        ),
                        const SizedBox(height: 20),
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            SizedBox(
                              width: 360,
                              child: SectionCard(
                                title: 'Quick actions',
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextField(
                                      decoration: InputDecoration(
                                        labelText: 'Search by PAN or Ack. No.',
                                        suffixIcon: IconButton(
                                          icon: const Icon(Icons.search),
                                          onPressed: () {},
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    DropdownButtonFormField<String>(
                                      value: _selectedYear,
                                      decoration: const InputDecoration(
                                        labelText: 'Assessment year',
                                      ),
                                      items: const [
                                        DropdownMenuItem(
                                          value: '2024-25',
                                          child: Text('2024-25'),
                                        ),
                                        DropdownMenuItem(
                                          value: '2023-24',
                                          child: Text('2023-24'),
                                        ),
                                        DropdownMenuItem(
                                          value: '2022-23',
                                          child: Text('2022-23'),
                                        ),
                                      ],
                                      onChanged: (value) {
                                        if (value == null) return;
                                        setState(() => _selectedYear = value);
                                      },
                                    ),
                                    const SizedBox(height: 12),
                                    SwitchListTile(
                                      contentPadding: EdgeInsets.zero,
                                      title: const Text('Show only pending items'),
                                      value: _showOnlyPending,
                                      onChanged: (value) {
                                        setState(() => _showOnlyPending = value);
                                      },
                                    ),
                                    const SizedBox(height: 12),
                                    FilledButton(
                                      onPressed: () {},
                                      child: const Text('Start new return'),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 360,
                              child: SectionCard(
                                title: 'Status filters',
                                trailing: TextButton(
                                  onPressed: () {
                                    setState(() => _selectedChips.clear());
                                  },
                                  child: const Text('Clear all'),
                                ),
                                child: Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: _chips.map((chip) {
                                    final selected = _selectedChips.contains(chip);
                                    return FilterChip(
                                      label: Text(chip),
                                      selected: selected,
                                      onSelected: (value) {
                                        setState(() {
                                          if (value) {
                                            _selectedChips.add(chip);
                                          } else {
                                            _selectedChips.remove(chip);
                                          }
                                        });
                                      },
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 360,
                              child: SectionCard(
                                title: 'Reminders',
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    ListTile(
                                      contentPadding: EdgeInsets.zero,
                                      leading:
                                          Icon(Icons.notifications_active_outlined),
                                      title: Text('Link Aadhaar with PAN'),
                                      subtitle: Text('Deadline in 14 days'),
                                    ),
                                    Divider(),
                                    ListTile(
                                      contentPadding: EdgeInsets.zero,
                                      leading: Icon(Icons.receipt_long_outlined),
                                      title: Text('Verify return 24-25'),
                                      subtitle:
                                          Text('Verification pending since 3 days'),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
