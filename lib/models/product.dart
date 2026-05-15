enum StockStatus { inStock, lowStock, outOfStock }

class Product {
  final String id;
  final String name;
  final double price;
  final String unit;
  final String emoji;
  final String storeName;
  final double distance;
  final double rating;
  final int reviews;
  final StockStatus stockStatus;
  final String description;
  final String gradientStart;
  final String gradientEnd;
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    this.unit = 'kg',
    required this.emoji,
    required this.storeName,
    required this.distance,
    this.rating = 4.0,
    this.reviews = 0,
    this.stockStatus = StockStatus.inStock,
    this.description = '',
    this.gradientStart = '#1a2e0a',
    this.gradientEnd = '#0d1a06',
    this.category = 'Vegetables',
  });
}

// Expanded product catalog with wide variety
class SampleProducts {
  SampleProducts._();

  static const List<Product> nearby = [
    // ─── Vegetables ─────────────────────────────
    Product(
      id: 'v01', name: 'Fresh Tomatoes', price: 40, emoji: '🍅',
      storeName: 'Ramesh Farm', distance: 2.3, rating: 4.5, reviews: 128,
      stockStatus: StockStatus.inStock, category: 'Vegetables',
      description: 'Farm-fresh country tomatoes, grown without chemical pesticides. Harvested daily. Rich in flavour and nutrients. Perfect for everyday cooking.',
      gradientStart: '#1a2e0a', gradientEnd: '#0d1a06',
    ),
    Product(
      id: 'v02', name: 'Red Onions', price: 28, emoji: '🧅',
      storeName: 'Singh Store', distance: 0.8, rating: 4.1, reviews: 56,
      stockStatus: StockStatus.lowStock, category: 'Vegetables',
      description: 'Premium Nashik red onions. Great for salads, curries and daily cooking.',
      gradientStart: '#1a0e2e', gradientEnd: '#0d0718',
    ),
    Product(
      id: 'v03', name: 'Fresh Potatoes', price: 25, emoji: '🥔',
      storeName: 'Patel Kirana', distance: 1.1, rating: 4.3, reviews: 94,
      stockStatus: StockStatus.inStock, category: 'Vegetables',
      description: 'Clean washed potatoes from local farms. Perfect for frying, curries and paratha.',
      gradientStart: '#1e1a0d', gradientEnd: '#0f0d07',
    ),
    Product(
      id: 'v04', name: 'Green Chilli', price: 60, emoji: '🌶️',
      storeName: 'Ramesh Farm', distance: 2.3, rating: 4.4, reviews: 76,
      stockStatus: StockStatus.inStock, category: 'Vegetables',
      description: 'Spicy green chillies, freshly picked. Adds perfect heat to your dishes.',
      gradientStart: '#0a2e1a', gradientEnd: '#06180d',
    ),
    Product(
      id: 'v05', name: 'Spinach (Palak)', price: 30, emoji: '🥬',
      storeName: 'Green Valley', distance: 5.1, rating: 4.7, reviews: 112,
      stockStatus: StockStatus.inStock, category: 'Vegetables',
      description: 'Organic baby spinach, washed and ready to cook. Rich in iron and vitamins.',
      gradientStart: '#0d2e0a', gradientEnd: '#071a06',
    ),
    Product(
      id: 'v06', name: 'Cauliflower', price: 35, emoji: '🥦',
      storeName: 'Singh Store', distance: 0.8, rating: 4.0, reviews: 45,
      stockStatus: StockStatus.inStock, category: 'Vegetables',
      description: 'Fresh white cauliflower heads. Great for gobi paratha and aloo gobi.',
      gradientStart: '#1a1e0d', gradientEnd: '#0d0f07',
    ),
    Product(
      id: 'v07', name: 'Fresh Garlic', price: 120, emoji: '🧄',
      storeName: 'Sharma Agro', distance: 3.7, rating: 4.2, reviews: 38,
      stockStatus: StockStatus.lowStock, category: 'Vegetables',
      description: 'Pungent garlic bulbs, hand-picked for quality. Essential in Indian cooking.',
      gradientStart: '#1e1a1a', gradientEnd: '#0f0d0d',
    ),
    Product(
      id: 'v08', name: 'Carrots', price: 45, emoji: '🥕',
      storeName: 'Green Valley', distance: 5.1, rating: 4.6, reviews: 88,
      stockStatus: StockStatus.inStock, category: 'Vegetables',
      description: 'Crunchy orange carrots, perfect for salads, halwa and juicing.',
      gradientStart: '#2e1a0a', gradientEnd: '#1a0d06',
    ),
    Product(
      id: 'v09', name: 'Cucumber', price: 20, emoji: '🥒',
      storeName: 'Patel Kirana', distance: 1.1, rating: 4.1, reviews: 62,
      stockStatus: StockStatus.inStock, category: 'Vegetables',
      description: 'Cool crisp cucumbers, great for salads and raita.',
      gradientStart: '#0a1e0d', gradientEnd: '#060f07',
    ),
    Product(
      id: 'v10', name: 'Sweet Corn', price: 30, emoji: '🌽',
      storeName: 'Ramesh Farm', distance: 2.3, rating: 4.3, reviews: 71,
      stockStatus: StockStatus.inStock, category: 'Vegetables',
      description: 'Tender sweet corn cobs, great for grilling, soups and bhel.',
      gradientStart: '#2e2e0a', gradientEnd: '#1a1a06',
    ),
    Product(
      id: 'v11', name: 'Sugarcane', price: 15, emoji: '🎋',
      storeName: 'Kolhapur Farm', distance: 8.2, rating: 4.8, reviews: 203,
      stockStatus: StockStatus.inStock, category: 'Vegetables',
      unit: 'piece',
      description: 'Fresh sugarcane stalks from Kolhapur. Perfect for juicing. Sweet and refreshing.',
      gradientStart: '#1a2e1a', gradientEnd: '#0d1a0d',
    ),
    Product(
      id: 'v12', name: 'Bitter Gourd (Karela)', price: 50, emoji: '🫛',
      storeName: 'Singh Store', distance: 0.8, rating: 3.9, reviews: 29,
      stockStatus: StockStatus.lowStock, category: 'Vegetables',
      description: 'Fresh bitter gourd, great for health-conscious cooking. High in vitamins.',
      gradientStart: '#0d2e0d', gradientEnd: '#061a06',
    ),
    Product(
      id: 'v13', name: 'Brinjal (Baingan)', price: 32, emoji: '🍆',
      storeName: 'Sharma Agro', distance: 3.7, rating: 4.0, reviews: 44,
      stockStatus: StockStatus.inStock, category: 'Vegetables',
      description: 'Purple brinjal, perfect for bhartha, bhajji and curries.',
      gradientStart: '#1a0a2e', gradientEnd: '#0d061a',
    ),

    // ─── Fruits ─────────────────────────────────
    Product(
      id: 'f01', name: 'Alphonso Mango', price: 350, emoji: '🥭',
      storeName: 'Ratnagiri Direct', distance: 12.0, rating: 4.9, reviews: 312,
      stockStatus: StockStatus.inStock, category: 'Fruits',
      unit: 'dozen',
      description: 'Premium Ratnagiri Alphonso mangoes. The king of fruits, perfectly ripe and fragrant.',
      gradientStart: '#2e1e0a', gradientEnd: '#1a0f06',
    ),
    Product(
      id: 'f02', name: 'Bananas', price: 40, emoji: '🍌',
      storeName: 'Patel Kirana', distance: 1.1, rating: 4.2, reviews: 105,
      stockStatus: StockStatus.inStock, category: 'Fruits',
      unit: 'dozen',
      description: 'Ripe yellow bananas, great for smoothies, desserts and snacking.',
      gradientStart: '#2e2e0a', gradientEnd: '#1a1a06',
    ),
    Product(
      id: 'f03', name: 'Green Apples', price: 180, emoji: '🍏',
      storeName: 'Kashmir Direct', distance: 15.0, rating: 4.6, reviews: 88,
      stockStatus: StockStatus.inStock, category: 'Fruits',
      description: 'Crispy Shimla green apples. Tart and refreshing.',
      gradientStart: '#0a2e0a', gradientEnd: '#061a06',
    ),
    Product(
      id: 'f04', name: 'Watermelon', price: 25, emoji: '🍉',
      storeName: 'Ramesh Farm', distance: 2.3, rating: 4.4, reviews: 67,
      stockStatus: StockStatus.inStock, category: 'Fruits',
      unit: 'piece',
      description: 'Juicy red watermelon, perfect for summer. Sweet and refreshing.',
      gradientStart: '#2e0a0a', gradientEnd: '#1a0606',
    ),
    Product(
      id: 'f05', name: 'Pomegranate', price: 120, emoji: '🫐',
      storeName: 'Green Valley', distance: 5.1, rating: 4.5, reviews: 93,
      stockStatus: StockStatus.lowStock, category: 'Fruits',
      description: 'Ruby red pomegranates from Solapur. Rich in antioxidants.',
      gradientStart: '#2e0a1a', gradientEnd: '#1a060d',
    ),
    Product(
      id: 'f06', name: 'Coconut', price: 35, emoji: '🥥',
      storeName: 'Singh Store', distance: 0.8, rating: 4.3, reviews: 156,
      stockStatus: StockStatus.inStock, category: 'Fruits',
      unit: 'piece',
      description: 'Fresh tender coconut. Great for cooking, chutney and coconut water.',
      gradientStart: '#1e1a0d', gradientEnd: '#0f0d07',
    ),
    Product(
      id: 'f07', name: 'Grapes (Black)', price: 80, emoji: '🍇',
      storeName: 'Nashik Vineyards', distance: 7.5, rating: 4.7, reviews: 142,
      stockStatus: StockStatus.inStock, category: 'Fruits',
      description: 'Seedless black grapes from Nashik. Sweet and juicy.',
      gradientStart: '#1a0a2e', gradientEnd: '#0d061a',
    ),
    Product(
      id: 'f08', name: 'Papaya', price: 30, emoji: '🍈',
      storeName: 'Ramesh Farm', distance: 2.3, rating: 4.1, reviews: 51,
      stockStatus: StockStatus.inStock, category: 'Fruits',
      unit: 'piece',
      description: 'Ripe papaya, excellent source of vitamin C. Great for digestion.',
      gradientStart: '#2e1e0a', gradientEnd: '#1a0f06',
    ),
    Product(
      id: 'f09', name: 'Lemon (Nimbu)', price: 60, emoji: '🍋',
      storeName: 'Patel Kirana', distance: 1.1, rating: 4.2, reviews: 78,
      stockStatus: StockStatus.inStock, category: 'Fruits',
      description: 'Fresh juicy lemons, essential for Indian cooking and drinks.',
      gradientStart: '#2e2e0a', gradientEnd: '#1a1a06',
    ),

    // ─── Grains & Pulses ────────────────────────
    Product(
      id: 'g01', name: 'Basmati Rice', price: 65, emoji: '🌾',
      storeName: 'Patel Kirana', distance: 1.1, rating: 4.3, reviews: 89,
      stockStatus: StockStatus.inStock, category: 'Grains',
      description: 'Long grain aged basmati rice. Fluffy and aromatic when cooked.',
      gradientStart: '#1e1a0d', gradientEnd: '#0f0d07',
    ),
    Product(
      id: 'g02', name: 'Wheat Flour (Atta)', price: 45, emoji: '🌾',
      storeName: 'Sharma Agro', distance: 3.7, rating: 4.4, reviews: 210,
      stockStatus: StockStatus.inStock, category: 'Grains',
      description: 'Stone-ground whole wheat flour. Makes soft rotis and parathas.',
      gradientStart: '#1e1e0d', gradientEnd: '#0f0f07',
    ),
    Product(
      id: 'g03', name: 'Toor Dal', price: 110, emoji: '🫘',
      storeName: 'Patel Kirana', distance: 1.1, rating: 4.3, reviews: 134,
      stockStatus: StockStatus.inStock, category: 'Pulses',
      description: 'Premium toor dal. Essential for everyday dal and sambar.',
      gradientStart: '#2e1e0a', gradientEnd: '#1a0f06',
    ),
    Product(
      id: 'g04', name: 'Moong Dal', price: 95, emoji: '🫘',
      storeName: 'Singh Store', distance: 0.8, rating: 4.5, reviews: 99,
      stockStatus: StockStatus.inStock, category: 'Pulses',
      description: 'Split moong dal. Light, nutritious and easy to digest.',
      gradientStart: '#1e2e0a', gradientEnd: '#0f1a06',
    ),

    // ─── Dairy ──────────────────────────────────
    Product(
      id: 'd01', name: 'Fresh Milk', price: 28, emoji: '🥛',
      storeName: 'Gokul Dairy', distance: 0.5, rating: 4.6, reviews: 245,
      stockStatus: StockStatus.inStock, category: 'Dairy',
      unit: 'litre',
      description: 'Farm-fresh full-cream cow milk. Delivered daily before 7 AM.',
      gradientStart: '#1e1e1e', gradientEnd: '#0f0f0f',
    ),
    Product(
      id: 'd02', name: 'Paneer', price: 90, emoji: '🧀',
      storeName: 'Gokul Dairy', distance: 0.5, rating: 4.5, reviews: 178,
      stockStatus: StockStatus.inStock, category: 'Dairy',
      unit: '250g',
      description: 'Fresh soft paneer. Perfect for paneer tikka, palak paneer and more.',
      gradientStart: '#1e1e1a', gradientEnd: '#0f0f0d',
    ),
    Product(
      id: 'd03', name: 'Curd (Dahi)', price: 35, emoji: '🥛',
      storeName: 'Gokul Dairy', distance: 0.5, rating: 4.4, reviews: 189,
      stockStatus: StockStatus.inStock, category: 'Dairy',
      unit: '500g',
      description: 'Thick set curd. Great for raita, lassi and kadhi.',
      gradientStart: '#1e1e1a', gradientEnd: '#0f0f0d',
    ),

    // ─── Herbs & Spices ─────────────────────────
    Product(
      id: 'h01', name: 'Fresh Coriander', price: 10, emoji: '🌿',
      storeName: 'Ramesh Farm', distance: 2.3, rating: 4.3, reviews: 67,
      stockStatus: StockStatus.inStock, category: 'Herbs',
      unit: 'bunch',
      description: 'Fragrant fresh coriander leaves. Essential garnish for Indian cuisine.',
      gradientStart: '#0a2e0a', gradientEnd: '#061a06',
    ),
    Product(
      id: 'h02', name: 'Curry Leaves', price: 10, emoji: '🍃',
      storeName: 'Ramesh Farm', distance: 2.3, rating: 4.5, reviews: 45,
      stockStatus: StockStatus.inStock, category: 'Herbs',
      unit: 'bunch',
      description: 'Aromatic curry leaves for tempering. Adds authentic South Indian flavour.',
      gradientStart: '#0d2e0d', gradientEnd: '#071a07',
    ),
    Product(
      id: 'h03', name: 'Fresh Mint', price: 10, emoji: '🌿',
      storeName: 'Green Valley', distance: 5.1, rating: 4.4, reviews: 38,
      stockStatus: StockStatus.inStock, category: 'Herbs',
      unit: 'bunch',
      description: 'Fresh mint leaves for chutney, raita and refreshing drinks.',
      gradientStart: '#0a2e1a', gradientEnd: '#061a0d',
    ),
    Product(
      id: 'h04', name: 'Ginger (Adrak)', price: 80, emoji: '🫚',
      storeName: 'Singh Store', distance: 0.8, rating: 4.2, reviews: 92,
      stockStatus: StockStatus.inStock, category: 'Herbs',
      description: 'Fresh ginger root. Essential for tea, curries and home remedies.',
      gradientStart: '#1e1a0a', gradientEnd: '#0f0d06',
    ),
  ];

