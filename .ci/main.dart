import 'package:flutter/material.dart';

void main() => runApp(const RiaNeobankApp());

/// ------------------------------------------------------------
/// Ria Neobank — Flutter Onboarding (Routed + Errors + Animations)
/// ------------------------------------------------------------
/// What's new vs previous version
/// - Proper screen routing via Navigator + animated page transitions
/// - Global error surfaces: generic error + loss-of-connection banner
/// - Debug Spec Drawer: view user stories mapped to stages
/// - Lightweight offline simulation + retry hooks
/// ------------------------------------------------------------

class RiaNeobankApp extends StatelessWidget {
  const RiaNeobankApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ria Neobank (Flutter Mock)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
        ),
      ),
      home: const OnboardingShell(),
    );
  }
}

/// Journey steps (kept aligned with the React prototype)
const steps = [
  'Welcome',
  'Language',
  'Region',
  'Create account',
  'Verify phone',
  'Legal consent',
  'Address',
  'Identity',
  'Selfie',
  'Source of funds',
  'T&Cs',
  'Set passcode',
  'Enable biometrics',
  'Choose plan',
  'Top up',
  'Virtual card',
  'Order physical card',
  '3-D Secure',
  'Controls',
  'Done',
];

/// Integrated user stories (from candidate)
final userStories = [
  { 'stage': 'Welcome', 'story': 'As a brand new user, I want to see a welcome screen that prompts me of the main functions of the app so that I can see the high-level product suite of the neobank app' },
  { 'stage': 'Language', 'story': 'As a brand new user, I want to set my preferred language and currency so that my app is localized and easy for me to interact with from the very beginning' },
  { 'stage': 'Region', 'story': 'As a brand new user, I want to set my location so that I’m prompted to submit the correct documentation during the Signup process that follows' },
  { 'stage': 'Create account', 'story': 'As a new user, I want to begin the signup process so that I can proceed to unlock the full suite of features of the neobank app' },
  { 'stage': 'Create account', 'story': 'As a new user, I want to enroll my email address and mobile number so that I can create my account and credentials for the neobank app' },
  { 'stage': 'Verify phone', 'story': 'As a new user, I want to trigger an OTP to either my enrolled mobile number or email address so that I can confirm my account creation' },
  { 'stage': 'T&Cs', 'story': 'As a new user, I want to see a list of the necessary agreements and disclosures that I must agree to for account creation and data storage so that I am informed about all of the ways my information can be used by agreeing to use this app' },
  { 'stage': 'T&Cs', 'story': 'As a new user, I want to be able to read these agreements via a bottomsheet on the app and agree via a tick box so that I have convenient access to all of the required documentation (i.e. T&Cs, GDPR, KYC, AML, etc.)' },
  { 'stage': 'T&Cs', 'story': 'As a new user, I want to be confirm that I have read the documentation, agree to all of them, so that I can proceed to the KYC process' },
  { 'stage': 'Identity', 'story': 'As a new user, I want to see the complete list of requirements before entering the KYC flow so that I know which documents I need to have on hand before beginning' },
  { 'stage': 'Identity', 'story': 'As a new user, I want to be able to select my country if my country of nationality set has different documents from my location indicated in the welcome process so that I can submit a valid ID from those I currently possess' },
  { 'stage': 'Identity', 'story': 'As a new user, I want to see a list of the accepted valid IDs/documents from my country so that I can select the document to submit for verifying my identity (i.e. DNI, Passport, NIE, etc.)' },
  { 'stage': 'Identity', 'story': 'As a user verifying my identity, I want to scan the valid ID/document that I selected on the previous screen so that I can submit it to the Neobank for identity verification' },
  { 'stage': 'Identity', 'story': 'As a user verifying my identity, I want to see the result of my document scan and be given the option to submit the scan or to retake it so that I can be assured that my submission is a high-quality image' },
  { 'stage': 'Selfie', 'story': 'As a user verifying my identity, I want to do a video selfie so that I can confirm that my likeness matches the image/photograph in my submitted valid ID' },
  { 'stage': 'Address', 'story': 'As a user verifying my identity, I want to complete all my personal information so that I can complete my account setup process' },
  { 'stage': 'Source of funds', 'story': 'As a user completing my account setup process, I want to declare my work information (company name, address, designation, income) so that I can declare this information to the Neobank and have this on my profile' },
  { 'stage': 'T&Cs', 'story': 'As a user completing my account setup process, I want to review all of my information before submitting to the Neobank on a single page so that I can go over all of my information and verify that it is correct' },
  { 'stage': 'Identity', 'story': 'As a user who has reviewed all of my information, I want to submit my details to the Neobank so that I can complete my KYC process and unlock the full suite of features in the app' },
  { 'stage': 'Enable biometrics', 'story': 'As a user, I want to select my preferred method of authentication so that I can secure my Neobank app' },
  { 'stage': 'Enable biometrics', 'story': 'As a user securing my app, I want to enable Face ID/Fingerprint sensor unlock so that I can confirm my security measure for opening my app' },
  { 'stage': 'Set passcode', 'story': 'As a user securing my app, I want to be able to set a 4-digit pin to open my app so that I have a separate layer of authentication for opening my app' },
  { 'stage': 'Top up', 'story': 'As a verified user, I want to set up a method of transferring funds to and from my Neobank account so that I can freely send money to other users and cash-in to my bank account from this source' },
  { 'stage': 'Top up', 'story': 'As a user adding a fund source, I want to select from integrated accounts & partners (traditional banks, e-wallets like Revolut, etc.) so that I can set up my method of transferring funds to/from my account' },
  { 'stage': 'Controls', 'story': 'As a user with a fund source, I want to have the option to select contacts from my phone who have existing accounts with my Neobank so that I can enroll them as recipients for easy sending of funds in the future' },
  { 'stage': 'Virtual card', 'story': 'As a verified user, I want to be issued a virtual debit card in my Neobank app so that I can use that for any online transactions' },
  { 'stage': 'Order physical card', 'story': 'As a verified user, I want to order a a physical debit card so that I can use that for transactions at physical stores or withdraw from ATMs' },
  { 'stage': 'Order physical card', 'story': 'As a verified user, I want to input my delivery address for the physical debit card so that I can ensure that the address is correct & up to date and receive my card' },
  { 'stage': 'Order physical card', 'story': 'As a user ordering a physical card, I want to track the delivery status so that I know when to expect my card' },
  { 'stage': 'Controls', 'story': 'As a user with a physical card, I want to set up a PIN for the card when used at ATMs or physical stores so that only verified transactions I initiate can push through' },
  { 'stage': 'Controls', 'story': 'As a user with a physical card, I want to set up thresholds like spending limits and card freezing from my app so that I can manage the spending from my account' },
];

