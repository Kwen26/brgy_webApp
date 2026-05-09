import 'package:flutter/material.dart';

class RoleTab extends StatelessWidget {
  final String label;
  final bool isActive;
  final Color primaryBlue;
  final VoidCallback onTap;

  const RoleTab({
    super.key,
    required this.label,
    required this.isActive,
    required this.primaryBlue,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          color: isActive ? primaryBlue.withOpacity(0.10) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isActive ? primaryBlue : const Color(0xFFD1D5DB),
            width: 1.5,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
              color: isActive ? primaryBlue : const Color(0xFF6B7280),
            ),
          ),
        ),
      ),
    );
  }
}