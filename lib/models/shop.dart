class Shop {
  final String id;
  final String name;
  final String ownerName;
  final String upiId;
  final double rating;
  final int reviews;
  final String imageEmoji;
  final String address;
  final double distance;

  const Shop({
    required this.id,
    required this.name,
    required this.ownerName,
    required this.upiId,
    this.rating = 4.0,
    this.reviews = 0,
    required this.imageEmoji,
    required this.address,
    required this.distance,
  });
}

class SampleShops {
  SampleShops._();

  static const List<Shop> nearby = [
    Shop(
      id: 's01', name: 'Ramesh Farm', ownerName: 'Ramesh Kumar',
      upiId: 'ramesh.farm@upi', rating: 4.8, reviews: 156,
      imageEmoji: '🚜', address: 'Bawdhan, Pune', distance: 2.3,
    ),
    Shop(
      id: 's02', name: 'Singh Store', ownerName: 'Harpreet Singh',
      upiId: 'singh.store@upi', rating: 4.2, reviews: 89,
      imageEmoji: '🏪', address: 'Kothrud, Pune', distance: 0.8,
    ),
    Shop(
      id: 's03', name: 'Patel Kirana', ownerName: 'Mahesh Patel',
      upiId: 'patel.kirana@upi', rating: 4.5, reviews: 112,
      imageEmoji: '🛍️', address: 'Karve Nagar, Pune', distance: 1.1,
    ),
    Shop(
      id: 's04', name: 'Green Valley', ownerName: 'Anita Deshpande',
      upiId: 'greenvalley.agro@upi', rating: 4.7, reviews: 203,
      imageEmoji: '🌿', address: 'Warje, Pune', distance: 5.1,
    ),
    Shop(
      id: 's05', name: 'Gokul Dairy', ownerName: 'Sanjay More',
      upiId: 'gokul.dairy@upi', rating: 4.9, reviews: 312,
      imageEmoji: '🥛', address: 'Paud Road, Pune', distance: 0.5,
    ),
    Shop(
      id: 's06', name: 'Sharma Agro', ownerName: 'Vijay Sharma',
      upiId: 'sharma.agro@upi', rating: 4.1, reviews: 56,
      imageEmoji: '🌾', address: 'Shivajinagar, Pune', distance: 3.7,
    ),
  ];
}
