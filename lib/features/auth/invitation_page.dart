import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/theme.dart';
import '../../core/constants/routes.dart';
import '../../widgets/btpay_button.dart';
import '../../widgets/btpay_card.dart';

class InvitationPage extends StatefulWidget {
  const InvitationPage({super.key});

  @override
  State<InvitationPage> createState() => _InvitationPageState();
}

class _InvitationPageState extends State<InvitationPage> {
  final _codeController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _handleContinue() async {
    if (_codeController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '招待コードを入力してください',
            style: AppTextStyles.bodyMedium,
          ),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isLoading = false);
      context.go(AppRoutes.kyc);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // Title
              Text(
                '招待コード',
                style: AppTextStyles.displayMedium,
              ),

              const SizedBox(height: 8),

              Text(
                'Enter your invitation code to continue',
                style: AppTextStyles.bodyMedium,
              ),

              const SizedBox(height: 48),

              // Invitation Code Card
              BtPayCard(
                hasGradient: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.card_giftcard,
                            color: AppColors.primary,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '招待制アクセス',
                                style: AppTextStyles.headlineSmall,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'BTCPAYは招待制です',
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    Text(
                      '招待コードを入力',
                      style: AppTextStyles.labelLarge,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _codeController,
                      style: AppTextStyles.bodyLarge.copyWith(
                        letterSpacing: 2,
                        fontWeight: FontWeight.w600,
                      ),
                      textCapitalization: TextCapitalization.characters,
                      decoration: InputDecoration(
                        hintText: 'XXXX-XXXX-XXXX',
                        prefixIcon: const Icon(Icons.vpn_key_outlined),
                        filled: true,
                        fillColor: AppColors.background.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Info Card
              BtPayCard(
                hasBorder: true,
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '招待コードは登録完了メールまたは友達から取得できます',
                        style: AppTextStyles.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Continue Button
              BtPayButton(
                text: '続ける',
                onPressed: _handleContinue,
                isLoading: _isLoading,
                icon: Icons.arrow_forward,
              ),

              const SizedBox(height: 16),

              // Skip Link
              Center(
                child: TextButton(
                  onPressed: () => context.go(AppRoutes.kyc),
                  child: Text(
                    '後でスキップ',
                    style: AppTextStyles.labelMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
