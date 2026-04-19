import 'package:flutter/material.dart';

class ConversionCard extends StatelessWidget {
  final String label;
  final String value;
  final List<String> units;
  final Function(String?) onUnitChanged;
  final Function(String)? onValueChanged;
  final bool isInput;

  const ConversionCard({
    super.key,
    required this.label,
    required this.value,
    required this.units,
    required this.onUnitChanged,
    this.onValueChanged,
    this.isInput = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isInput ? Colors.white : theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isInput ? theme.colorScheme.outlineVariant : Colors.transparent,
        ),
        boxShadow: isInput 
          ? [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))]
          : [],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label.toUpperCase(),
                style: theme.textTheme.labelLarge?.copyWith(
                  letterSpacing: 1.2,
                  color: theme.colorScheme.secondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: theme.colorScheme.outlineVariant),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: value,
                    icon: const Icon(Icons.keyboard_arrow_down_rounded),
                    items: units.map((u) => DropdownMenuItem(value: u, child: Text(u))).toList(),
                    onChanged: onUnitChanged,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (isInput)
            TextField(
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              style: theme.textTheme.displaySmall?.copyWith(fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                hintText: '0.00',
                border: InputBorder.none,
              ),
              onChanged: onValueChanged,
            )
          else
            Text(
              value == '0.00' ? '0.00' : value,
              style: theme.textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
        ],
      ),
    );
  }
}
