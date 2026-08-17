class Product {
  final String id;
  final String name;
  final String imageUrl;
  final String category;
  final String emoji;
  final String
  temuLink; // placeholder for now — real affiliate links come later

  const Product({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.category,
    required this.temuLink,
    this.emoji = '🛍️',
  });
}

// Product data with local asset images
final List<Product> placeholderProducts = [
  Product(
    id: '1',
    name:
        '6pcs Set: 1 Notebook + 2 Pens + 3 Stickers. A5 Magnetic Closure Notebook with Thick Paper, Ideal for College Student Back-to-School Gifts, Magnetic Bookmark, and Elastic Seal Business Office Notepad',
    imageUrl: 'assets/images/img_1.jpeg',
    category: 'Home',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '📓',
  ),
  Product(
    id: '2',
    name:
        "Women'S Black Wireless Bra Sexy Strapless Non-Slip Side Buckle Detachable Chest Pad Cross Beautiful Back Strapless Bra",
    imageUrl: 'assets/images/img_2.jpeg',
    category: 'Fashion',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '👙',
  ),
  Product(
    id: '3',
    name: 'Pro Makeup Brush Set',
    imageUrl: 'assets/images/img_3.jpeg',
    category: 'Beauty',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '💄',
  ),
  Product(
    id: '4',
    name:
        'Compact Smart Trash Can for Home Use, Built-in Motion Sensor for Quick Lid Opening, 16L Smart Kitchen Trash Can, Smart Bathroom Trash Can, Multi-Scene Use, Automatic Sensor Smart Trash Can Suitable for Bathrooms, Offices, Kitchens, Dorms',
    imageUrl: 'assets/images/img_4.jpeg',
    category: 'Home',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '🗑️',
  ),
  Product(
    id: '5',
    name:
        '1pc/3pcs Egg White Separator, Egg Yolk Separator, Egg White Filter, Plastic Egg White Strainer, Kitchen Cooking Egg Separator, Kitchen Gadget, Kitchen Tool, Back to School Supplies',
    imageUrl: 'assets/images/img_5.jpeg',
    category: 'Home',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '🍳',
  ),
  Product(
    id: '6',
    name:
        'Holographic Body Highlighter Liquid, Waterproof, Long-Lasting Shine, Pearlescent Body, Glossy Makeup for Face and Body, Suitable for All Light Skin Tones, Ideal for Birthdays, Parties, Weddings, and Christmas Gifts. with Plant Squalane',
    imageUrl: 'assets/images/img_6.jpeg',
    category: 'Beauty',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '✨',
  ),
  Product(
    id: '7',
    name:
        'A Pair of Elegant Pointed-toe High-heel Sandals, Featuring a Sleek Pointed Design That Outlines a Fashionable Silhouette. Adorned with Metal Buckle Straps, They Add a Touch of Noble Elegance.',
    imageUrl: 'assets/images/img_7.jpeg',
    category: 'Fashion',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '👠',
  ),
  Product(
    id: '8',
    name: 'Cherry Blossom Press-On Nails',
    imageUrl: 'assets/images/img_8.jpeg',
    category: 'Beauty',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '💅',
  ),
  Product(
    id: '9',
    name:
        '1pc/2pcs Stainless Steel Kitchen Sink Drain Screens - Anti-Clogging, Porous Bowl Design with Multiple Holes for Efficient Water Flow, Ideal for Vegetable Washing and Floor Drainage, Kitchen Drainage Solution',
    imageUrl: 'assets/images/img_9.jpeg',
    category: 'Home',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '🚿',
  ),
  Product(
    id: '10',
    name: 'Gold Pearl Jewelry Collection',
    imageUrl: 'assets/images/img_10.jpeg',
    category: 'Fashion',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '💍',
  ),
  Product(
    id: '11',
    name: 'Posture Corrector Brace',
    imageUrl: 'assets/images/img_11.jpeg',
    category: 'Health',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '🧘',
  ),
  Product(
    id: '12',
    name:
        '16pcs Unbreakable Plates, Shatterproof Dinnerware Set, Microwave Dishwasher Safe, Reusable Dinnerware, Black 4 Dinner Plates, 4 Dessert Plates, 4 Bowls, 4 Cups - Great for Camping And Everyday Use',
    imageUrl: 'assets/images/img_12.jpeg',
    category: 'Home',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '🍽️',
  ),
  Product(
    id: '13',
    name:
        "Easy Short Women'S Wallet Student Ticket Clip Multifunctional Card Holder Change Three Fold Ultra-Thin Glossy Wallet",
    imageUrl: 'assets/images/img_13.jpeg',
    category: 'Fashion',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '👛',
  ),
  Product(
    id: '14',
    name:
        "Women's Body Bikini Hair Removal Shaver with 6-Layer Stainless Steel Replaceable Blades, Manual Safety Razor Head",
    imageUrl: 'assets/images/img_14.jpeg',
    category: 'Beauty',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '🪒',
  ),
  Product(
    id: '15',
    name:
        'Seashell Soap Storage Box Dormitory Soap Box Light Luxury High-End Ornament Bathroom Creative No-Punch Soap Storage Box',
    imageUrl: 'assets/images/img_15.jpeg',
    category: 'Home',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '🐚',
  ),
  Product(
    id: '16',
    name: 'Cozy Cross-Band Slippers',
    imageUrl: 'assets/images/img_16.jpeg',
    category: 'Fashion',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '🩴',
  ),
  Product(
    id: '17',
    name:
        "Petite Women'S Bow Slippers, Fairy Style Ultra-Light Polyurethane Thick Sole Wedge Flip-Flops, Women Shoes",
    imageUrl: 'assets/images/img_17.jpeg',
    category: 'Fashion',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '👡',
  ),
  Product(
    id: '18',
    name: 'Color Block Cami Top Set',
    imageUrl: 'assets/images/img_18.jpeg',
    category: 'Fashion',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '👚',
  ),
  Product(
    id: '19',
    name:
        'Car Vent Clip Air Freshener Long-Lasting Fragrance, Odor Eliminator for Car, Home, Wardrobe, and Bathroom, Creative Hanging Air Freshener for Vehicle and Household Use',
    imageUrl: 'assets/images/img_19.jpg',
    category: 'Fashion',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '🚗',
  ),
  Product(
    id: '20',
    name:
        '1pc Sanitary Napkin Storage Bag Flannel Thickened Sanitary Napkin Storage Bag Portable Mini Sanitary Pad Storage Bag Large-Capacity Small-Item Cosmetics Lipstick Storage Pouch Travel Organizer',
    imageUrl: 'assets/images/img_20.jpg',
    category: 'Fashion',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '👝',
  ),
  Product(
    id: '21',
    name:
        "100 Purple Flat-top Garbage Bags, Suitable for Home, Kitchen, Office and Outdoor Cleaning! Quick and Easy Storage, Leak-proof and Mess-free, These Garbage Bags Are Suitable for Both Kitchen and Living Room Use, Clean and High-quality.",
    imageUrl: 'assets/images/img_21.jpg',
    category: 'Fashion',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '🗑️',
  ),
  Product(
    id: '22',
    name:
        'Portable Selfie Light Video Conference Lighting with Clip for Phone Camera, Clip on LED Light for Video Conference, 3 Lighting Modes, Rechargeable, Portable, Suitable for Laptops/Phones/Tablets/Call/Makeup Suitable for Selfies And Live Streaming',
    imageUrl: 'assets/images/img_22.jpg',
    category: 'Fashion',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '💡',
  ),
  Product(
    id: '23',
    name:
        "Women'S Black Lace Mary Jane Flats Vintage Ankle Strap Metal Buckle Flat Shoes French Casual Comfy Ballet Pumps for Dress Daily Wear, Women Shoes Elegant Women Shoes Classy Lady Shoes",
    imageUrl: 'assets/images/img_23.jpg',
    category: 'Fashion',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '👞',
  ),
  Product(
    id: '24',
    name:
        'Large-capacity Foldable Laundry Hamper with Hook, Made of Breathable and Durable Mesh Fabric, Lightweight and Portable, Suitable for Storing Laundry, Plush, and Blankets. Features a Foldable Design, Ideal for Small Spaces and Travel',
    imageUrl: 'assets/images/img_24.jpg',
    category: 'Fashion',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '🧺',
  ),
  Product(
    id: '25',
    name:
        'USB Mini Household Sealer with Lithium Battery, Snack Bag Sealer in 2 Colors, Suitable for Picnics and Outings, Portable Handheld Plastic Bag Sealer with Magnetic Function, Includes Charging Cable, 16W Power Consumption, Perfect for Home Use',
    imageUrl: 'assets/images/img_25.jpeg',
    category: 'Fashion',
    temuLink: 'https://temu.to/k/e4nw1q8jvpb',
    emoji: '🔌',
  ),
];