  static const List<Product> searchResults = [
    Product(
      id: 's01', name: 'Country Tomatoes', price: 35, emoji: '🍅',
      storeName: 'Ramesh Farm', distance: 2.3, rating: 4.5, reviews: 128,
      stockStatus: StockStatus.inStock,
      description: 'Desi tomatoes from open farms. Tangy flavour, great for chutneys.',
      gradientStart: '#1a2e0a', gradientEnd: '#0d1a06',
    ),
    Product(
      id: 's02', name: 'Hybrid Tomatoes', price: 42, emoji: '🍅',
      storeName: 'Sharma Agro', distance: 3.7, rating: 4.2, reviews: 64,
      stockStatus: StockStatus.inStock,
      gradientStart: '#2e1a0a', gradientEnd: '#1a0d06',
    ),
    Product(
      id: 's03', name: 'Organic Cherry Tomato', price: 80, emoji: '🍅',
      storeName: 'Green Valley', distance: 5.1, rating: 4.8, reviews: 203,
      stockStatus: StockStatus.lowStock,
      description: 'Tiny sweet cherry tomatoes. Perfect for salads and pasta.',
      gradientStart: '#1a0e0a', gradientEnd: '#0d0706',
    ),
  ];

  /// Get products filtered by category
  static List<Product> byCategory(String category) {
    if (category == 'All') return nearby;
    return nearby.where((p) => p.category == category).toList();
  }
}