/// Shell manages routing, errors, connectivity + spec drawer
class OnboardingShell extends StatefulWidget {
  const OnboardingShell({super.key});
  @override
  State<OnboardingShell> createState() => _OnboardingShellState();
}

class _OnboardingShellState extends State<OnboardingShell> {
  int index = 0;
  bool loading = false;
  String? genericError; // e.g., unexpected exception
  bool offline = false; // simulate loss of connection
  bool showSpecs = false;

  // simple state used by a few screens (trimmed to essentials for brevity)
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passcodeCtrl = TextEditingController();
  String otp = '';

  double get progress => ((index + 1) / steps.length).clamp(0, 1);

  void goto(int i) => setState(() => index = i.clamp(0, steps.length - 1));

  Future<T> guard<T>(Future<T> Function() op) async {
    // Simulates offline & generic error handling
    if (offline) {
      throw const ConnectionLost();
    }
    try {
      return await op();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> next() async {
    setState(() { genericError = null; });
    try {
      // minimal validations + simulated asyncs
      if (index == 3) { // Create account triggers OTP send
        if (emailCtrl.text.isEmpty || phoneCtrl.text.isEmpty) {
          throw GenericProblem('Please complete email and phone.');
        }
        loading = true; setState(() {});
        await guard(() => sendOTP(phoneCtrl.text));
        loading = false; setState(() {});
      }
      if (index == 4) { // OTP
        if (otp.length != 6) throw GenericProblem('Enter the 6‑digit code.');
      }
      if (index == 11) { // Passcode
        if (passcodeCtrl.text.length != 4) throw GenericProblem('Set a 4‑digit passcode.');
      }

      goto(index + 1);
    } on ConnectionLost catch (_) {
      setState(() { genericError = 'No internet connection. Please check your network and retry.'; });
    } on GenericProblem catch (e) {
      setState(() { genericError = e.message; });
    } catch (e) {
      setState(() { genericError = 'Something went wrong. Please try again.'; });
    }
  }

  void back() => goto(index - 1);

  @override
  Widget build(BuildContext context) {
    final body = _ScreenContainer(
      title: 'Onboarding — ${steps[index]}',
      progress: progress,
      offline: offline,
      onToggleOffline: () => setState(() => offline = !offline),
      onOpenSpecs: () => setState(() => showSpecs = true),
      child: _buildScreen(),
      loading: loading,
      errorText: genericError,
      onDismissError: () => setState(() => genericError = null),
      onBack: index == 0 ? null : back,
      onNext: loading ? null : next,
      isLast: index == steps.length - 1,
    );

    return Stack(
      children: [
        body,
        if (showSpecs)
          _SpecDrawer(
            stories: userStories,
            stage: steps[index],
            onClose: () => setState(() => showSpecs = false),
          ),
      ],
    );
  }

  Widget _buildScreen() {
    // Route to real screens with animated switcher
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (child, anim) => SlideTransition(
        position: Tween<Offset>(begin: const Offset(0.05, 0), end: Offset.zero).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
        child: FadeTransition(opacity: anim, child: child),
      ),
      child: _screenFor(index),
    );
  }

  Widget _screenFor(int i) {
    switch (i) {
      case 0: return const _WelcomeScreen(key: ValueKey('Welcome'));
      case 1: return const _LanguageScreen(key: ValueKey('Language'));
      case 2: return const _RegionScreen(key: ValueKey('Region'));
      case 3: return _CreateAccountScreen(key: const ValueKey('Create'), emailCtrl: emailCtrl, phoneCtrl: phoneCtrl);
      case 4: return _OtpScreen(key: const ValueKey('OTP'), onChanged: (v) => setState(() => otp = v));
      case 11: return _PasscodeScreen(key: const ValueKey('Passcode'), ctrl: passcodeCtrl);
      case 15: return const _VirtualCardScreen(key: ValueKey('VCard'));
      case 19: return const _DoneScreen(key: ValueKey('Done'));
      default:
        return _PlaceholderScreen(title: steps[i], key: ValueKey(steps[i]));
    }
  }
}

/// ---------- Error Types ----------
class ConnectionLost implements Exception { const ConnectionLost(); }
class GenericProblem implements Exception { final String message; const GenericProblem(this.message); }

/// ---------- UI Scaffolding (AppBar, Buttons, Error/Offline banners) ----------
class _ScreenContainer extends StatelessWidget {
  final String title;
  final double progress;
  final bool offline;
  final VoidCallback onToggleOffline;
  final VoidCallback onOpenSpecs;
  final Widget child;
  final bool loading;
  final String? errorText;
  final VoidCallback onDismissError;
  final VoidCallback? onBack;
  final VoidCallback? onNext;
  final bool isLast;

