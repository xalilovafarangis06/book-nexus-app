import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PremiumPlans extends StatefulWidget {
  const PremiumPlans({super.key});

  @override
  State<PremiumPlans> createState() => _Prem();
}

class _Prem extends State<PremiumPlans> {
  static const Color backgroundColor = Color(0xFF141416);
  static const Color cardColor = Color(0xFF2A2B4A);
  static const Color premiumGreen = Color(0xFFCFE8C0);

  int selectedPlan = 1; // 0 = monthly, 1 = yearly (default selected)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              _buildTitle(),
              const SizedBox(height: 12),
              _buildSubtitle(),
              const SizedBox(height: 24),
              InkWell(
                onTap: () {
                  context.push('/Premiumplandetailsscreen');
                },
                child: const Text(
                  'All Premium Plans',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _buildPlanCards(),
              const SizedBox(height: 24),
              _buildStartTrialButton(),
              const SizedBox(height: 16),
              _buildNoThanksButton(),
              const SizedBox(height: 24),
              _buildTermsText(),
              const SizedBox(height: 24),
              _buildHomeIndicator(),
              const SizedBox(height: 8),
            ],
          ),
        ),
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

  Widget _buildPlanCards() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _buildPlanCard(
            index: 0,
            label: 'Monthly',
            price: 'USD 60.00',
            description: 'Billed & recurring\nmonthly\nCancel anytime',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildPlanCard(
            index: 1,
            label: 'Monthly',
            price: 'USD 90.00',
            description: 'Billed & recurring\nmonthly\nCancel anytime',
            badge: 'Save 75%',
          ),
        ),
      ],
    );
  }

  Widget _buildPlanCard({
    required int index,
    required String label,
    required String price,
    required String description,
    String? badge,
  }) {
    final isSelected = selectedPlan == index;

    return GestureDetector(
      onTap: () => setState(() => selectedPlan = index),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Container(
            margin: EdgeInsets.only(top: badge != null ? 12 : 0),
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isSelected ? premiumGreen : Colors.transparent,
                width: 1.5,
              ),
            ),
            child: Column(
              children: [
                Text(
                  label,
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 6),
                Text(
                  price,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected ? premiumGreen : Colors.transparent,
                    border: Border.all(
                      color: isSelected ? premiumGreen : Colors.white30,
                    ),
                  ),
                  child: isSelected
                      ? const Icon(Icons.check, size: 14, color: Colors.black)
                      : null,
                ),
              ],
            ),
          ),
          if (badge != null)
            Positioned(
              top: -2,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: premiumGreen,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  badge,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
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

  Widget _buildNoThanksButton() {
    return Center(
      child: TextButton(
        onPressed: () => Navigator.maybePop(context),
        child: const Text(
          'NO THANKS',
          style: TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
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
