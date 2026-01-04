class Sale {
  final String id;
  final String customerName;
  final String productName;
  final double amount;
  final DateTime date;
  final String status;

  Sale({
    required this.id,
    required this.customerName,
    required this.productName,
    required this.amount,
    required this.date,
    this.status = 'Completed',
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerName': customerName,
      'productName': productName,
      'amount': amount,
      'date': date.toIso8601String(),
      'status': status,
    };
  }

  factory Sale.fromJson(Map<String, dynamic> json) {
    return Sale(
      id: json['id'],
      customerName: json['customerName'],
      productName: json['productName'],
      amount: json['amount'].toDouble(),
      date: DateTime.parse(json['date']),
      status: json['status'] ?? 'Completed',
    );
  }
}