import 'package:flutter/material.dart';

// ─── Colours ────────────────────────────────────────────────────────────────
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF0E0E10); // near-black
  static const Color accent = Color(0xFFC9A96E); // champagne gold
  static const Color accentLight = Color(0xFFE8D5B0); // light gold
  static const Color accentDark = Color(0xFF9A7A45); // deep gold
  static const Color background = Color(0xFFF7F4EF); // warm cream
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF0E0E10);
  static const Color textGrey = Color(0xFF888883);
  static const Color textLight = Color(0xFFF7F4EF);
  static const Color border = Color(0xFFECE8E1);
  static const Color success = Color(0xFF4A9B7F);
  static const Color star = Color(0xFFC9A96E);
}

// ─── Text Styles ────────────────────────────────────────────────────────────
class AppTextStyles {
  AppTextStyles._();

  static const TextStyle heading1 = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: AppColors.textDark,
    letterSpacing: -0.5,
  );
  static const TextStyle heading2 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.textDark,
    letterSpacing: -0.3,
  );
  static const TextStyle heading3 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
  );
  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textDark,
    height: 1.5,
  );
  static const TextStyle bodyGrey = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textGrey,
    height: 1.5,
  );
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textGrey,
  );
  static const TextStyle button = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.textLight,
    letterSpacing: 0.5,
  );
  static const TextStyle price = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.accent,
  );
  static const TextStyle priceSmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.accent,
  );
}

// ─── Spacing ────────────────────────────────────────────────────────────────
class AppSpacing {
  AppSpacing._();

  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

// ─── Border Radius ──────────────────────────────────────────────────────────
class AppRadius {
  AppRadius._();

  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 20.0;
  static const double xl = 30.0;
  static const double full = 100.0;
}

// ─── Dummy Data ─────────────────────────────────────────────────────────────
class AppDummyData {
  AppDummyData._();

  static const List<Map<String, dynamic>> categories = [
    {'name': 'Women', 'icon': '👗', 'color': 0xFFFFE4E8},
    {'name': 'Men', 'icon': '👔', 'color': 0xFFE4EDFF},
    {'name': 'Shoes', 'icon': '👟', 'color': 0xFFFFF4E4},
    {'name': 'Bags', 'icon': '👜', 'color': 0xFFF4E4FF},
    {'name': 'Jewellery', 'icon': '💍', 'color': 0xFFFFF8E1},
    {'name': 'Watches', 'icon': '⌚', 'color': 0xFFE4FFFD},
  ];

  static const List<Map<String, dynamic>> banners = [
    {
      'title': 'New Season Drop',
      'subtitle': 'Up to 30% off',
      'image':
          'https://images.unsplash.com/photo-1483985988355-763728e1935b?w=800',
      'color': 0xFF0E0E10,
    },
    {
      'title': 'JH_Style Picks',
      'subtitle': 'Curated just for you',
      'image':
          'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=800',
      'color': 0xFF9A7A45,
    },
    {
      'title': 'Accessories',
      'subtitle': 'Complete the look',
      'image':
          'https://images.unsplash.com/photo-1491553895911-0055eca6402d?w=800',
      'color': 0xFF2D4A22,
    },
  ];

