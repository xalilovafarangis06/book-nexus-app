import 'package:flutter/material.dart';

class PremiumPlanDetailsScreen extends StatelessWidget {
  const PremiumPlanDetailsScreen({super.key});

  static const Color backgroundColor = Color(0xFF141416);
  static const Color premiumGreen = Color(0xFFCFE8C0);
  static const Color premiumCardColor = Color(0xFF2A2B4A);

  final List<Map<String, dynamic>> features = const [
    {'label': 'Unlimied Hacks', 'free': 'Limited'},
    {'label': 'Personalised content', 'free': null},
    {'label': 'Collecion challenges', 'free': null},
    {'label': 'Unlimited boards', 'free': null},
    {'label': 'Streak repair', 'free': null},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    _buildTitle(),
                    const SizedBox(height: 12),
                    _buildSubtitle(),
                    const SizedBox(height: 20),
                    _buildComparisonBox(),
                    const SizedBox(height: 24),
                    _buildTermsText(),
                    const SizedBox(height: 24),
                    _buildHomeIndicator(),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Text(
        'premium plan details',
        style: TextStyle(color: Colors.white54, fontSize: 12),
      ),
    );
  }

  Widget _buildTitle() {
    return const Text(
      'Try Book Nexus Premmium',
      style: TextStyle(
        color: Colors.white,
        fontSize: 28,
        fontWeight: FontWeight.w800,
        height: 1.2,
      ),
    );
  }

  Widget _buildSubtitle() {
    return const Text(
      'Ulimited insights from books, courses documentaries, and podcasts.',
      style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.4),
    );
  }

  Widget _buildComparisonBox() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.blueAccent.withOpacity(0.6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Limited time offer today',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          _buildFeatureTable(),
          const SizedBox(height: 20),
          _buildStartTrialButton(),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'only \$79.99/year',
              style: TextStyle(color: Colors.white54, fontSize: 13),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: TextButton(
              onPressed: () {},
              child: const Text(
                'VIEW ALL PLANS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureTable() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Labels + Free column
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    flex: 2,
                    child: Text(
                      'What you get',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'Free',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ...features.map((f) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Text(
                            f['label'] as String,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Center(
                            child: f['free'] == null
                                ? const Icon(Icons.close,
                                    color: Colors.white38, size: 16)
                                : Text(
                                    f['free'] as String,
                                    style: const TextStyle(
                                      color: Colors.white38,
                                      fontSize: 12,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  )),
            ],
          ),
        ),
        const SizedBox(width: 8),
        // Premium column card
        Expanded(
          flex: 2,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            decoration: BoxDecoration(
              color: premiumCardColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: premiumGreen, width: 1.2),
            ),
            child: Column(
              children: [
                const Text(
                  'Premium',
                  style: TextStyle(
                    color: premiumGreen,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                ...List.generate(
                  features.length,
                  (index) => const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Icon(Icons.check, color: Colors.white, size: 16),
                  ),
                ),
                const Text(
                  '1/month',
                  style: TextStyle(color: Colors.white54, fontSize: 11),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStartTrialButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: premiumGreen,
          foregroundColor: Colors.black,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        child: const Text(
          'Start 3-day free trail now',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
    );
  }

  Widget _buildTermsText() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your membership starts as soon as you set up payment and '
          'subscribe. Your monthly charge will occur on the last day of '
          'the current billing period. We\'ll renew your membership for '
          'you can manage your subscription or turn off auto-renewal '
          'under accounts setting.',
          style: TextStyle(color: Colors.white38, fontSize: 12, height: 1.5),
        ),
        SizedBox(height: 12),
        Text(
          'By continuing, you are agreeing to these terms. See the '
          'privacy statement and restrictions.',
          style: TextStyle(color: Colors.white38, fontSize: 12, height: 1.5),
        ),
      ],
    );
  }

  Widget _buildHomeIndicator() {
    return Center(
      child: Container(
        width: 120,
        height: 4,
        decoration: BoxDecoration(
          color: Colors.white38,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}