  const _ScreenContainer({
    required this.title,
    required this.progress,
    required this.offline,
    required this.onToggleOffline,
    required this.onOpenSpecs,
    required this.child,
    required this.loading,
    required this.errorText,
    required this.onDismissError,
    required this.onBack,
    required this.onNext,
    required this.isLast,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(value: progress, minHeight: 6),
          ),
        ]),
        actions: [
          IconButton(tooltip: 'Toggle offline', onPressed: onToggleOffline, icon: Icon(offline ? Icons.cloud_off : Icons.cloud_done)),
          IconButton(tooltip: 'Open specs', onPressed: onOpenSpecs, icon: const Icon(Icons.fact_check_outlined)),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (offline) _OfflineBanner(onRetry: onNext),
            if (errorText != null) _ErrorBanner(text: errorText!, onDismiss: onDismissError),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: child,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
          child: Row(children: [
            Expanded(child: OutlinedButton(onPressed: onBack, child: const Text('Back'))),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: onNext,
                child: loading
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : Text(isLast ? 'Finish' : 'Continue'),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  final String text; final VoidCallback onDismiss;
  const _ErrorBanner({required this.text, required this.onDismiss});
  @override
  Widget build(BuildContext context) => MaterialBanner(
    backgroundColor: Theme.of(context).colorScheme.errorContainer,
    content: Text(text),
    actions: [TextButton(onPressed: onDismiss, child: const Text('Dismiss'))],
  );
}

class _OfflineBanner extends StatelessWidget {
  final VoidCallback? onRetry;
  const _OfflineBanner({this.onRetry});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    color: Colors.amber.shade100,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    child: Row(children: [
      const Icon(Icons.wifi_off, size: 18), const SizedBox(width: 8),
      const Expanded(child: Text('You’re offline. Some actions are unavailable.')),
      if (onRetry != null) TextButton(onPressed: onRetry, child: const Text('Retry')),
    ]),
  );
}

/// ---------- Example Screens (some are placeholders condensed for brevity) ----------
class _WelcomeScreen extends StatelessWidget {
  const _WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: const [
        SizedBox(height: 16),
        CircleAvatar(radius: 40, backgroundColor: Color(0xFF2563EB), child: Text('R', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold))),
        SizedBox(height: 16),
        Text('Banking that moves with you', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
        SizedBox(height: 8),
        Text('Open an account in minutes. Spend with a virtual card today, send money globally with great rates, and get a physical card delivered across Spain.', textAlign: TextAlign.center),
      ]),
    );
  }
}

