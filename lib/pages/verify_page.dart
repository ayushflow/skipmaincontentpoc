import 'package:flutter/material.dart';

import '../components/app_header.dart';
import '../components/app_navbar.dart';
import '../components/main_content_focus_target.dart';
import '../components/section_card.dart';
import '../components/skip_to_main_content_link.dart';

class VerifyPage extends StatefulWidget {
  const VerifyPage({super.key, required this.currentLocation});

  final String currentLocation;

  @override
  State<VerifyPage> createState() => _VerifyPageState();
}

class _VerifyPageState extends State<VerifyPage> {
  String _assessmentYear = '2024-25';
  bool _agreeTerms = false;
  bool _enableOtp = true;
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
                          'e-Verify Return',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 16),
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
                                    title: 'Enter the following details',
                                    child: Column(
                                      children: [
                                        TextField(
                                          decoration: const InputDecoration(
                                            labelText: 'PAN',
                                            suffixText: '*',
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        DropdownButtonFormField<String>(
                                          value: _assessmentYear,
                                          decoration: const InputDecoration(
                                            labelText: 'Assessment Year',
                                            suffixText: '*',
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
                                            setState(() => _assessmentYear = value);
                                          },
                                        ),
                                        const SizedBox(height: 12),
                                        TextField(
                                          decoration: const InputDecoration(
                                            labelText: 'Acknowledgement Number',
                                            suffixText: '*',
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        TextField(
                                          keyboardType: TextInputType.phone,
                                          decoration: const InputDecoration(
                                            labelText: 'Mobile Number',
                                            prefixText: '+91 ',
                                            suffixText: '*',
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        SwitchListTile(
                                          contentPadding: EdgeInsets.zero,
                                          title: const Text('Enable OTP reminders'),
                                          value: _enableOtp,
                                          onChanged: (value) {
                                            setState(() => _enableOtp = value);
                                          },
                                        ),
                                        CheckboxListTile(
                                          contentPadding: EdgeInsets.zero,
                                          title: const Text(
                                              'I confirm the details are correct'),
                                          value: _agreeTerms,
                                          onChanged: (value) {
                                            setState(
                                                () => _agreeTerms = value ?? false);
                                          },
                                        ),
                                        const SizedBox(height: 12),
                                        Row(
                                          children: [
                                            OutlinedButton.icon(
                                              onPressed: () {},
                                              icon: const Icon(Icons.arrow_back),
                                              label: const Text('Back'),
                                            ),
                                            const SizedBox(width: 12),
                                            FilledButton.icon(
                                              onPressed: _agreeTerms ? () {} : null,
                                              icon: const Icon(Icons.chevron_right),
                                              label: const Text('Continue'),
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
                                    title: 'Note',
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: const [
                                        Text(
                                          'You can e-Verify when:',
                                          style:
                                              TextStyle(fontWeight: FontWeight.w600),
                                        ),
                                        SizedBox(height: 8),
                                        Text(
                                            '1. Returns filed for AY 2019-20 and onwards'),
                                        Text(
                                          '2. Digital Signature Certificate (DSC) is not mandatory',
                                        ),
                                        Text(
                                          '3. Returns are not filed by an Authorised Signatory',
                                        ),
                                        SizedBox(height: 12),
                                        Text(
                                          'Authorised Signatory and Representative Assessee',
                                          style:
                                              TextStyle(fontWeight: FontWeight.w600),
                                        ),
                                        SizedBox(height: 8),
                                        Text(
                                          'Post login, e-Verify within 30 days of filing to keep the filing date intact.',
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
