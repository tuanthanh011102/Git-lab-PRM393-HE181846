// widgets/action_buttons_row.dart
// Widget hàng nút hành động: Favorite / Rate / Share

import 'package:flutter/material.dart';

class ActionButtonsRow extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onRate;
  final VoidCallback onShare;

  const ActionButtonsRow({
    super.key,
    required this.isFavorite,
    required this.onFavoriteToggle,
    required this.onRate,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _ActionButton(
          icon: isFavorite ? Icons.favorite : Icons.favorite_border,
          label: 'Favorite',
          color: isFavorite ? Colors.red : null,
          onTap: onFavoriteToggle,
        ),
        _ActionButton(
          icon: Icons.star_border,
          label: 'Rate',
          onTap: onRate,
        ),
        _ActionButton(
          icon: Icons.share,
          label: 'Share',
          onTap: onShare,
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          children: [
            Icon(icon, color: color ?? Theme.of(context).iconTheme.color),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}