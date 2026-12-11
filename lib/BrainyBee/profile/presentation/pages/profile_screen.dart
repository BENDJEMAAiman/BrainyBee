
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile_app_project/core/localization/locale_cubit.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

import '../widgets/profile_header.dart';
import '../widgets/profile_statistics.dart';
import '../widgets/xp_progress_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = AppLocalizations.of(context)!;

    return Material(
      color: const Color(0xFFF4EEE1),
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ProfileHeader(),

              SizedBox(height: 8.h),

              const ProfileStatistics(),

              SizedBox(height: 18.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: const XpProgressCard(),
              ),

              SizedBox(height: 20.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        translations.language,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 12.h),

                      BlocBuilder<LocaleCubit, Locale>(
                        builder: (context, locale) {
                          return DropdownButtonFormField<String>(
                            initialValue: locale.languageCode,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                            items: [
                              DropdownMenuItem(
                                value: 'en',
                                child: Text(translations.english),
                              ),
                              DropdownMenuItem(
                                value: 'fr',
                                child: Text(translations.french),
                              ),
                              DropdownMenuItem(
                                value: 'ar',
                                child: Text(translations.arabic),
                              ),
                            ],
                            onChanged: (value) {
                              if (value != null) {
                                context
                                    .read<LocaleCubit>()
                                    .changeLanguage(value);
                              }
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 25.h),
            ],
          ),
        ),
      ),
    );
  }
}
