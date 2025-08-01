import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/ai_confidence_header_widget.dart';
import './widgets/budget_optimization_widget.dart';
import './widgets/filter_chips_widget.dart';
import './widgets/investment_opportunity_widget.dart';
import './widgets/recommendation_card_widget.dart';
import './widgets/tax_strategy_widget.dart';

class AiRecommendations extends StatefulWidget {
  const AiRecommendations({super.key});

  @override
  State<AiRecommendations> createState() => _AiRecommendationsState();
}

class _AiRecommendationsState extends State<AiRecommendations>
    with TickerProviderStateMixin {
  late TabController _tabController;
  bool _isRefreshing = false;
  String? _selectedCategory;
  String? _selectedImpact;
  String? _selectedTimeframe;
  final Set<int> _expandedCards = {};
  final Set<int> _dismissedCards = {};

  // Mock data
  final List<Map<String, dynamic>> _recommendations = [
    {
      "id": 1,
      "category": "Investment",
      "title": "Diversify into Technology ETFs",
      "description":
          "Based on your current portfolio analysis, adding technology sector exposure through ETFs could improve your risk-adjusted returns by 12-15%.",
      "impact": "High",
      "confidence": 92,
      "difficulty": "Easy",
      "potentialReturn": "+15.2%",
      "methodology":
          "Our AI analyzed 10,000+ similar portfolios and market trends over the past 5 years. Technology sector shows strong correlation with your investment goals and risk tolerance.",
      "dataSources": "Market data, Portfolio analysis, Risk assessment",
      "timeframe": "Short-term"
    },
    {
      "id": 2,
      "category": "Budget",
      "title": "Optimize Subscription Spending",
      "description":
          "AI detected \$127/month in redundant subscriptions. Consolidating streaming services and unused apps could save \$1,524 annually.",
      "impact": "Medium",
      "confidence": 88,
      "difficulty": "Easy",
      "potentialReturn": "\$1,524/year",
      "methodology":
          "Transaction pattern analysis identified recurring charges with low usage rates. Similar users saved average 23% on subscription costs.",
      "dataSources": "Transaction history, Usage patterns, Benchmarking",
      "timeframe": "Immediate"
    },
    {
      "id": 3,
      "category": "Tax",
      "title": "Maximize Tax-Loss Harvesting",
      "description":
          "Current market conditions present opportunities to harvest \$3,200 in tax losses while maintaining portfolio allocation.",
      "impact": "High",
      "confidence": 85,
      "difficulty": "Medium",
      "potentialReturn": "\$960 tax savings",
      "methodology":
          "AI identified underperforming assets with tax-loss potential while suggesting replacement securities to maintain exposure.",
      "dataSources": "Portfolio holdings, Tax regulations, Market analysis",
      "timeframe": "Medium-term"
    },
  ];

  final Map<String, dynamic> _budgetOptimization = {
    "potentialSavings": "\$847/month",
    "improvementPercentage": 23,
    "currentAllocations": [
      {"category": "Housing", "percentage": 35.0},
      {"category": "Food & Dining", "percentage": 18.0},
      {"category": "Transportation", "percentage": 15.0},
      {"category": "Entertainment", "percentage": 12.0},
      {"category": "Savings", "percentage": 20.0},
    ],
    "optimizedAllocations": [
      {"category": "Housing", "percentage": 32.0},
      {"category": "Food & Dining", "percentage": 15.0},
      {"category": "Transportation", "percentage": 13.0},
      {"category": "Entertainment", "percentage": 8.0},
      {"category": "Savings", "percentage": 32.0},
    ],
    "recommendations": [
      "Reduce dining out frequency by 2x per week to save \$240/month",
      "Switch to a more fuel-efficient transportation option",
      "Consolidate entertainment subscriptions to save \$67/month",
      "Negotiate better rates for insurance and utilities"
    ]
  };

  final List<Map<String, dynamic>> _investmentOpportunities = [
    {
      "id": 1,
      "name": "Vanguard Total Stock Market ETF",
      "symbol": "VTI",
      "expectedReturn": "8.2% annually",
      "riskLevel": "Medium",
      "timeHorizon": "5+ years",
      "analysis":
          "Strong diversification across entire US stock market with low expense ratio. Historical performance shows consistent long-term growth with moderate volatility.",
      "performanceData": [
        100,
        105,
        103,
        108,
        112,
        115,
        118,
        122,
        119,
        125,
        128,
        132
      ],
      "marketTiming": {"signal": "Buy", "confidence": 78}
    },
    {
      "id": 2,
      "name": "iShares MSCI Emerging Markets ETF",
      "symbol": "EEM",
      "expectedReturn": "12.5% annually",
      "riskLevel": "High",
      "timeHorizon": "7+ years",
      "analysis":
          "Emerging markets are currently undervalued with strong growth potential. Currency headwinds are expected to subside, creating attractive entry point.",
      "performanceData": [
        100,
        95,
        98,
        102,
        99,
        105,
        108,
        103,
        110,
        115,
        112,
        118
      ],
      "marketTiming": {"signal": "Buy", "confidence": 82}
    },
  ];

  final Map<String, dynamic> _taxStrategy = {
    "potentialSavings": "\$2,340",
    "locationSpecificAdvice": [
      {
        "title": "80C Deduction Optimization",
        "description":
            "Maximize your \$46,800 (₹1.5L) deduction limit through ELSS, PPF, and life insurance premiums.",
        "savings": "\$1,404",
        "icon": "savings"
      },
      {
        "title": "NPS Additional Deduction",
        "description":
            "Contribute \$12,480 (₹50K) to NPS under Section 80CCD(1B) for additional tax benefits.",
        "savings": "\$936",
        "icon": "account_balance"
      }
    ],
    "savingsBreakdown": [
      {"category": "80C Deductions", "amount": "\$1,404"},
      {"category": "NPS Contribution", "amount": "\$936"},
      {"category": "Total Savings", "amount": "\$2,340"}
    ],
    "complianceNotes": [
      "Ensure all investments are made before March 31st deadline",
      "Keep proper documentation for all tax-saving investments",
      "ELSS investments have 3-year lock-in period",
      "NPS withdrawals are partially taxable at retirement"
    ]
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(
          "AI Recommendations",
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: CustomIconWidget(
            iconName: 'arrow_back_ios',
            color: colorScheme.onSurface,
            size: 24,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: CustomIconWidget(
              iconName: 'help_outline',
              color: colorScheme.onSurface,
              size: 24,
            ),
            onPressed: _showHelpDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          AiConfidenceHeaderWidget(
            confidenceScore: 89,
            lastAnalysis: DateTime.now().subtract(const Duration(hours: 2)),
            onRefresh: _refreshAnalysis,
            isRefreshing: _isRefreshing,
          ),
          _buildTabBar(context, colorScheme),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildAllRecommendationsTab(),
                _buildBudgetTab(),
                _buildInvestmentTab(),
                _buildTaxTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar(BuildContext context, ColorScheme colorScheme) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelColor: colorScheme.primary,
        unselectedLabelColor: colorScheme.onSurface.withValues(alpha: 0.6),
        indicator: BoxDecoration(
          color: colorScheme.primary,
          borderRadius: BorderRadius.circular(8),
        ),
        labelStyle: theme.textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: theme.textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w400,
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        tabs: const [
          Tab(text: "All"),
          Tab(text: "Budget"),
          Tab(text: "Investment"),
          Tab(text: "Tax"),
        ],
      ),
    );
  }

  Widget _buildAllRecommendationsTab() {
    final filteredRecommendations = _getFilteredRecommendations();

    return Column(
      children: [
        FilterChipsWidget(
          categories: ["Investment", "Budget", "Tax", "Risk"],
          impactLevels: ["High", "Medium", "Low"],
          timeframes: ["Immediate", "Short-term", "Medium-term", "Long-term"],
          selectedCategory: _selectedCategory,
          selectedImpact: _selectedImpact,
          selectedTimeframe: _selectedTimeframe,
          onCategoryChanged: (value) =>
              setState(() => _selectedCategory = value),
          onImpactChanged: (value) => setState(() => _selectedImpact = value),
          onTimeframeChanged: (value) =>
              setState(() => _selectedTimeframe = value),
          onClearFilters: _clearFilters,
        ),
        Expanded(
          child: filteredRecommendations.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: EdgeInsets.only(bottom: 2.h),
                  itemCount: filteredRecommendations.length,
                  itemBuilder: (context, index) {
                    final recommendation = filteredRecommendations[index];
                    final recommendationId = recommendation["id"] as int;

                    if (_dismissedCards.contains(recommendationId)) {
                      return const SizedBox.shrink();
                    }

                    return Dismissible(
                      key: Key("recommendation_$recommendationId"),
                      direction: DismissDirection.horizontal,
                      background: _buildDismissBackground(true),
                      secondaryBackground: _buildDismissBackground(false),
                      onDismissed: (direction) =>
                          _dismissRecommendation(recommendationId, direction),
                      child: RecommendationCardWidget(
                        recommendation: recommendation,
                        isExpanded: _expandedCards.contains(recommendationId),
                        onAccept: () => _acceptRecommendation(recommendation),
                        onDismiss: () => _dismissRecommendation(
                            recommendationId, DismissDirection.endToStart),
                        onLearnMore: () => _showLearnMoreDialog(recommendation),
                        onExpand: () => _toggleExpanded(recommendationId),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildBudgetTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: 2.h),
      child: BudgetOptimizationWidget(
        budgetData: _budgetOptimization,
        onOptimize: _applyBudgetOptimization,
      ),
    );
  }

  Widget _buildInvestmentTab() {
    return ListView.builder(
      padding: EdgeInsets.only(bottom: 2.h),
      itemCount: _investmentOpportunities.length,
      itemBuilder: (context, index) {
        final opportunity = _investmentOpportunities[index];
        return InvestmentOpportunityWidget(
          opportunity: opportunity,
          onInvest: () => _investInOpportunity(opportunity),
          onWatchlist: () => _addToWatchlist(opportunity),
        );
      },
    );
  }

  Widget _buildTaxTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: 2.h),
      child: TaxStrategyWidget(
        taxStrategy: _taxStrategy,
        userLocation: "India",
        onImplement: _implementTaxStrategy,
      ),
    );
  }

  Widget _buildEmptyState() {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: 'search_off',
              color: colorScheme.onSurface.withValues(alpha: 0.4),
              size: 64,
            ),
            SizedBox(height: 2.h),
            Text(
              "No recommendations found",
              style: theme.textTheme.titleMedium?.copyWith(
                color: colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              "Try adjusting your filters or check back later for new insights",
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface.withValues(alpha: 0.5),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDismissBackground(bool isLeft) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      color: isLeft ? AppTheme.successLight : AppTheme.errorLight,
      alignment: isLeft ? Alignment.centerLeft : Alignment.centerRight,
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: isLeft ? 'check' : 'close',
            color: Colors.white,
            size: 32,
          ),
          SizedBox(height: 1.h),
          Text(
            isLeft ? "Accept" : "Dismiss",
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getFilteredRecommendations() {
    return _recommendations.where((rec) {
      if (_selectedCategory != null && rec["category"] != _selectedCategory) {
        return false;
      }
      if (_selectedImpact != null && rec["impact"] != _selectedImpact) {
        return false;
      }
      if (_selectedTimeframe != null &&
          rec["timeframe"] != _selectedTimeframe) {
        return false;
      }
      return true;
    }).toList();
  }

  void _clearFilters() {
    setState(() {
      _selectedCategory = null;
      _selectedImpact = null;
      _selectedTimeframe = null;
    });
  }

  void _toggleExpanded(int id) {
    setState(() {
      if (_expandedCards.contains(id)) {
        _expandedCards.remove(id);
      } else {
        _expandedCards.add(id);
      }
    });
    HapticFeedback.lightImpact();
  }

  void _dismissRecommendation(int id, DismissDirection direction) {
    setState(() {
      _dismissedCards.add(id);
    });

    final message = direction == DismissDirection.startToEnd
        ? "Recommendation accepted!"
        : "Recommendation dismissed";

    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );

    HapticFeedback.mediumImpact();
  }

  void _acceptRecommendation(Map<String, dynamic> recommendation) {
    HapticFeedback.mediumImpact();
    Fluttertoast.showToast(
      msg: "Recommendation accepted! Implementation guide sent to your email.",
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _showLearnMoreDialog(Map<String, dynamic> recommendation) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(recommendation["title"] as String),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(recommendation["methodology"] as String),
              SizedBox(height: 2.h),
              Text(
                "Data Sources:",
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              Text(recommendation["dataSources"] as String),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("AI Recommendations Help"),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("• Swipe left to dismiss recommendations"),
              Text("• Swipe right to accept recommendations"),
              Text("• Tap 'Show Details' to see AI methodology"),
              Text("• Use filters to find specific types of advice"),
              Text("• Confidence scores indicate AI certainty"),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Got it"),
          ),
        ],
      ),
    );
  }

  Future<void> _refreshAnalysis() async {
    setState(() => _isRefreshing = true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() => _isRefreshing = false);

    Fluttertoast.showToast(
      msg: "Analysis refreshed with latest market data",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _applyBudgetOptimization() {
    HapticFeedback.mediumImpact();
    Fluttertoast.showToast(
      msg: "Budget optimization applied! Check your dashboard for updates.",
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _investInOpportunity(Map<String, dynamic> opportunity) {
    HapticFeedback.mediumImpact();
    Fluttertoast.showToast(
      msg: "Redirecting to broker for ${opportunity["symbol"]}...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _addToWatchlist(Map<String, dynamic> opportunity) {
    HapticFeedback.lightImpact();
    Fluttertoast.showToast(
      msg: "${opportunity["symbol"]} added to watchlist",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _implementTaxStrategy() {
    HapticFeedback.mediumImpact();
    Fluttertoast.showToast(
      msg: "Tax strategy implementation guide sent to your email",
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
    );
  }
}
