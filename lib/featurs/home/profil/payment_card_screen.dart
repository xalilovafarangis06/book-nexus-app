import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PaymentCard {
  final String last4;
  final String expiry;
  bool isDefault;

  PaymentCard({
    required this.last4,
    required this.expiry,
    this.isDefault = false,
  });
}

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  static const Color backgroundColor = Color(0xFF141416);
  static const Color premiumGreen = Color(0xFFCFE8C0);

  final List<PaymentCard> cards = [
    PaymentCard(last4: '4322', expiry: '07/2022', isDefault: true),
    PaymentCard(last4: '1234', expiry: '07/2022'),
    PaymentCard(last4: '1234', expiry: '07/2022'),
    PaymentCard(last4: '1234', expiry: '07/2022'),
  ];

  void _setDefault(int index) {
    setState(() {
      for (var i = 0; i < cards.length; i++) {
        cards[i].isDefault = i == index;
      }
    });
  }

  void _deleteCard(int index) {
    setState(() => cards.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    _buildHeaderRow(),
                    const SizedBox(height: 20),
                    ...List.generate(
                      cards.length,
                      (index) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _buildCardTile(index),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            _buildAddPaymentButton(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: Colors.white,
              size: 18,
            ),
            onPressed: () => Navigator.maybePop(context),
          ),
          const Text(
            'Account',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Payment',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        OutlinedButton.icon(
          onPressed: () {
            context.push('/Addpaymentmethodscreen');
          },
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: const BorderSide(color: Colors.white24),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          icon: const Text(
            'Add a card',
            style: TextStyle(color: Colors.white, fontSize: 13),
          ),
          label: const Icon(Icons.add, size: 16, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildCardTile(int index) {
    final card = cards[index];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: card.isDefault ? premiumGreen : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: card.isDefault ? null : Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          _buildCardIcon(card.isDefault),
          const SizedBox(width: 10),
          Text(
            '**** ${card.last4}',
            style: TextStyle(
              color: card.isDefault ? Colors.black : Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            card.expiry,
            style: TextStyle(
              color: card.isDefault ? Colors.black54 : Colors.white38,
              fontSize: 13,
            ),
          ),
          const Spacer(),
          if (card.isDefault)
            const Text(
              'Default',
              style: TextStyle(
                color: Colors.black,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            )
          else
            const SizedBox.shrink(),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => _setDefault(index),
            child: Icon(
              card.isDefault ? Icons.check_circle : Icons.radio_button_off,
              color: card.isDefault ? Colors.black : Colors.white54,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          GestureDetector(
            onTap: () => _deleteCard(index),
            child: Icon(
              Icons.delete_outline,
              color: card.isDefault ? Colors.black : Colors.white54,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardIcon(bool isDefault) {
    if (isDefault) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(4),
        ),
        child: const Text(
          'VISA',
          style: TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
    }
    return Container(
      width: 28,
      height: 18,
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildAddPaymentButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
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
          icon: const Icon(Icons.add_circle_outline, size: 20),
          label: const Text(
            'Add New Payment Method',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ),
      ),
    );
  }
}
