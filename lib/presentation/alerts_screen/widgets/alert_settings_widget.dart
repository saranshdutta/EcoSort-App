import 'package:flutter/material.dart';

class AlertSettingsWidget extends StatefulWidget {
  const AlertSettingsWidget({super.key});

  @override
  State<AlertSettingsWidget> createState() => _AlertSettingsWidgetState();
}

class _AlertSettingsWidgetState extends State<AlertSettingsWidget> {
  bool pushEnabled = true;
  bool emailEnabled = false;
  bool smsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Alert Preferences',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            SwitchListTile(
              title: const Text('Push Notifications'),
              subtitle: const Text('Receive alerts on your device'),
              value: pushEnabled,
              activeThumbColor: Theme.of(context).colorScheme.primary,
              onChanged: (val) => setState(() => pushEnabled = val),
            ),
            SwitchListTile(
              title: const Text('Email Notifications'),
              subtitle: const Text('Receive daily summaries via email'),
              value: emailEnabled,
              activeThumbColor: Theme.of(context).colorScheme.primary,
              onChanged: (val) => setState(() => emailEnabled = val),
            ),
            SwitchListTile(
              title: const Text('SMS Alerts'),
              subtitle: const Text('For critical priority alerts only'),
              value: smsEnabled,
              activeThumbColor: Theme.of(context).colorScheme.primary,
              onChanged: (val) => setState(() => smsEnabled = val),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Save Preferences'),
            ),
          ],
        ),
      ),
    );
  }
}
