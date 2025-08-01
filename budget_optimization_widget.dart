import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class BudgetOptimizationWidget extends StatelessWidget {
  final Map<String, dynamic> budgetData;
  final VoidCallback? onOptimize;

  const BudgetOptimizationWidget({
    super.key,
    required this.budgetData,
    this.onOptimize,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context, colorScheme),
          _buildComparisonChart(context, colorScheme),
          _buildOptimizationDetails(context, colorScheme),
          _buildActionButton(context, colorScheme),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ColorScheme colorScheme) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.all(4.w),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              color: AppTheme.successLight.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: CustomIconWidget(
              iconName: 'account_balance_wallet',
              color: AppTheme.successLight,
              size: 24,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Budget Optimization",
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "Potential monthly savings: ${budgetData["potentialSavings"]}",
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.successLight,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
            decoration: BoxDecoration(
              color: AppTheme.successLight.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              "${budgetData["improvementPercentage"]}% better",
              style: theme.textTheme.labelSmall?.copyWith(
                color: AppTheme.successLight,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonChart(BuildContext context, ColorScheme colorScheme) {
    final currentAllocations = budgetData["currentAllocations"] as List;
    final optimizedAllocations = budgetData["optimizedAllocations"] as List;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Current vs Optimized Allocation",
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          SizedBox(height: 2.h),
          Container(
            height: 25.h,
            child: ListView.separated(
              itemCount: currentAllocations.length,
              separatorBuilder: (context, index) => SizedBox(height: 2.h),
              itemBuilder: (context, index) {
                final current =
                    currentAllocations[index] as Map<String, dynamic>;
                final optimized =
                    optimizedAllocations[index] as Map<String, dynamic>;

                return _buildAllocationComparison(
                    context, colorScheme, current, optimized);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAllocationComparison(
    BuildContext context,
    ColorScheme colorScheme,
    Map<String, dynamic> current,
    Map<String, dynamic> optimized,
  ) {
    final theme = Theme.of(context);
    final currentPercentage = (current["percentage"] as num).toDouble();
    final optimizedPercentage = (optimized["percentage"] as num).toDouble();
    final isImprovement = optimizedPercentage != currentPercentage;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              current["category"] as String,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            if (isImprovement)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                decoration: BoxDecoration(
                  color: optimizedPercentage > currentPercentage
                      ? AppTheme.errorLight.withValues(alpha: 0.1)
                      : AppTheme.successLight.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  "${optimizedPercentage > currentPercentage ? '+' : ''}${(optimizedPercentage - currentPercentage).toStringAsFixed(1)}%",
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: optimizedPercentage > currentPercentage
                        ? AppTheme.errorLight
                        : AppTheme.successLight,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 1.h),
        // Current allocation bar
        Row(
          children: [
            SizedBox(
              width: 15.w,
              child: Text(
                "Current",
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ),
            Expanded(
              child: Container(
                height: 8,
                decoration: BoxDecoration(
                  color: colorScheme.outline.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: currentPercentage / 100,
                  child: Container(
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 2.w),
            SizedBox(
              width: 12.w,
              child: Text(
                "${currentPercentage.toStringAsFixed(1)}%",
                style: theme.textTheme.labelSmall,
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
        SizedBox(height: 0.5.h),
        // Optimized allocation bar
        Row(
          children: [
            SizedBox(
              width: 15.w,
              child: Text(
                "Optimized",
                style: theme.textTheme.labelSmall?.copyWith(
                  color: AppTheme.successLight,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(
              child: Container(
                height: 8,
                decoration: BoxDecoration(
                  color: colorScheme.outline.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: optimizedPercentage / 100,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.successLight,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 2.w),
            SizedBox(
              width: 12.w,
              child: Text(
                "${optimizedPercentage.toStringAsFixed(1)}%",
                style: theme.textTheme.labelSmall?.copyWith(
                  color: AppTheme.successLight,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOptimizationDetails(
      BuildContext context, ColorScheme colorScheme) {
    final theme = Theme.of(context);
    final recommendations = budgetData["recommendations"] as List;

    return Padding(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Key Recommendations",
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          ...recommendations
              .map((rec) => Padding(
                    padding: EdgeInsets.only(bottom: 1.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: EdgeInsets.only(top: 0.5.h, right: 2.w),
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: AppTheme.successLight,
                            shape: BoxShape.circle,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            rec as String,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.7),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ))
              .toList(),
        ],
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, ColorScheme colorScheme) {
    return Padding(
      padding: EdgeInsets.all(4.w),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onOptimize,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.successLight,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(vertical: 1.5.h),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomIconWidget(
                iconName: 'auto_fix_high',
                color: Colors.white,
                size: 20,
              ),
              SizedBox(width: 2.w),
              Text(
                "Apply Optimization",
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
