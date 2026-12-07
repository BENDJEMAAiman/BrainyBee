import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/business_logic/quote_cubit.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/presentation/widgets/hub_design.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

/// The "Quote of the day" card on the hub. It reads [QuoteCubit], so a
/// BlocProvider<QuoteCubit> must exist above it (HubPage provides it).
/// Texts come from the .arb files (English / Arabic).
class DailyQuoteCard extends StatelessWidget {
  const DailyQuoteCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuoteCubit, QuoteState>(
      builder: (context, state) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: HubDesign.blueSoft,
            borderRadius: BorderRadius.circular(21),
          ),
          child: _content(context, state),
        );
      },
    );
  }

  Widget _content(BuildContext context, QuoteState state) {
    final l10n = AppLocalizations.of(context);

    switch (state.status) {
      case QuoteStatus.loading:
        return Row(
          children: [
            const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: 10),
            Text(
              l10n.quoteLoading,
              style: const TextStyle(fontSize: 12, color: HubDesign.secondary),
            ),
          ],
        );

      case QuoteStatus.failure:
        return InkWell(
          onTap: () => context.read<QuoteCubit>().load(),
          child: Row(
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                size: 18,
                color: HubDesign.secondary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.quoteError,
                  style: const TextStyle(
                    fontSize: 12,
                    color: HubDesign.secondary,
                  ),
                ),
              ),
            ],
          ),
        );

      case QuoteStatus.ready:
        final quote = state.quote!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.quoteOfTheDay,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                color: HubDesign.blue,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              quote.text,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: HubDesign.text,
              ),
            ),
            if (quote.author.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                '- ${quote.author}',
                style: const TextStyle(
                  fontSize: 11,
                  color: HubDesign.secondary,
                ),
              ),
            ],
          ],
        );
    }
  }
}