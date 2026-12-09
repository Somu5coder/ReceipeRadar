import 'package:material_ui/material_ui.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  bool _otpEnabled = true;
  bool _pinLockEnabled = false;
  String? _savedPin;

  void _togglePinLock(bool value) {
    if (!value) {
      setState(() {
        _pinLockEnabled = false;
        _savedPin = null;
      });
      return;
    }

    final pinCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Set 4-Digit App PIN'),
        content: TextField(
          controller: pinCtrl,
          keyboardType: TextInputType.number,
          maxLength: 4,
          obscureText: true,
          decoration: InputDecoration(
            labelText: 'Enter 4-digit PIN',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final pin = pinCtrl.text.trim();
              if (pin.length != 4 || int.tryParse(pin) == null) return;
              setState(() {
                _savedPin = pin;
                _pinLockEnabled = true;
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('App PIN Lock enabled')),
              );
            },
            child: const Text('Save PIN'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Security & Privacy')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF10B981).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: const Color(0xFF10B981).withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.verified_user_rounded,
                  color: Color(0xFF10B981),
                  size: 32,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Account Protected',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _otpEnabled
                            ? 'OTP verification is active on sign-in'
                            : 'Enable OTP for extra sign-in safety',
                        style: TextStyle(
                          fontSize: 13,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  value: _otpEnabled,
                  onChanged: (v) => setState(() => _otpEnabled = v),
                  secondary: Icon(
                    Icons.phonelink_lock_rounded,
                    color: colorScheme.primary,
                  ),
                  title: const Text(
                    '2-Step OTP Verification',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text(
                    'Require a 6-digit OTP code on sign-in',
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  value: _pinLockEnabled,
                  onChanged: _togglePinLock,
                  secondary: Icon(
                    Icons.pin_rounded,
                    color: colorScheme.primary,
                  ),
                  title: const Text(
                    'App PIN Lock',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    _pinLockEnabled && _savedPin != null
                        ? '4-digit PIN is set'
                        : 'Protect your recipes with a 4-digit PIN',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