class _LanguageScreen extends StatelessWidget {
  const _LanguageScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Choose your language & currency', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
      const SizedBox(height: 12),
      const _Select(label: 'Language', items: ['English (EN)', 'Español (ES)', 'Français (FR)', 'العربية (AR)']),
      const SizedBox(height: 12),
      const _Select(label: 'Currency', items: ['EUR (€)', 'USD ($)', 'GBP (£)']),
    ]);
  }
}

class _RegionScreen extends StatelessWidget {
  const _RegionScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
      Text('Where do you live?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
      SizedBox(height: 8),
      _RadioTile(title: 'I live in Spain', subtitle: 'DNI or NIE required'),
      _RadioTile(title: 'I’m new to Spain / visitor', subtitle: 'Passport accepted'),
      SizedBox(height: 12),
      _Readonly(label: 'Country', value: 'Spain'),
      SizedBox(height: 12),
      _TextField(label: 'Region (Autonomous Community)', hint: 'e.g., Comunidad de Madrid'),
    ]);
  }
}

class _CreateAccountScreen extends StatelessWidget {
  final TextEditingController emailCtrl; final TextEditingController phoneCtrl;
  const _CreateAccountScreen({required this.emailCtrl, required this.phoneCtrl, super.key});
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Create your account', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
      const SizedBox(height: 12),
      const _TextField(label: 'First name'),
      const SizedBox(height: 12),
      const _TextField(label: 'Last name'),
      const SizedBox(height: 12),
      _TextField(controller: emailCtrl, label: 'Email'),
      const SizedBox(height: 12),
      _TextField(controller: phoneCtrl, label: 'Mobile number (Spain)', hint: '+34 6XX XXX XXX'),
      const SizedBox(height: 12),
      const _TextField(label: 'Password', obscure: true, hint: '••••••••'),
      const SizedBox(height: 8),
      SwitchListTile(value: true, onChanged: (_) {}, title: const Text('Marketing emails'), subtitle: const Text('Tips and offers by email')),
    ]);
  }
}

class _OtpScreen extends StatelessWidget {
  final ValueChanged<String> onChanged; const _OtpScreen({required this.onChanged, super.key});
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Verify your phone', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
      const SizedBox(height: 8),
      const Text('We’ve sent a 6‑digit code via SMS. This helps keep your account secure.'),
      const SizedBox(height: 12),
      _TextField(label: 'Enter 6‑digit code', maxLen: 6, onChanged: (v) => onChanged(v.replaceAll(' ', ''))),
      const SizedBox(height: 6),
      TextButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Code re‑sent'))); }, child: const Text('Resend code')),
    ]);
  }
}

class _PasscodeScreen extends StatelessWidget {
  final TextEditingController ctrl; const _PasscodeScreen({required this.ctrl, super.key});
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Create a 4‑digit passcode', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
      const SizedBox(height: 12),
      _TextField(controller: ctrl, label: 'Passcode', maxLen: 4, obscure: true),
      const SizedBox(height: 8),
      const CheckboxListTile(value: true, onChanged: null, title: Text('Require passcode for transfers over 100 EUR')),
    ]);
  }
}

class _VirtualCardScreen extends StatelessWidget {
  const _VirtualCardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Your virtual card is ready', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
      const SizedBox(height: 12),
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(colors: [Color(0xFF0F172A), Color(0xFF334155)]),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
          Text('Visa', style: TextStyle(color: Colors.white70)),
          SizedBox(height: 18),
          Text('•••• •••• •••• 2043', style: TextStyle(color: Colors.white, fontSize: 22, letterSpacing: 2)),
          SizedBox(height: 6),
          Text('EXP 12/28  ·  CVV •••', style: TextStyle(color: Colors.white70)),
          SizedBox(height: 16),
          Text('CARDHOLDER', style: TextStyle(color: Colors.white70)),
        ]),
      ),
      const SizedBox(height: 12),
      Wrap(spacing: 12, children: [
        OutlinedButton(onPressed: () {}, child: const Text('Reveal details')),
        OutlinedButton(onPressed: () {}, child: const Text('Add to Apple/Google Pay')),
      ])
    ]);
  }
}

