import 'package:flutter/material.dart';
import '../data/menu_data.dart';
import '../main.dart' show CoffeeColors;

class ShopInfoPage extends StatelessWidget {
  const ShopInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Us')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
        child: Column(
          children: [
            _ShopLogo(),
            const SizedBox(height: 18),
            _ShopName(),
            const SizedBox(height: 4),
            _ShopTagline(),
            const SizedBox(height: 28),
            _InfoCard(),
          ],
        ),
      ),
    );
  }
}

class _ShopLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: CoffeeColors.gold, width: 3),
        boxShadow: [
          BoxShadow(
            color: CoffeeColors.espresso.withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.network(
          shopLogoUrl,
          width: 120,
          height: 120,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            width: 120,
            height: 120,
            color: CoffeeColors.latte.withValues(alpha: 0.3),
            child: const Icon(
              Icons.local_cafe_rounded,
              size: 52,
              color: CoffeeColors.mocha,
            ),
          ),
        ),
      ),
    );
  }
}

class _ShopName extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Text(
      shopName,
      style: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        fontFamily: 'Georgia',
        color: CoffeeColors.textDark,
        letterSpacing: 0.5,
      ),
    );
  }
}

class _ShopTagline extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Text(
      'Premium Roastery & Bakery',
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: CoffeeColors.textMuted,
        letterSpacing: 1.2,
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: CoffeeColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: CoffeeColors.latte.withValues(alpha: 0.35)),
        boxShadow: [
          BoxShadow(
            color: CoffeeColors.espresso.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          _InfoRow(icon: Icons.location_on_rounded, text: shopAddress),
          const _InfoDivider(),
          _InfoRow(icon: Icons.access_time_rounded, text: shopOpenHours),
          const _InfoDivider(),
          _InfoRow(icon: Icons.phone_rounded, text: shopContact),
        ],
      ),
    );
  }
}

class _InfoDivider extends StatelessWidget {
  const _InfoDivider();

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      color: CoffeeColors.latte.withValues(alpha: 0.35),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: CoffeeColors.gold),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              text,
              textAlign: TextAlign.left,
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
                color: CoffeeColors.textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
