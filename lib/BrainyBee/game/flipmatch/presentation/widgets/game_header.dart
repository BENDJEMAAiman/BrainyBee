
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobile_app_project/BrainyBee/home/presentation/widgets/sub_header.dart';
import 'package:mobile_app_project/core/constants/app_assets.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

class GameHeader extends StatelessWidget {
  const GameHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              AppAssets.brainyIcon,
              width: 28.w,
              height: 28.h,
              fit: BoxFit.contain,
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Brainy',
                        style: TextStyle(
                          fontSize: 25.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.amberMain,
                        ),
                      ),
                      TextSpan(
                        text: 'Bee',
                        style: TextStyle(
                          fontSize: 25.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.brainyLogo,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(width: 8.w),
            SvgPicture.asset(
              AppAssets.flameIcon,
              width: 24.w,
              height: 24.h,
              fit: BoxFit.contain,
            ),
            SizedBox(width: 8.w),
            SvgPicture.asset(
              AppAssets.heartIcon,
              width: 24.w,
              height: 24.h,
              fit: BoxFit.contain,
            ),
          ],
        ),
        SizedBox(height: 24.h),
        SubHeader(
          title: l10n.gameTitle,
          subtitle: l10n.gameSubtitle,
        ),
      ],
    );
  }
}
