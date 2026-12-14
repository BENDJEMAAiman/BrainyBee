import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/business_logic/quote_cubit.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/presentation/widgets/hub_design.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

/// The compact quote displayed inside the Hub hero card.
/// It reads [QuoteCubit], so a BlocProvider<QuoteCubit> must exist above it.
class DailyQuoteCard extends StatelessWidget {
  const DailyQuoteCard({super.key, this.isCompact = false});

  /// Smaller padding, icon and text for small screens.
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuoteCubit, QuoteState>(
      builder: (context, state) {
        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: isCompact ? 7 : 10,
            vertical: isCompact ? 6 : 9,
          ),
          decoration: BoxDecoration(
            color: HubDesign.yellowSoft,
            borderRadius: BorderRadius.circular(13),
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
        return _QuoteMessage(
          icon: Icons.format_quote_rounded,
          message: l10n.quoteLoading,
          isCompact: isCompact,
          isLoading: true,
        );

      case QuoteStatus.failure:
        return InkWell(
          onTap: () => context.read<QuoteCubit>().load(),
          borderRadius: BorderRadius.circular(8),
          child: _QuoteMessage(
            icon: Icons.cloud_off_rounded,
            message: l10n.quoteError,
            isCompact: isCompact,
          ),
        );

      case QuoteStatus.ready:
        final quote = state.quote!;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.format_quote_rounded,
              size: isCompact ? 14 : 18,
              color: HubDesign.yellowDark,
            ),
            SizedBox(width: isCompact ? 4 : 6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    quote.text,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: isCompact ? 8.5 : 10,
                      height: 1.35,
                      fontWeight: FontWeight.w700,
                      color: HubDesign.text,
                    ),
                  ),
                  if (quote.author.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      '- ${quote.author}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: isCompact ? 8 : 9,
                        color: HubDesign.secondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        );
    }
  }
}

/// One-line layout shared by the loading and error states.
class _QuoteMessage extends StatelessWidget {
  const _QuoteMessage({
    required this.icon,
    required this.message,
    required this.isCompact,
    this.isLoading = false,
  });

  final IconData icon;
  final String message;
  final bool isLoading;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: isCompact ? 14 : 17, color: HubDesign.yellowDark),
        const SizedBox(width: 7),
        if (isLoading) ...[
          const SizedBox(
            width: 13,
            height: 13,
            child: CircularProgressIndicator(strokeWidth: 1.7),
          ),
          const SizedBox(width: 7),
        ],
        Expanded(
          child: Text(
            message,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: isCompact ? 8.5 : 10,
              color: HubDesign.secondary,
            ),
          ),
        ),
      ],
    );
  }
}