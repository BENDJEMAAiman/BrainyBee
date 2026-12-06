import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/data/habit_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/business_logic/hub_cubit.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/business_logic/hub_state.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/business_logic/quote_cubit.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/data/quote_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/presentation/pages/hub_screen.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/data/studies_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/data/timer_repository.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';

class HubPage extends StatelessWidget {
  const HubPage({
    super.key,
    required this.habitRepository,
    required this.studiesRepository,
    required this.timerRepository,
    required this.quoteRepository,
    required this.onOpenHabits,
    required this.onOpenStudies,
    required this.onStartFocus,
  });

  final HabitRepository habitRepository;
  final StudiesRepository studiesRepository;
  final TimerRepository timerRepository;
  final QuoteRepository quoteRepository;

  final VoidCallback onOpenHabits;
  final VoidCallback onOpenStudies;
  final VoidCallback onStartFocus;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HubCubit>(
          create: (_) => HubCubit(
            habitRepository: habitRepository,
            studiesRepository: studiesRepository,
            timerRepository: timerRepository,
          )..start(),
        ),
        BlocProvider<QuoteCubit>(
          create: (_) => QuoteCubit(quoteRepository)..load(),
        ),
      ],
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
              backgroundColor: AppColors.authBackground,
              body: const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryButtonBackground,
                ),
              ),
            );

          case HubStatus.failure:
            return Scaffold(
              backgroundColor: AppColors.authBackground,
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.cloud_off_rounded,
                        size: 42,
                        color: AppColors.textFieldLabel,
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'Could not load your day.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: AppColors.headingLarge,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Please try again.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textFieldLabel,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: cubit.start,
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Try again'),
                      ),
                    ],
                  ),
                ),
              ),
            );

          case HubStatus.ready:
            return HubScreen(
              summary: state.summary,
              stats: state.stats,
              sessions: state.sessions,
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