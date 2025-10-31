import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/theme.dart';
import '../../core/constants/routes.dart';
import '../../widgets/btpay_button.dart';
import '../../widgets/btpay_card.dart';
import '../../widgets/gradient_line.dart';

class KYCPage extends StatefulWidget {
  const KYCPage({super.key});

  @override
  State<KYCPage> createState() => _KYCPageState();
}

class _KYCPageState extends State<KYCPage> {
  int _currentStep = 0;
  bool _frontUploaded = false;
  bool _backUploaded = false;
  bool _selfieUploaded = false;
  bool _isLoading = false;

  final List<Map<String, dynamic>> _steps = [
    {
      'title': 'ID フロント',
      'description': '本人確認書類の表面',
      'icon': Icons.credit_card,
    },
    {
      'title': 'ID バック',
      'description': '本人確認書類の裏面',
      'icon': Icons.credit_card,
    },
    {
      'title': 'セルフィー',
      'description': '顔写真を撮影',
      'icon': Icons.face,
    },
  ];

  Future<void> _handleNext() async {
    if (_currentStep < 2) {
      setState(() => _currentStep++);
    } else if (_allDocsUploaded) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        context.go(AppRoutes.home);
      }
    }
  }

  bool get _allDocsUploaded =>
      _frontUploaded && _backUploaded && _selfieUploaded;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.pop(),
        ),
        actions: [
          TextButton(
            onPressed: () => context.go(AppRoutes.home),
            child: Text(
              'スキップ',
              style: AppTextStyles.labelMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      '本人確認',
                      style: AppTextStyles.displayMedium,
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Complete KYC verification to unlock all features',
                      style: AppTextStyles.bodyMedium,
                    ),

                    const SizedBox(height: 32),

                    // Step Indicator
                    _buildStepIndicator(),

                    const SizedBox(height: 32),

                    const GradientLine(),

                    const SizedBox(height: 32),

                    // Current Step Title
                    Text(
                      _steps[_currentStep]['title'],
                      style: AppTextStyles.headlineMedium,
                    ),

                    const SizedBox(height: 8),

                    Text(
                      _steps[_currentStep]['description'],
                      style: AppTextStyles.bodyMedium,
                    ),

                    const SizedBox(height: 24),

                    // Upload Section
                    if (_currentStep == 0)
                      _UploadCard(
                        title: 'ID フロント',
                        icon: Icons.credit_card,
                        isUploaded: _frontUploaded,
                        onTap: () {
                          setState(() => _frontUploaded = true);
                        },
                      ),

                    if (_currentStep == 1)
                      _UploadCard(
                        title: 'ID バック',
                        icon: Icons.credit_card,
                        isUploaded: _backUploaded,
                        onTap: () {
                          setState(() => _backUploaded = true);
                        },
                      ),

                    if (_currentStep == 2)
                      _UploadCard(
                        title: 'セルフィー',
                        icon: Icons.face,
                        isUploaded: _selfieUploaded,
                        onTap: () {
                          setState(() => _selfieUploaded = true);
                        },
                      ),

                    const SizedBox(height: 24),

                    // Instructions
                    BtPayCard(
                      hasBorder: true,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.info_outline,
                                color: AppColors.primary,
                                size: 20,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                '注意事項',
                                style: AppTextStyles.labelLarge,
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          _buildInstruction('書類全体が見えるように撮影'),
                          const SizedBox(height: 8),
                          _buildInstruction('文字がはっきり読めること'),
                          const SizedBox(height: 8),
                          _buildInstruction('反射や影がないこと'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Button
            Padding(
              padding: const EdgeInsets.all(24),
              child: BtPayButton(
                text: _currentStep < 2 ? '次へ' : '完了',
                onPressed: _handleNext,
                isLoading: _isLoading,
                icon: _currentStep < 2 ? Icons.arrow_forward : Icons.check,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Row(
      children: List.generate(3, (index) {
        final isCompleted = index < _currentStep;
        final isCurrent = index == _currentStep;

        return Expanded(
          child: Row(
            children: [
              Expanded(
                child: Container(
                  height: 4,
                  decoration: BoxDecoration(
                    gradient: isCompleted || isCurrent
                        ? AppColors.primaryGradient
                        : null,
                    color: !isCompleted && !isCurrent
                        ? AppColors.surfaceLight
                        : null,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              if (index < 2) const SizedBox(width: 8),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildInstruction(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '•',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.bodySmall,
          ),
        ),
      ],
    );
  }
}

class _UploadCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isUploaded;
  final VoidCallback onTap;

  const _UploadCard({
    required this.title,
    required this.icon,
    required this.isUploaded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BtPayCard(
      onTap: onTap,
      hasGradient: isUploaded,
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: isUploaded
                  ? AppColors.success.withValues(alpha: 0.2)
                  : AppColors.surfaceLight,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isUploaded ? Icons.check_circle : icon,
              size: 40,
              color: isUploaded ? AppColors.success : AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 16),

          Text(
            isUploaded ? 'アップロード完了' : 'タップしてアップロード',
            style: AppTextStyles.bodyLarge.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

          if (!isUploaded)
            Text(
              '写真を選択またはカメラで撮影',
              style: AppTextStyles.bodySmall,
            ),
        ],
      ),
    );
  }
}
