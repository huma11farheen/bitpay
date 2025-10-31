class Transaction {
  final String id;
  final String merchantName;
  final String merchantIcon;
  final double amount;
  final String currency;
  final DateTime timestamp;
  final TransactionStatus status;
  final TransactionType type;
  final String? description;
  final String? category;

  Transaction({
    required this.id,
    required this.merchantName,
    required this.merchantIcon,
    required this.amount,
    this.currency = 'JPY',
    required this.timestamp,
    required this.status,
    required this.type,
    this.description,
    this.category,
  });

  String get formattedAmount {
    final sign = type == TransactionType.credit ? '+' : '-';
    return '$sign¥${amount.toStringAsFixed(0)}';
  }

  String get formattedDate {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays == 0) {
      return 'Today ${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }
}

enum TransactionStatus {
  completed,
  pending,
  failed,
  refunded,
}

enum TransactionType {
  debit,
  credit,
}

// Dummy data
class DummyTransactions {
  static List<Transaction> get transactions => [
        Transaction(
          id: '1',
          merchantName: 'Starbucks Tokyo',
          merchantIcon: '☕',
          amount: 890,
          timestamp: DateTime.now().subtract(const Duration(hours: 2)),
          status: TransactionStatus.completed,
          type: TransactionType.debit,
          category: 'Food & Drinks',
          description: 'Grande Latte + Cookie',
        ),
        Transaction(
          id: '2',
          merchantName: 'Amazon Japan',
          merchantIcon: '📦',
          amount: 3500,
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
          status: TransactionStatus.completed,
          type: TransactionType.debit,
          category: 'Shopping',
          description: 'Wireless Mouse',
        ),
        Transaction(
          id: '3',
          merchantName: 'Salary Deposit',
          merchantIcon: '💼',
          amount: 350000,
          timestamp: DateTime.now().subtract(const Duration(days: 2)),
          status: TransactionStatus.completed,
          type: TransactionType.credit,
          category: 'Income',
          description: 'Monthly salary',
        ),
        Transaction(
          id: '4',
          merchantName: 'Netflix',
          merchantIcon: '🎬',
          amount: 1490,
          timestamp: DateTime.now().subtract(const Duration(days: 3)),
          status: TransactionStatus.completed,
          type: TransactionType.debit,
          category: 'Entertainment',
          description: 'Premium Plan',
        ),
        Transaction(
          id: '5',
          merchantName: 'Lawson',
          merchantIcon: '🏪',
          amount: 1200,
          timestamp: DateTime.now().subtract(const Duration(days: 3)),
          status: TransactionStatus.completed,
          type: TransactionType.debit,
          category: 'Shopping',
          description: 'Groceries',
        ),
        Transaction(
          id: '6',
          merchantName: 'Uber Japan',
          merchantIcon: '🚗',
          amount: 2500,
          timestamp: DateTime.now().subtract(const Duration(days: 4)),
          status: TransactionStatus.completed,
          type: TransactionType.debit,
          category: 'Transportation',
          description: 'Shibuya to Roppongi',
        ),
        Transaction(
          id: '7',
          merchantName: 'Apple Store',
          merchantIcon: '🍎',
          amount: 4500,
          timestamp: DateTime.now().subtract(const Duration(days: 5)),
          status: TransactionStatus.pending,
          type: TransactionType.debit,
          category: 'Shopping',
          description: 'AirPods Case',
        ),
        Transaction(
          id: '8',
          merchantName: 'Cashback Reward',
          merchantIcon: '🎁',
          amount: 500,
          timestamp: DateTime.now().subtract(const Duration(days: 6)),
          status: TransactionStatus.completed,
          type: TransactionType.credit,
          category: 'Rewards',
          description: 'Monthly cashback',
        ),
      ];
}
