import 'package:flutter/material.dart';
import '../models/food_item.dart';
import '../main.dart' show CoffeeColors;

class FoodListView extends StatelessWidget {
  final List<FoodItem> items;

  const FoodListView({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      itemCount: items.length,
      itemBuilder: (context, index) => _FoodCard(food: items[index]),
    );
  }
}

class _FoodCard extends StatelessWidget {
  final FoodItem food;

  const _FoodCard({required this.food});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: CoffeeColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: CoffeeColors.latte.withValues(alpha: 0.35)),
        boxShadow: [
          BoxShadow(
            color: CoffeeColors.espresso.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          _FoodImage(imageUrl: food.imageUrl),
          const SizedBox(width: 14),
          Expanded(child: _FoodName(name: food.name)),
          const SizedBox(width: 10),
          _PriceTag(price: food.price),
        ],
      ),
    );
  }
}

class _FoodImage extends StatelessWidget {
  final String imageUrl;

  const _FoodImage({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(
        imageUrl,
        width: 76,
        height: 76,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return _placeholder(
            child: const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: CoffeeColors.gold,
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => _placeholder(
          child: const Icon(
            Icons.coffee_rounded,
            size: 28,
            color: CoffeeColors.textMuted,
          ),
        ),
      ),
    );
  }

  Widget _placeholder({required Widget child}) {
    return Container(
      width: 76,
      height: 76,
      color: CoffeeColors.latte.withValues(alpha: 0.2),
      child: Center(child: child),
    );
  }
}

class _FoodName extends StatelessWidget {
  final String name;

  const _FoodName({required this.name});

  @override
  Widget build(BuildContext context) {
    return Text(
      name,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        fontFamily: 'Georgia',
        color: CoffeeColors.textDark,
        height: 1.3,
      ),
    );
  }
}

class _PriceTag extends StatelessWidget {
  final double price;

  const _PriceTag({required this.price});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: CoffeeColors.gold.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        '฿${price.toStringAsFixed(0)}',
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w800,
          color: CoffeeColors.mocha,
        ),
      ),
    );
  }
}
