import 'package:flutter/material.dart';

import '../components/app_header.dart';
import '../components/app_navbar.dart';
import '../components/main_content_focus_target.dart';
import '../components/section_card.dart';
import '../components/skip_to_main_content_link.dart';

class SupportPage extends StatefulWidget {
  const SupportPage({super.key, required this.currentLocation});

  final String currentLocation;

  @override
  State<SupportPage> createState() => _SupportPageState();
}

class _SupportPageState extends State<SupportPage> {
  String _category = 'Account access';
  int _rating = 4;
  bool _shareLogs = true;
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
                          'Support & Help',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                            'Browse FAQs or raise a request with the help desk.'),
                        const SizedBox(height: 20),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final isWide = constraints.maxWidth > 900;
                            return Flex(
                              direction: isWide ? Axis.horizontal : Axis.vertical,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Flexible(
                                  flex: 3,
                                  child: SectionCard(
                                    title: 'FAQs',
                                    child: Column(
                                      children: const [
                                        ExpansionTile(
                                          title:
                                              Text('How do I reset my password?'),
                                          children: [
                                            ListTile(
                                              title: Text(
                                                'Use the "Forgot Password" link on the login page.',
                                              ),
                                            ),
                                          ],
                                        ),
                                        ExpansionTile(
                                          title: Text(
                                              'Where can I track refund status?'),
                                          children: [
                                            ListTile(
                                              title: Text(
                                                'Navigate to the refunds tab on the dashboard.',
                                              ),
                                            ),
                                          ],
                                        ),
                                        ExpansionTile(
                                          title:
                                              Text('What is the e-Verify deadline?'),
                                          children: [
                                            ListTile(
                                              title: Text(
                                                'Returns should be verified within 30 days of filing.',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                    width: isWide ? 20 : 0,
                                    height: isWide ? 0 : 20),
                                Flexible(
                                  flex: 2,
                                  child: SectionCard(
                                    title: 'Raise a ticket',
                                    child: Column(
                                      children: [
                                        DropdownButtonFormField<String>(
                                          value: _category,
                                          decoration: const InputDecoration(
                                              labelText: 'Category'),
                                          items: const [
                                            DropdownMenuItem(
                                              value: 'Account access',
                                              child: Text('Account access'),
                                            ),
                                            DropdownMenuItem(
                                              value: 'Verification',
                                              child: Text('Verification'),
                                            ),
                                            DropdownMenuItem(
                                              value: 'Payments',
                                              child: Text('Payments'),
                                            ),
                                          ],
                                          onChanged: (value) {
                                            if (value == null) return;
                                            setState(() => _category = value);
                                          },
                                        ),
                                        const SizedBox(height: 12),
                                        TextField(
                                          maxLines: 4,
                                          decoration: const InputDecoration(
                                            labelText: 'Describe the issue',
                                            alignLabelWithHint: true,
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        CheckboxListTile(
                                          contentPadding: EdgeInsets.zero,
                                          title:
                                              const Text('Share diagnostic logs'),
                                          value: _shareLogs,
                                          onChanged: (value) {
                                            setState(
                                                () => _shareLogs = value ?? false);
                                          },
                                        ),
                                        const SizedBox(height: 8),
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            'Satisfaction rating',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall
                                                ?.copyWith(
                                                    fontWeight: FontWeight.w600),
                                          ),
                                        ),
                                        Column(
                                          children: List.generate(5, (index) {
                                            final value = index + 1;
                                            return RadioListTile<int>(
                                              value: value,
                                              groupValue: _rating,
                                              title: Text(
                                                  '$value Star${value == 1 ? '' : 's'}'),
                                              onChanged: (newValue) {
                                                if (newValue == null) return;
                                                setState(() => _rating = newValue);
                                              },
                                            );
                                          }),
                                        ),
                                        const SizedBox(height: 12),
                                        FilledButton(
                                          onPressed: () {},
                                          child: const Text('Submit request'),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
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
