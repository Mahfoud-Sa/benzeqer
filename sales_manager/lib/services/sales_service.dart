import '../models/sale.dart';

class SalesService {
  static final SalesService _instance = SalesService._internal();
  factory SalesService() => _instance;
  SalesService._internal();

  final List<Sale> _sales = [];

  List<Sale> get sales => List.unmodifiable(_sales);

  void addSale(Sale sale) {
    _sales.add(sale);
  }

  void updateSale(Sale updatedSale) {
    final index = _sales.indexWhere((sale) => sale.id == updatedSale.id);
    if (index != -1) {
      _sales[index] = updatedSale;
    }
  }

  void deleteSale(String id) {
    _sales.removeWhere((sale) => sale.id == id);
  }

  double getTotalSales() {
    return _sales.fold(0.0, (sum, sale) => sum + sale.amount);
  }

  List<Sale> getSalesByDateRange(DateTime start, DateTime end) {
    return _sales.where((sale) => 
      sale.date.isAfter(start.subtract(const Duration(days: 1))) &&
      sale.date.isBefore(end.add(const Duration(days: 1)))
    ).toList();
  }
}