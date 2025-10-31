class CryptoCard {
  final String id;
  final String cardNumber;
  final String cardholderName;
  final String expiryDate;
  final String cvv;
  final CardType type;
  final CardStatus status;
  final double balance;
  final double spendingLimit;
  final String currency;

  CryptoCard({
    required this.id,
    required this.cardNumber,
    required this.cardholderName,
    required this.expiryDate,
    required this.cvv,
    required this.type,
    required this.status,
    required this.balance,
    required this.spendingLimit,
    this.currency = 'JPY',
  });

  String get maskedCardNumber {
    final last4 = cardNumber.substring(cardNumber.length - 4);
    return '**** **** **** $last4';
  }

  String get formattedBalance {
    return '¥${balance.toStringAsFixed(0)}';
  }

  String get formattedSpendingLimit {
    return '¥${spendingLimit.toStringAsFixed(0)}';
  }

  bool get isLocked => status == CardStatus.locked;
  bool get isActive => status == CardStatus.active;
}

enum CardType {
  virtual,
  physical,
}

enum CardStatus {
  active,
  locked,
  expired,
  pending,
}

// Dummy data
class DummyCards {
  static CryptoCard get virtualCard => CryptoCard(
        id: '1',
        cardNumber: '4532123456789012',
        cardholderName: 'TANAKA YUKI',
        expiryDate: '12/26',
        cvv: '123',
        type: CardType.virtual,
        status: CardStatus.active,
        balance: 125000,
        spendingLimit: 500000,
      );

  static CryptoCard get physicalCard => CryptoCard(
        id: '2',
        cardNumber: '5412345678901234',
        cardholderName: 'TANAKA YUKI',
        expiryDate: '08/27',
        cvv: '456',
        type: CardType.physical,
        status: CardStatus.active,
        balance: 125000,
        spendingLimit: 1000000,
      );
}
