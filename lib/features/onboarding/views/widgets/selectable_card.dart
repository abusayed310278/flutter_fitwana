import 'package:flutter/material.dart';
import '../../views/constants.dart'; // We'll create this file next

class SelectableCard extends StatelessWidget {
  final String text;
  final String? subtitle;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback onTap;
  final bool showIcon;
  final bool isVertical;

  const SelectableCard({
    Key? key,
    required this.text,
    this.subtitle,
    this.icon,
    required this.isSelected,
    required this.onTap,
    this.showIcon = true,
    this.isVertical = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryLightColor : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? kPrimaryColor : Colors.grey[300]!, width: 1.5),
          boxShadow: [
            if (!isSelected) BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 3)),
          ],
        ),
        child: isVertical ? _buildVerticalLayout() : _buildHorizontalLayout(),
      ),
    );
  }

  Widget _buildHorizontalLayout() {
    return Row(
      mainAxisSize: MainAxisSize.min, // Allows the card to shrink-wrap its content
      children: [
        if (showIcon && icon != null) ...[
          CircleAvatar(backgroundColor: kPrimaryLightColor, child: Icon(icon, color: kPrimaryColor)),
          const SizedBox(width: 12),
        ],
        // Flexible allows the text to take up space but not overflow
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(subtitle!, style: const TextStyle(fontSize: 14, color: Colors.black54)),
              ]
            ],
          ),
        ),
        const SizedBox(width: 12),
        if (isSelected)
          const CircleAvatar(radius: 12, backgroundColor: kPrimaryColor, child: Icon(Icons.check, color: Colors.white, size: 16))
        else
          CircleAvatar(radius: 12, backgroundColor: Colors.grey[300]),
      ],
    );
  }

  Widget _buildVerticalLayout() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (isSelected)
              const CircleAvatar(radius: 12, backgroundColor: kPrimaryColor, child: Icon(Icons.check, color: Colors.white, size: 16))
            else
              CircleAvatar(radius: 12, backgroundColor: Colors.grey[300]),
          ],
        ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) Icon(icon, size: 32, color: isSelected ? kPrimaryColor : Colors.black87),
              const SizedBox(height: 8),
              Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
            ],
          ),
        ),
      ],
    );
  }
}