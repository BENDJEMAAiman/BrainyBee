import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:mobile_app_project/BrainyBee/habits/data/habit_repository.dart';
import 'package:mobile_app_project/BrainyBee/hub/business_logic/hub_cubit.dart';
import 'package:mobile_app_project/BrainyBee/hub/business_logic/hub_state.dart';
import 'package:mobile_app_project/BrainyBee/hub/presentation/hub_screen.dart';
import 'package:mobile_app_project/BrainyBee/studies/data/studies_respository.dart';

import 'package:mobile_app_project/core/theme/app_colors.dart';

class HubPage extends StatelessWidget {
  const HubPage({
    super.key,
    required this.habitRepository,
    required this.studiesRepository,
    required this.onOpenHabits,
    required this.onOpenStudies,
    required this.onStartFocus,
  });

  final HabitRepository habitRepository;
  final StudiesRepository studiesRepository;
  final VoidCallback onOpenHabits;
  final VoidCallback onOpenStudies;
  final VoidCallback onStartFocus;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HubCubit>(
      create: (_) => HubCubit(
        habitRepository: habitRepository,
        studiesRepository: studiesRepository,
      )..start(),
      child: _HubView(
        onOpenHabits: onOpenHabits,
        onOpenStudies: onOpenStudies,
        onStartFocus: onStartFocus,
      ),
    );
  }
}

class _HubView extends StatefulWidget {
  const _HubView({
    required this.onOpenHabits,
    required this.onOpenStudies,
    required this.onStartFocus,
  });

  final VoidCallback onOpenHabits;
  final VoidCallback onOpenStudies;
  final VoidCallback onStartFocus;

  @override
  State<_HubView> createState() => _HubViewState();
}

class _HubViewState extends State<_HubView> with WidgetsBindingObserver {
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

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      context.read<HubCubit>().refreshNow();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HubCubit>();

    return BlocBuilder<HubCubit, HubState>(
      builder: (context, state) {
        switch (state.status) {
          case HubStatus.loading:
            return Scaffold(
              backgroundColor: AppColors.background,
              body: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        color: AppColors.buttercreamSoft,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        '🐝',
                        style: TextStyle(fontSize: 42),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Getting your day ready...',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            );

          case HubStatus.failure:
            return Scaffold(
              backgroundColor: AppColors.background,
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 76,
                        height: 76,
                        decoration: BoxDecoration(
                          color: AppColors.buttercreamSoft,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.cloud_off_rounded,
                          size: 36,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Could not load your day.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Please try again.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: cubit.start,
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text(
                          'Try again',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.onPrimary,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 13,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );

          case HubStatus.ready:
            return HubScreen(
              summary: state.summary,
              updates: state.updates,
              stats: state.stats,
              now: state.now,
              onOpenHabits: widget.onOpenHabits,
              onOpenStudies: widget.onOpenStudies,
              onStartFocus: widget.onStartFocus,
            );
        }
      },
    );
  }
}