class _DoneScreen extends StatelessWidget {
  const _DoneScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(child: Column(children: [
      const SizedBox(height: 12),
      Container(height: 64, width: 64, decoration: BoxDecoration(color: Colors.green.shade100, borderRadius: BorderRadius.circular(16)), alignment: Alignment.center, child: const Icon(Icons.check, size: 32, color: Colors.green)),
      const SizedBox(height: 12),
      const Text('You’re all set', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
      const SizedBox(height: 8),
      const Text('Your virtual card ending 2043 is active, and your physical card is ready to order.', textAlign: TextAlign.center),
    ]));
  }
}

class _PlaceholderScreen extends StatelessWidget {
  final String title; const _PlaceholderScreen({required this.title, super.key});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
    const SizedBox(height: 8),
    const Text('This step is condensed for the mock. The production flow would render full inputs and validations here.'),
  ]);
}

/// ---------- Small UI atoms ----------
class _TextField extends StatelessWidget {
  final TextEditingController? controller; final String label; final String? hint; final int? maxLen; final bool obscure; final ValueChanged<String>? onChanged;
  const _TextField({this.controller, required this.label, this.hint, this.maxLen, this.obscure = false, this.onChanged, super.key});
  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    onChanged: onChanged,
    maxLength: maxLen,
    obscureText: obscure,
    decoration: InputDecoration(labelText: label, hintText: hint),
    keyboardType: (label.contains('code') || label.contains('Passcode')) ? TextInputType.number : null,
  );
}

class _Select extends StatelessWidget {
  final String label; final List<String> items; const _Select({required this.label, required this.items, super.key});
  @override
  Widget build(BuildContext context) => DropdownButtonFormField<String>(
    value: items.first,
    decoration: InputDecoration(labelText: label),
    items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
    onChanged: (_) {},
  );
}

class _Readonly extends StatelessWidget {
  final String label; final String value; const _Readonly({required this.label, required this.value, super.key});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(label), const SizedBox(height: 6),
    TextField(enabled: false, decoration: InputDecoration(hintText: value)),
  ]);
}

class _RadioTile extends StatelessWidget {
  final String title; final String? subtitle; const _RadioTile({required this.title, this.subtitle, super.key});
  @override
  Widget build(BuildContext context) => RadioListTile<bool>(
    value: true, groupValue: true, onChanged: (_) {}, title: Text(title), subtitle: subtitle != null ? Text(subtitle!) : null,
  );
}

/// ---------- Debug Spec Drawer ----------
class _SpecDrawer extends StatelessWidget {
  final List<Map<String, Object?>> stories; final String stage; final VoidCallback onClose;
  const _SpecDrawer({required this.stories, required this.stage, required this.onClose});
  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
      right: 0, top: 0, bottom: 0, width: 420,
      child: Material(
        elevation: 12,
        color: Colors.white,
        child: Column(children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceVariant),
            child: Row(children: [
              const Icon(Icons.fact_check_outlined), const SizedBox(width: 8),
              const Expanded(child: Text('User Stories & Specs', style: TextStyle(fontWeight: FontWeight.w600))),
              IconButton(onPressed: onClose, icon: const Icon(Icons.close)),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Align(alignment: Alignment.centerLeft, child: Text('Current stage: $stage', style: const TextStyle(fontWeight: FontWeight.w600))),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: stories.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final s = stories[i];
                return ListTile(
                  title: Text(s['stage'] as String? ?? ''),
                  subtitle: Text(s['story'] as String? ?? ''),
                  leading: const Icon(Icons.bolt_outlined),
                );
              },
            ),
          )
        ]),
      ),
    );
  }
}

/// ---------- Simulated services (with small delays) ----------
Future<Map<String, dynamic>> sendOTP(String phone) async {
  await Future.delayed(const Duration(milliseconds: 400));
  return {'success': true, 'channel': 'sms', 'to': phone, 'code': '123456'};
}

Future<Map<String, dynamic>> submitKYC(Map<String, dynamic> payload) async {
  await Future.delayed(const Duration(milliseconds: 600));
  return {'status': 'approved', 'pep': false, 'sanctions': false};
}

Future<Map<String, dynamic>> issueVirtualCard(String name) async {
  await Future.delayed(const Duration(milliseconds: 500));
  return {'last4': '2043', 'scheme': 'Visa', 'nameOnCard': name.isEmpty ? 'CARDHOLDER' : name};
}

Future<Map<String, dynamic>> orderPhysicalCard(Map<String, dynamic> address) async {
  await Future.delayed(const Duration(milliseconds: 700));
  return {'etaDays': 5, 'courier': 'Correos Express', 'tracking': 'RX12345ES'};
}
