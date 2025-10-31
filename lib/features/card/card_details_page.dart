import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/theme.dart';
import '../../models/card.dart';
import '../../widgets/btpay_card.dart';
import '../../widgets/gradient_line.dart';

class CardDetailsPage extends StatefulWidget {
  const CardDetailsPage({super.key});

  @override
  State<CardDetailsPage> createState() => _CardDetailsPageState();
}

class _CardDetailsPageState extends State<CardDetailsPage> {
  final _card = DummyCards.virtualCard;
  bool _isLocked = false;
  double _spendingLimit = 500000;
  bool _showPin = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // App Bar
              SliverAppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios),
                  onPressed: () => context.pop(),
                ),
                title: Text(
                  'カード詳細',
                  style: AppTextStyles.headlineMedium,
                ),
              ),

              // Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Virtual Card Display
                      _buildVirtualCard(),

                      const SizedBox(height: 32),

                      // Card Actions
                      _buildCardActions(),

                      const SizedBox(height: 32),

                      const GradientLine(),

                      const SizedBox(height: 32),

                      // Spending Limit
                      _buildSpendingLimit(),

                      const SizedBox(height: 32),

                      // Card Info
                      _buildCardInfo(),

                      const SizedBox(height: 24),

                      // Issue Physical Card Button
                      _buildIssuePhysicalCard(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVirtualCard() {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        gradient: AppColors.purpleGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.4),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(
                Icons.contactless,
                color: Colors.white,
                size: 32,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'VIRTUAL',
                  style: AppTextStyles.labelSmall.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const Spacer(),

          Text(
            _card.maskedCardNumber,
            style: AppTextStyles.headlineMedium.copyWith(
              color: Colors.white,
              letterSpacing: 2,
            ),
          ),

          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CARDHOLDER',
                    style: AppTextStyles.captionSmall.copyWith(
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _card.cardholderName,
                    style: AppTextStyles.labelMedium.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'EXPIRES',
                    style: AppTextStyles.captionSmall.copyWith(
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _card.expiryDate,
                    style: AppTextStyles.labelMedium.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCardActions() {
    return Row(
      children: [
        Expanded(
          child: BtPayCard(
            onTap: () {
              setState(() => _isLocked = !_isLocked);
            },
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Icon(
                  _isLocked ? Icons.lock : Icons.lock_open,
                  color: _isLocked ? AppColors.error : AppColors.success,
                  size: 28,
                ),
                const SizedBox(height: 8),
                Text(
                  _isLocked ? 'ロック中' : 'アンロック',
                  style: AppTextStyles.labelMedium,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: BtPayCard(
            onTap: () {
              setState(() => _showPin = !_showPin);
            },
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Icon(
                  _showPin ? Icons.visibility_off : Icons.visibility,
                  color: AppColors.primary,
                  size: 28,
                ),
                const SizedBox(height: 8),
                Text(
                  _showPin ? 'PIN非表示' : 'PIN表示',
                  style: AppTextStyles.labelMedium,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSpendingLimit() {
    return BtPayCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '利用限度額',
                style: AppTextStyles.headlineSmall,
              ),
              Text(
                '¥${_spendingLimit.toStringAsFixed(0)}',
                style: AppTextStyles.headlineMedium.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: AppColors.surfaceLight,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withValues(alpha: 0.2),
              trackHeight: 6,
            ),
            child: Slider(
              value: _spendingLimit,
              min: 10000,
              max: 1000000,
              divisions: 99,
              onChanged: (value) {
                setState(() => _spendingLimit = value);
              },
            ),
          ),

          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '¥10,000',
                style: AppTextStyles.bodySmall,
              ),
              Text(
                '¥1,000,000',
                style: AppTextStyles.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCardInfo() {
    return BtPayCard(
      child: Column(
        children: [
          _InfoRow(
            label: 'カード番号',
            value: _card.maskedCardNumber,
          ),
          const SizedBox(height: 16),
          const GradientLine(),
          const SizedBox(height: 16),
          _InfoRow(
            label: '有効期限',
            value: _card.expiryDate,
          ),
          const SizedBox(height: 16),
          const GradientLine(),
          const SizedBox(height: 16),
          _InfoRow(
            label: 'CVV',
            value: _showPin ? _card.cvv : '•••',
          ),
          const SizedBox(height: 16),
          const GradientLine(),
          const SizedBox(height: 16),
          _InfoRow(
            label: '残高',
            value: _card.formattedBalance,
          ),
        ],
      ),
    );
  }

  Widget _buildIssuePhysicalCard() {
    return BtPayCard(
      onTap: () {
        _showIssueCardDialog();
      },
      hasGradient: true,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.credit_card,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '物理カードを発行',
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '無料配送・5営業日でお届け',
                  style: AppTextStyles.bodySmall,
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            color: AppColors.textPrimary,
            size: 16,
          ),
        ],
      ),
    );
  }

  void _showIssueCardDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          '物理カードを発行',
          style: AppTextStyles.headlineSmall,
        ),
        content: Text(
          '物理カードを発行しますか？\n配送料は無料で、5営業日以内にお届けします。',
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text(
              'キャンセル',
              style: AppTextStyles.labelLarge.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              context.pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'カード発行をリクエストしました',
                    style: AppTextStyles.bodyMedium,
                  ),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            child: Text(
              '発行する',
              style: AppTextStyles.labelLarge.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium,
        ),
        Text(
          value,
          style: AppTextStyles.bodyLarge.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
