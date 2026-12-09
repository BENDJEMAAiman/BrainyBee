import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mobile_app_project/BrainyBee/routines/habits/business_logic/habit_cubit.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/business_logic/habit_state.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/data/habit_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/presentation/pages/habits_screen.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

/// The Habits page.
///
/// Creates the HabitCubit, provides the repository,
/// and connects the Cubit's state to HabitsScreen.
class HabitsPage extends StatelessWidget {
  const HabitsPage({
    super.key,
    required this.repository,
  });

  final HabitRepository repository;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HabitCubit>(
      create: (_) => HabitCubit(repository: repository)..start(),
      child: const _HabitsView(),
    );
  }
}

class _HabitsView extends StatefulWidget {
  const _HabitsView();

  @override
  State<_HabitsView> createState() => _HabitsViewState();
}

class _HabitsViewState extends State<_HabitsView>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Refresh the date when the app returns from the background.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      context.read<HabitCubit>().refreshToday();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HabitCubit>();
    final l10n = AppLocalizations.of(context);

    return BlocConsumer<HabitCubit, HabitState>(
      listenWhen: (previous, current) => current.errorMessage != null,
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
            ),
          );
      },
      builder: (context, state) {
        switch (state.status) {
          case HabitStatus.loading:
            return Scaffold(
              backgroundColor: AppColors.authBackground,
              body: Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryButtonBackground,
                ),
              ),
            );

          case HabitStatus.failure:
            return Scaffold(
              backgroundColor: AppColors.authBackground,
              body: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.habitsLoadError,
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppColors.headingLarge,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: cubit.start,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            AppColors.primaryButtonBackground,
                        foregroundColor: AppColors.primaryButtonText,
                        elevation: 0,
                      ),
                      child: Text(l10n.habitsTryAgain),
                    ),
                  ],
                ),
              ),
            );

          case HabitStatus.ready:
            return HabitsScreen(
              habits: state.habits,
              today: state.today,
              onDayToggled: (habit, day, done) =>
                  cubit.toggleDay(habit.id, day, done),
              onAddHabit: cubit.addHabit,
              onEditHabit: (habit, name, iconKey) =>
                  cubit.editHabit(habit.id, name, iconKey),
              onDeleteHabit: (habit) =>
                  cubit.deleteHabit(habit.id),
            );
        }
      },
    );
  }
}