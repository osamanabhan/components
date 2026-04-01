import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_sizes.dart';
import '../../theme/app_strings.dart';

class SsssCodedPage extends StatelessWidget {
  const SsssCodedPage({super.key});

  static const _cards = <_SsssCardData>[
    _SsssCardData(
      title: AppStrings.ssssCardTitle1,
      subtitle: AppStrings.ssssCardSubtitle1,
      isSuccess: true,
    ),
    _SsssCardData(
      title: AppStrings.ssssCardTitle2,
      subtitle: AppStrings.ssssCardSubtitle2,
      isSuccess: true,
    ),
    _SsssCardData(
      title: AppStrings.ssssCardTitle3,
      subtitle: AppStrings.ssssCardSubtitle3,
      isSuccess: true,
    ),
    _SsssCardData(
      title: AppStrings.ssssCardTitle4,
      subtitle: AppStrings.ssssCardSubtitle4,
      isSuccess: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.ssssBackground,
      appBar: AppBar(
        title: Text(
          AppStrings.ssssTitle,
          style: theme.textTheme.titleLarge?.copyWith(
            color: AppColors.ssssTextPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.ssssBackground,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.ssssPagePadding),
        child: ListView.separated(
          itemCount: _cards.length,
          separatorBuilder: (_, _) =>
              const SizedBox(height: AppSizes.ssssCardGap),
          itemBuilder: (context, index) {
            return _SsssCard(
              data: _cards[index],
              theme: theme,
            );
          },
        ),
      ),
    );
  }
}

class _SsssCardData {
  const _SsssCardData({
    required this.title,
    required this.subtitle,
    required this.isSuccess,
  });

  final String title;
  final String subtitle;
  final bool isSuccess;
}

class _SsssCard extends StatelessWidget {
  const _SsssCard({required this.data, required this.theme});

  final _SsssCardData data;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.ssssCardHeight,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.ssssCard,
          borderRadius: BorderRadius.circular(AppSizes.ssssCardRadius),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.ssssCardInnerPadding),
          child: Row(
            children: [
              Expanded(
                child: _CardText(
                  title: data.title,
                  subtitle: data.subtitle,
                  theme: theme,
                ),
              ),
              _StatusIcon(
                isSuccess: data.isSuccess,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CardText extends StatelessWidget {
  const _CardText({
    required this.title,
    required this.subtitle,
    required this.theme,
  });

  final String title;
  final String subtitle;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleMedium?.copyWith(
            color: AppColors.ssssTextPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: AppColors.ssssTextSecondary,
          ),
        ),
      ],
    );
  }
}

class _StatusIcon extends StatelessWidget {
  const _StatusIcon({required this.isSuccess});

  final bool isSuccess;

  @override
  Widget build(BuildContext context) {
    final color = isSuccess ? AppColors.ssssSuccess : AppColors.ssssTextSecondary;

    return Icon(
      Icons.check_circle_outline_rounded,
      size: AppSizes.ssssStatusIconSize,
      color: color,
    );
  }
}

