import 'package:flutter/material.dart';

import '../components/app_header.dart';
import '../components/app_navbar.dart';
import '../components/main_content_focus_target.dart';
import '../components/section_card.dart';
import '../components/skip_to_main_content_link.dart';

class PaymentsPage extends StatefulWidget {
  const PaymentsPage({super.key, required this.currentLocation});

  final String currentLocation;

  @override
  State<PaymentsPage> createState() => _PaymentsPageState();
}

class _PaymentsPageState extends State<PaymentsPage> {
  String _status = 'All';
  String _channel = 'Net Banking';
  bool _showFailed = true;
  double _amountLimit = 75;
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
                          'Payments & Challans',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                            'Review recent payments and track challan status.'),
                        const SizedBox(height: 20),
                        SectionCard(
                          title: 'Filters',
                          trailing: TextButton(
                            onPressed: () {},
                            child: const Text('Reset'),
                          ),
                          child: Wrap(
                            spacing: 16,
                            runSpacing: 16,
                            children: [
                              SizedBox(
                                width: 240,
                                child: DropdownButtonFormField<String>(
                                  value: _status,
                                  decoration:
                                      const InputDecoration(labelText: 'Status'),
                                  items: const [
                                    DropdownMenuItem(
                                        value: 'All', child: Text('All')),
                                    DropdownMenuItem(
                                      value: 'Success',
                                      child: Text('Success'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'Pending',
                                      child: Text('Pending'),
                                    ),
                                    DropdownMenuItem(
                                        value: 'Failed', child: Text('Failed')),
                                  ],
                                  onChanged: (value) {
                                    if (value == null) return;
                                    setState(() => _status = value);
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 240,
                                child: DropdownButtonFormField<String>(
                                  value: _channel,
                                  decoration:
                                      const InputDecoration(labelText: 'Channel'),
                                  items: const [
                                    DropdownMenuItem(
                                      value: 'Net Banking',
                                      child: Text('Net Banking'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'Debit Card',
                                      child: Text('Debit Card'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'UPI',
                                      child: Text('UPI'),
                                    ),
                                  ],
                                  onChanged: (value) {
                                    if (value == null) return;
                                    setState(() => _channel = value);
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 240,
                                child: TextField(
                                  decoration: const InputDecoration(
                                    labelText: 'Search challan no.',
                                    prefixIcon: Icon(Icons.search),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 280,
                                child: SwitchListTile(
                                  title: const Text('Show failed transactions'),
                                  value: _showFailed,
                                  onChanged: (value) {
                                    setState(() => _showFailed = value);
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 280,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Amount limit: ${_amountLimit.round()}k'),
                                    Slider(
                                      value: _amountLimit,
                                      min: 10,
                                      max: 150,
                                      divisions: 14,
                                      label: '${_amountLimit.round()}k',
                                      onChanged: (value) {
                                        setState(() => _amountLimit = value);
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        SectionCard(
                          title: 'Recent payments',
                          trailing: OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.download),
                            label: const Text('Export CSV'),
                          ),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: DataTable(
                              columns: const [
                                DataColumn(label: Text('Challan No.')),
                                DataColumn(label: Text('Date')),
                                DataColumn(label: Text('Amount')),
                                DataColumn(label: Text('Status')),
                                DataColumn(label: Text('Channel')),
                              ],
                              rows: const [
                                DataRow(
                                  cells: [
                                    DataCell(Text('CHN-240921-77')),
                                    DataCell(Text('21 Sep 2024')),
                                    DataCell(Text('₹ 12,500')),
                                    DataCell(Text('Success')),
                                    DataCell(Text('Net Banking')),
                                  ],
                                ),
                                DataRow(
                                  cells: [
                                    DataCell(Text('CHN-240910-12')),
                                    DataCell(Text('10 Sep 2024')),
                                    DataCell(Text('₹ 4,280')),
                                    DataCell(Text('Pending')),
                                    DataCell(Text('UPI')),
                                  ],
                                ),
                                DataRow(
                                  cells: [
                                    DataCell(Text('CHN-240902-54')),
                                    DataCell(Text('02 Sep 2024')),
                                    DataCell(Text('₹ 9,100')),
                                    DataCell(Text('Failed')),
                                    DataCell(Text('Debit Card')),
                                  ],
                                ),
                              ],
                            ),
                          ),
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
