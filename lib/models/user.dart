class User {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? avatar;
  final double btcBalance;
  final double jpyValue;
  final DateTime joinedDate;
  final KYCStatus kycStatus;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.avatar,
    required this.btcBalance,
    required this.jpyValue,
    required this.joinedDate,
    required this.kycStatus,
  });

  String get initials {
    final names = name.split(' ');
    if (names.length >= 2) {
      return '${names[0][0]}${names[1][0]}'.toUpperCase();
    }
    return name.substring(0, 2).toUpperCase();
  }

  String get formattedBtcBalance {
    return '${btcBalance.toStringAsFixed(8)} BTC';
  }

  String get formattedJpyValue {
    return '¥${jpyValue.toStringAsFixed(0)}';
  }
}

enum KYCStatus {
  notStarted,
  inProgress,
  submitted,
  verified,
  rejected,
}

// Dummy data
class DummyUser {
  static User get currentUser => User(
        id: '1',
        name: 'Tanaka Yuki',
        email: 'tanaka.yuki@example.com',
        phone: '+81 90-1234-5678',
        btcBalance: 0.00285000,
        jpyValue: 125000,
        joinedDate: DateTime(2024, 1, 15),
        kycStatus: KYCStatus.verified,
      );
}
