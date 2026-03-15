import 'package:flutter/material.dart';
import '../../../config/theme/app_dimensions.dart';
import '../../../config/theme/app_text_styles.dart';
import '../media/bm_avatar.dart';

/// Barre supérieure — avatar + salutation + actions droite.
/// Correspond à `.topbar` dans les wireframes.
class BmTopBar extends StatelessWidget {
  const BmTopBar({
    super.key,
    required this.greeting,
    required this.name,
    this.initials,
    this.avatarImageUrl,
    this.actions = const [],
  });

  final String greeting;
  final String name;
  final String? initials;
  final String? avatarImageUrl;
  /// Actions à droite (BmIconButton, BmBadge…)
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 14),
      child: Row(
        children: [
          // Gauche — avatar + salutation
          BmAvatar(initials: initials ?? name.substring(0, 2).toUpperCase(), imageUrl: avatarImageUrl),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(greeting, style: AppTextStyles.greetingSub(context)),
                Text(name, style: AppTextStyles.greetingName(context)),
              ],
            ),
          ),
          // Droite — actions
          if (actions.isNotEmpty)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: actions
                  .expand((w) => [w, const SizedBox(width: AppDimensions.topBarIconGap)])
                  .toList()
                ..removeLast(),
            ),
        ],
      ),
    );
  }
}
