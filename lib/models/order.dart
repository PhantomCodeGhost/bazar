enum OrderStatus { pending, accepted, delivering, delivered, rejected }

class Order {
  final String id;
  final String customerName;
  final String storeName;
  final String items;
  final double total;
  final OrderStatus status;
  final String time;
  final String deliveryType;
  final String? storeUpi;

  const Order({
    required this.id,
    required this.customerName,
    required this.storeName,
    required this.items,
    required this.total,
    required this.status,
    required this.time,
    this.deliveryType = 'Delivery',
    this.storeUpi,
  });

  Order copyWith({OrderStatus? status}) {
    return Order(
      id: id,
      customerName: customerName,
      storeName: storeName,
      items: items,
      total: total,
      status: status ?? this.status,
      time: time,
      deliveryType: deliveryType,
      storeUpi: storeUpi,
    );
  }
}

class SampleOrders {
  SampleOrders._();

  static List<Order> retailerOrders = [
    const Order(
      id: '#BO-0481', customerName: 'Priya S.',
      storeName: 'Ramesh Farm',
      items: '🍅 Tomatoes ×2kg · 🌾 Rice ×1kg',
      total: 145, status: OrderStatus.pending,
      time: '12:30 PM', deliveryType: 'Delivery',
      storeUpi: 'ramesh.farm@upi',
    ),
    const Order(
      id: '#BO-0479', customerName: 'Suresh K.',
      storeName: 'Ramesh Farm',
      items: '🌾 Rice ×1kg',
      total: 65, status: OrderStatus.delivered,
      time: '11:00 AM', deliveryType: 'Pickup',
      storeUpi: 'ramesh.farm@upi',
    ),
    const Order(
      id: '#BO-0478', customerName: 'Meena P.',
      storeName: 'Singh Store',
      items: '🧅 Onions ×3kg',
      total: 84, status: OrderStatus.pending,
      time: '10:15 AM', deliveryType: 'Delivery',
      storeUpi: 'singh.store@upi',
    ),
  ];
}
