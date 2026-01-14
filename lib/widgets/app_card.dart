import 'package:flutter/material.dart';

/// A reusable card widget with consistent styling.
///
/// This is a simple wrapper around Card that adds:
/// - Consistent padding
/// - Optional title
/// - Standard styling from theme
///
/// Example usage:
/// ```dart
/// AppCard(
///   title: 'My Section',
///   child: Text('Card content here'),
/// )
/// ```
class AppCard extends StatelessWidget {
  /// Optional title displayed at the top of the card
  final String? title;

  /// The main content of the card
  final Widget child;

  /// Padding inside the card
  final EdgeInsets padding;

  const AppCard({
    super.key,
    this.title,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (title != null) ...[
              Text(
                title!,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
            ],
            child,
          ],
        ),
      ),
    );
  }
}
