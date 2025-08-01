import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class FilterChipsWidget extends StatelessWidget {
  final List<String> categories;
  final List<String> impactLevels;
  final List<String> timeframes;
  final String? selectedCategory;
  final String? selectedImpact;
  final String? selectedTimeframe;
  final ValueChanged<String?>? onCategoryChanged;
  final ValueChanged<String?>? onImpactChanged;
  final ValueChanged<String?>? onTimeframeChanged;
  final VoidCallback? onClearFilters;

  const FilterChipsWidget({
    super.key,
    required this.categories,
    required this.impactLevels,
    required this.timeframes,
    this.selectedCategory,
    this.selectedImpact,
    this.selectedTimeframe,
    this.onCategoryChanged,
    this.onImpactChanged,
    this.onTimeframeChanged,
    this.onClearFilters,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hasActiveFilters = selectedCategory != null ||
        selectedImpact != null ||
        selectedTimeframe != null;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Filter Recommendations",
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              if (hasActiveFilters)
                TextButton(
                  onPressed: onClearFilters,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomIconWidget(
                        iconName: 'clear',
                        color: colorScheme.primary,
                        size: 16,
                      ),
                      SizedBox(width: 1.w),
                      Text("Clear All"),
                    ],
                  ),
                ),
            ],
          ),
          SizedBox(height: 1.h),
          _buildFilterSection(
            context,
            colorScheme,
            "Category",
            categories,
            selectedCategory,
            onCategoryChanged,
          ),
          SizedBox(height: 1.h),
          _buildFilterSection(
            context,
            colorScheme,
            "Impact",
            impactLevels,
            selectedImpact,
            onImpactChanged,
          ),
          SizedBox(height: 1.h),
          _buildFilterSection(
            context,
            colorScheme,
            "Timeframe",
            timeframes,
            selectedTimeframe,
            onTimeframeChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection(
    BuildContext context,
    ColorScheme colorScheme,
    String title,
    List<String> options,
    String? selectedValue,
    ValueChanged<String?>? onChanged,
  ) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.labelMedium?.copyWith(
            color: colorScheme.onSurface.withValues(alpha: 0.7),
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 0.5.h),
        SizedBox(
          height: 5.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: options.length,
            separatorBuilder: (context, index) => SizedBox(width: 2.w),
            itemBuilder: (context, index) {
              final option = options[index];
              final isSelected = selectedValue == option;

              return FilterChip(
                label: Text(option),
                selected: isSelected,
                onSelected: (selected) {
                  onChanged?.call(selected ? option : null);
                },
                backgroundColor: colorScheme.surface,
                selectedColor: colorScheme.primaryContainer,
                checkmarkColor: colorScheme.primary,
                labelStyle: theme.textTheme.labelMedium?.copyWith(
                  color: isSelected
                      ? colorScheme.primary
                      : colorScheme.onSurface.withValues(alpha: 0.7),
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
                side: BorderSide(
                  color: isSelected
                      ? colorScheme.primary
                      : colorScheme.outline.withValues(alpha: 0.3),
                  width: isSelected ? 1.5 : 1,
                ),
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              );
            },
          ),
        ),
      ],
    );
  }
}