  static const List<Map<String, dynamic>> products = [
    {
      'id': '1',
      'name': 'Linen Halter Dress',
      'brand': 'Studio Lore',
      'price': 8900,
      'oldPrice': 12500,
      'rating': 4.8,
      'reviews': 214,
      'category': 'Women',
      'image': 'assets/images/linen_halter_dress.jpg',
      'images': ['assets/images/linen_halter_dress.jpg'],
      'sizes': ['XS', 'S', 'M', 'L', 'XL'],
      'colors': [0xFFF7F4EF, 0xFFD4C5A9, 0xFFB8A99A],
      'description':
          'Effortlessly minimal halter dress crafted from premium linen. Features a wrap-style skirt with a tie waist for a flattering silhouette. Perfect for warm days and evenings out.',
      'isFeatured': true,
    },
    {
      'id': '2',
      'name': 'Tropical Wrap Dress',
      'brand': 'Mango',
      'price': 6750,
      'oldPrice': 9800,
      'rating': 4.6,
      'reviews': 187,
      'category': 'Women',
      'image': 'assets/images/tropical_wrap_dress.webp',
      'images': ['assets/images/tropical_wrap_dress.webp'],
      'sizes': ['XS', 'S', 'M', 'L', 'XL'],
      'colors': [0xFFCC3B2E, 0xFF4A7C3F, 0xFF1A1A2E],
      'description':
          'Bold tropical print wrap dress with batwing sleeves and a dramatic hi-low hem. Made from flowing satin-touch fabric that drapes beautifully.',
      'isFeatured': true,
    },
    {
      'id': '3',
      'name': 'Burgundy Satin Slip Dress',
      'brand': 'Zara',
      'price': 9500,
      'oldPrice': 14200,
      'rating': 4.7,
      'reviews': 302,
      'category': 'Women',
      'image': 'assets/images/burgundy_satin_dress.jpg',
      'images': ['assets/images/burgundy_satin_dress.jpg'],
      'sizes': ['XS', 'S', 'M', 'L'],
      'colors': [0xFF8B1A2C, 0xFF1A1A2E, 0xFF3D2B1A],
      'description':
          'Luxurious satin slip dress with a cowl neckline and delicate spaghetti straps. This rich burgundy piece transitions effortlessly from day to evening.',
      'isFeatured': true,
    },
    {
      'id': '4',
      'name': 'Camp Collar Shirt',
      'brand': 'H&M',
      'price': 3675,
      'oldPrice': 5250,
      'rating': 4.3,
      'reviews': 156,
      'category': 'Men',
      'image': 'assets/images/camp_collar_shirt.jpg',
      'images': ['assets/images/camp_collar_shirt.jpg'],
      'sizes': ['S', 'M', 'L', 'XL', 'XXL'],
      'colors': [0xFF9E8A6F, 0xFF2C3E50, 0xFFFFFFFF],
      'description':
          'Relaxed-fit camp collar shirt in a warm khaki tone. Crafted from a smooth twill blend with a clean patch pocket detail. A versatile essential for any wardrobe.',
      'isFeatured': false,
    },
    {
      'id': '5',
      'name': 'Oxford Blue Formal Shirt',
      'brand': 'Charles Tyrwhitt',
      'price': 7800,
      'oldPrice': 11200,
      'rating': 4.9,
      'reviews': 421,
      'category': 'Men',
      'image': 'assets/images/blue_formal_shirt.webp',
      'images': ['assets/images/blue_formal_shirt.webp'],
      'sizes': ['14.5', '15', '15.5', '16', '16.5', '17'],
      'colors': [0xFFADD8E6, 0xFFFFFFFF, 0xFF1A3A5C],
      'description':
          'Classic non-iron Oxford shirt in a soft sky blue. Features a button-down collar, single-button cuffs, and a tailored fit. Perfect for the office or smart-casual occasions.',
      'isFeatured': true,
    },
    {
      'id': '6',
      'name': 'Slim Fit Black Trousers',
      'brand': 'Banana Republic',
      'price': 6440,
      'oldPrice': 9200,
      'rating': 4.5,
      'reviews': 289,
      'category': 'Men',
      'image': 'assets/images/black_slim_trousers.jpg',
      'images': ['assets/images/black_slim_trousers.jpg'],
      'sizes': ['28', '30', '32', '34', '36', '38'],
      'colors': [0xFF1A1A1A, 0xFF3A3A3A, 0xFF5C5C5C],
      'description':
          'Tailored slim-fit chino trousers in a rich black. Made from a stretch-cotton blend for all-day comfort. A cornerstone piece that pairs with everything.',
      'isFeatured': false,
    },
    {
      'id': '7',
      'name': 'Gold Bridal Jewellery Set',
      'brand': 'Noori',
      'price': 4850,
      'oldPrice': 7500,
      'rating': 4.6,
      'reviews': 178,
      'category': 'Jewellery',
      'image': 'assets/images/gold_jewelry_set.jpg',
      'images': ['assets/images/gold_jewelry_set.jpg'],
      'sizes': ['One Size'],
      'colors': [0xFFD4AF37, 0xFFFFFFFF, 0xFFCC3B3B],
      'description':
          'Exquisite bridal jewellery set featuring a long layered necklace, matching maang tikka, and drop earrings. Adorned with ruby-red and pearl accents on a gold-tone base.',
      'isFeatured': true,
    },
    {
      'id': '8',
      'name': 'Black Leather Tote',
      'brand': 'Coach',
      'price': 18500,
      'oldPrice': 26000,
      'rating': 4.8,
      'reviews': 94,
      'category': 'Bags',
      'image': 'assets/images/black_leather_bag.jpg',
      'images': ['assets/images/black_leather_bag.jpg'],
      'sizes': ['One Size'],
      'colors': [0xFF0E0E10, 0xFF3B2B1A, 0xFF4A4A4A],
      'description':
          'Structured minimalist tote bag in full-grain black leather. Features a top-handle design with an open top and spacious interior. A true forever piece.',
      'isFeatured': true,
    },
    {
      'id': '9',
      'name': 'Nike Air Max 97',
      'brand': 'Nike',
      'price': 22000,
      'oldPrice': 28000,
      'rating': 4.9,
      'reviews': 632,
      'category': 'Shoes',
      'image': 'assets/images/nike_airmax97.webp',
      'images': ['assets/images/nike_airmax97.webp'],
      'sizes': ['38', '39', '40', '41', '42', '43', '44', '45'],
      'colors': [0xFF9E9E9E, 0xFF1A1A1A, 0xFFCC3B2E],
      'description':
          'Iconic Nike Air Max 97 in a sleek silver and grey colourway with red Swoosh accents. Full-length Air cushioning for maximum comfort with bold streetwear style.',
      'isFeatured': false,
    },
    {
      'id': '10',
      'name': 'Puma Court Classic',
      'brand': 'Puma',
      'price': 9800,
      'oldPrice': 13500,
      'rating': 4.4,
      'reviews': 211,
      'category': 'Shoes',
      'image': 'assets/images/puma_court_white.jpg',
      'images': ['assets/images/puma_court_white.jpg'],
      'sizes': ['36', '37', '38', '39', '40', '41', '42', '43'],
      'colors': [0xFFFFFFFF, 0xFFF0F0F0, 0xFFE0E0E0],
      'description':
          'Crisp all-white leather court sneaker with a clean profile and cushioned sole. Versatile and timeless — pairs with everything from joggers to tailored trousers.',
      'isFeatured': false,
    },
  ];
}
