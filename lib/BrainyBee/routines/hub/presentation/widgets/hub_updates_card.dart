
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/model/hub_updates.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';

class LatestUpdatesCard extends StatelessWidget {
  const LatestUpdatesCard({
    super.key,
    required this.updates,
    required this.onOpenHabits,
    required this.onOpenStudies,
  });

  final List<HubUpdate> updates;
  final VoidCallback onOpenHabits;
  final VoidCallback onOpenStudies;

  void _open(HubUpdate update) {
    if (update.target == UpdateTarget.habits) {
      onOpenHabits();
    } else if (update.target == UpdateTarget.studies) {
      onOpenStudies();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.buttonPrimary,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: AppColors.textFieldBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.textFieldBackground,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.notifications_active_rounded,
                    size: 20,
                    color: AppColors.headingLarge,
                  ),
                ),
                const SizedBox(width: 11),
                const Expanded(
                  child: Text(
                    'Latest updates',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: AppColors.headingLarge,
                    ),
                  ),
                ),
                if (updates.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.authBackground,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${updates.length}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textFieldLabel,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            if (updates.isEmpty)
              Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: AppColors.authBackground,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline_rounded,
                      color: AppColors.primaryButtonBackground,
                      size: 19,
                    ),
                    SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        'You are all caught up!',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textFieldLabel,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            else
              for (var i = 0; i < updates.length; i++) ...[
                _UpdateRow(
                  update: updates[i],
                  onTap: () => _open(updates[i]),
                ),
                if (i < updates.length - 1) const SizedBox(height: 9),
              ],
          ],
        ),
      ),
    );
  }
}

class _ToneStyle {
  const _ToneStyle({
    required this.background,
    required this.border,
    required this.iconColor,
    required this.icon,
  });

  final Color background;
  final Color border;
  final Color iconColor;
  final IconData icon;
}

_ToneStyle _styleFor(UpdateTone tone) {
  switch (tone) {
    case UpdateTone.alert:
      return _ToneStyle(
        background: AppColors.brainyRed.withValues(alpha: 0.10),
        border: AppColors.brainyRed.withValues(alpha: 0.30),
        iconColor: AppColors.brainyRed,
        icon: Icons.priority_high_rounded,
      );
    case UpdateTone.info:
      return const _ToneStyle(
        background: AppColors.textFieldBackground,
        border: AppColors.textFieldBorder,
        iconColor: AppColors.headingLarge,
        icon: Icons.lightbulb_outline_rounded,
      );
    case UpdateTone.success:
      return _ToneStyle(
        background: AppColors.authBackground,
        border: AppColors.primaryButtonBackground.withValues(alpha: 0.45),
        iconColor: AppColors.brainyLogo,
        icon: Icons.check_circle_outline_rounded,
      );
  }
}

class _UpdateRow extends StatelessWidget {
  const _UpdateRow({
    required this.update,
    required this.onTap,
  });

  final HubUpdate update;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final style = _styleFor(update.tone);
    final tappable = update.target != UpdateTarget.none;

    return Material(
      color: style.background,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: style.border),
      ),
      child: InkWell(
        onTap: tappable ? onTap : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 13,
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.buttonPrimary.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  style.icon,
                  size: 18,
                  color: style.iconColor,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Text(
                  update.text,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.35,
                    fontWeight: FontWeight.w700,
                    color: AppColors.headingLarge,
                  ),
                ),
              ),
              if (tappable) ...[
                const SizedBox(width: 6),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: AppColors.textFieldLabel,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
