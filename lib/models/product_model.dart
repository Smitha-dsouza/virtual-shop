import 'package:flutter/material.dart';

class Product {
  final String id;
  final List<String> categories;
  final String title;
  final String description;
  final String image;
  final String review;
  final double price;
  final List<Color> colors;
  final String category;
  final double rate;
  int quantity;

  Product(
      {required this.id,
      required this.categories,
      required this.title,
      required this.review,
      required this.description,
      required this.image,
      required this.price,
      required this.colors,
      required this.category,
      required this.rate,
      required this.quantity});
}

/*final List<Product> all = [
  Product(
    id: "p2",
    title: "Woman Sweter",
    categories: [
      'c3',
      'c7',
    ],
    description:
        "A cozy and stylish women's sweater, perfect for layering during cooler weather. Made with soft, breathable fabric, it offers comfort and warmth without compromising on style.",
    image: "images/all/sweet.png",
    price: 120,
    colors: [
      Colors.brown,
      Colors.deepPurple,
      Colors.pink,
    ],
    category: "Woman Fashion",
    review: "(32 Reviews)",
    rate: 4.5,
    quantity: 1,
  ),
  Product(
    id: "p6",
    title: "Air Jordan",
    categories: [
      'c1',
    ],
    description:
        "Air Jordan sneakers are iconic athletic shoes known for their premium design, superior comfort, and performance features. Originally created for basketball legend Michael Jordan, they blend sport and street style, making them a staple in both the court and fashion world.",
    image: "images/shoes/Air Jordan.png",
    price: 255,
    colors: [
      Colors.grey,
      Colors.amber,
      Colors.purple,
    ],
    category: "Shoes",
    review: "(55 Reviews)",
    rate: 5.0,
    quantity: 1,
  ),
  Product(
    id: "p7",
    title: "Super Perfume",
    categories: [
      'c2',
    ],
    description:
        "Super Perfume is a luxurious fragrance that offers a captivating blend of rich, long-lasting notes. Designed for those who appreciate elegance and sophistication, it leaves a memorable impression with every wear.",
    image: "images/beauty/perfume.png",
    price: 155,
    colors: [
      Colors.purpleAccent,
      Colors.pinkAccent,
      Colors.green,
    ],
    category: "Beauty",
    review: "(99 Reviews)",
    rate: 4.7,
    quantity: 1,
  ),
  Product(
    id: "p8",
    title: "Wedding Ring",
    categories: [
      'c4',
    ],
    description:
        "A wedding ring is a symbol of eternal love and commitment, crafted with precision and timeless elegance. Made from high-quality metals and often adorned with diamonds, it represents the bond shared between partners on their special day and beyond.",
    image: "images/jewelry/wedding ring.png",
    price: 155,
    colors: [
      Colors.brown,
      Colors.purpleAccent,
      Colors.blueGrey,
    ],
    category: "Jewelry",
    review: "(80 Reviews)",
    rate: 4.5,
    quantity: 1,
  ),
  Product(
    id: "p9",
    title: "Pants",
    categories: [
      'c3',
    ],
    description:
        "Pants are versatile, comfortable garments designed for everyday wear, offering a variety of styles from casual to formal. Made from durable fabrics, they provide a perfect fit and are essential in any wardrobe for both functionality and fashion.",
    image: "images/women fashion/pants.png",
    price: 155,
    colors: [
      Colors.lightGreen,
      Colors.blueGrey,
      Colors.deepPurple,
    ],
    category: "WomenFashion",
    review: "(55 Reviews)",
    rate: 5.0,
    quantity: 1,
  ),
];


final List<Product> shoes = [
  Product(
    id: "p13",
    title: "Air Jordan",
    categories: [
      'c1',
    ],
    description:
        "Air Jordan sneakers are iconic athletic shoes known for their premium design, superior comfort, and performance features. Originally created for basketball legend Michael Jordan, they blend sport and street style, making them a staple in both the court and fashion world.",
    image: "images/shoes/Air Jordan.png",
    price: 255,
    colors: [
      Colors.grey,
      Colors.amber,
      Colors.purple,
    ],
    category: "Shoes",
    review: "(55 Reviews)",
    rate: 5.0,
    quantity: 1,
  ),
  Product(
    id: "p14",
    title: "Vans Old Skool",
    categories: [
      'c1',
    ],
    description:
        "Vans Old Skool sneakers are a classic skate shoe known for their signature side stripe and durable canvas and suede construction. Combining comfort, style, and versatility, they’ve become a popular choice for casual wear and street style.",
    image: "images/shoes/vans old skool.png",
    price: 300,
    colors: [
      Colors.blueAccent,
      Colors.blueGrey,
      Colors.green,
    ],
    category: "Shoes",
    review: "(200 Reviews)",
    rate: 5.0,
    quantity: 1,
  ),
  Product(
    id: "p15",
    title: "Women-Shoes",
    categories: [
      'c1',
    ],
    description:
        "Women's shoes offer a wide range of styles, from elegant heels to casual sneakers, providing both comfort and fashion. Designed to suit every occasion, they combine quality craftsmanship with trendy designs to elevate any outfit.",
    image: "images/shoes/women-shoes.png",
    price: 500,
    colors: [
      Colors.red,
      Colors.orange,
      Colors.greenAccent,
    ],
    category: "Shoes",
    review: "(100 Reviews)",
    rate: 4.8,
    quantity: 1,
  ),
  Product(
    id: "p16",
    title: "Sports Shoes",
    categories: [
      'c1',
    ],
    description:
        "Sports shoes are performance-driven footwear designed to provide comfort, support, and durability during physical activities. With features like cushioned soles, breathable materials, and flexible designs, they enhance athletic performance while ensuring comfort and stability.",
    image: "images/shoes/sports shoes.png",
    price: 155,
    colors: [
      Colors.deepPurpleAccent,
      Colors.orange,
      Colors.green,
    ],
    category: "Shoes",
    review: "(60 Reviews)",
    rate: 3.0,
    quantity: 1,
  ),
  Product(
    id: "p17",
    title: "White Sneaker",
    categories: [
      'c1',
    ],
    description:
        "White sneakers are a stylish and versatile footwear choice, perfect for pairing with any casual or semi-casual outfit. Known for their clean, minimalist design, they offer comfort and a fresh, modern look that complements any wardrobe.",
    image: "images/shoes/white sneaker.png",
    price: 1000,
    colors: [
      Colors.blueAccent,
      Colors.orange,
      Colors.green,
    ],
    category: "Shoes",
    review: "(00 Reviews)",
    rate: 0.0,
    quantity: 1,
  ),
];

final List<Product> beauty = [
  Product(
    id: "p18",
    title: "Face Care Product",
    categories: [
      'c2',
    ],
    description:
        "Face care products are skincare essentials designed to cleanse, hydrate, and protect the skin. From moisturizers to serums and cleansers, these products help maintain a healthy complexion by targeting specific skin concerns like dryness, acne, or aging.",
    image: "images/beauty/face care.png",
    price: 1500,
    colors: [
      Colors.pink,
      Colors.amber,
      Colors.deepOrangeAccent,
    ],
    category: "Beauty",
    review: "(200 Reviews)",
    rate: 4.0,
    quantity: 1,
  ),
  Product(
    id: "p19",
    title: "Super Perfume",
    categories: [
      'c2',
    ],
    description:
        "Super Perfume is a luxurious, high-quality fragrance that blends rich, complex notes for a long-lasting and captivating scent. With its sophisticated aroma, it leaves a memorable impression, making it perfect for special occasions or everyday elegance.",
    image: "images/beauty/perfume.png",
    price: 155,
    colors: [
      Colors.purpleAccent,
      Colors.pinkAccent,
      Colors.green,
    ],
    category: "Beauty",
    review: "(99 Reviews)",
    rate: 4.7,
    quantity: 1,
  ),
  Product(
    id: "p20",
    title: "Skin-Care Product",
    categories: [
      'c2',
    ],
    description:
        "Skin-care products are formulated to nourish, protect, and enhance the skin's health and appearance. From moisturizers and serums to cleansers and exfoliators, these products address various skin concerns like dryness, aging, and blemishes, helping you maintain a radiant and smooth complexion.",
    image: "images/beauty/face care.png",
    price: 999,
    colors: [
      Colors.black12,
      Colors.orange,
      Colors.white38,
    ],
    category: "Beauty",
    review: "(20 Reviews)",
    rate: 4.2,
    quantity: 1,
  ),
];

final List<Product> womenFashion = [
  Product(
    id: "p21",
    title: " Women Kurta",
    categories: [
      'c3',
    ],
    description:
        "A women’s kurta is a traditional and stylish garment that combines comfort with elegance. Made from lightweight fabrics, it features intricate designs or embroidery, making it perfect for casual wear or festive occasions when paired with leggings or churidar.",
    image: "images/women fashion/kurta.png",
    price: 299,
    colors: [
      Colors.grey,
      Colors.black54,
      Colors.purple,
    ],
    category: "WomenFashion",
    review: "(25 Reviews)",
    rate: 5.0,
    quantity: 1,
  ),
  Product(
    id: "p22",
    title: "Mens Jacket",
    categories: [
      'c3',
    ],
    description:
        "A men's jacket is a versatile outerwear piece designed for both style and functionality. Available in various styles, from casual bombers to sophisticated blazers, it provides warmth and comfort while elevating any outfit.",
    image: "images/women fashion/lehenga.png",
    price: 666,
    colors: [
      Colors.black,
      Colors.orange,
      Colors.green,
    ],
    category: "WomenFashion",
    review: "(100 Reviews)",
    rate: 4.0,
    quantity: 1,
  ),
  Product(
    id: "p23",
    title: "T-Shirt",
    categories: [
      'c3',
    ],
    description:
        "A T-shirt is a casual, comfortable garment made from soft fabric, perfect for everyday wear. With a variety of styles, colors, and prints, it offers effortless style and versatility for any occasion.",
    image: "images/women fashion/t-shert.png",
    price: 155,
    colors: [
      Colors.blueAccent,
      Colors.redAccent,
      Colors.deepOrangeAccent,
    ],
    category: "WomenFashion",
    review: "(20 Reviews)",
    rate: 5.0,
    quantity: 1,
  ),
  Product(
    id: "p24",
    title: "Pants",
    categories: [
      'c3',
    ],
    description:
        "Pants are essential wardrobe pieces that offer both comfort and style, available in a wide range of cuts, fabrics, and designs. From casual chinos to formal trousers, they provide the perfect fit for any occasion, ensuring both functionality and fashion.",
    image: "images/women fashion/pants.png",
    price: 155,
    colors: [
      Colors.lightGreen,
      Colors.blueGrey,
      Colors.deepPurple,
    ],
    category: "WomenFashion",
    review: "(55 Reviews)",
    rate: 5.0,
    quantity: 1,
  ),
];
final List<Product> jewelry = [
  Product(
    id: "p25",
    title: "Earrings",
    categories: [
      'c4',
    ],
    description:
        "Earrings are timeless accessories that add a touch of elegance and personality to any outfit. Available in various styles—from studs to hoops to dangly designs—they enhance your look with subtle or bold flair, making them perfect for both everyday wear and special occasions.",
    image: "images/jewelry/earrings.png",
    price: 3000,
    colors: [
      Colors.amber,
      Colors.deepPurple,
      Colors.pink,
    ],
    category: "Jewelry",
    review: "(320 Reviews)",
    rate: 4.5,
    quantity: 1,
  ),
  Product(
    id: "p26",
    title: "Jewelry-Box",
    categories: [
      'c4',
    ],
    description:
        "A jewelry box is a stylish and functional storage solution designed to keep your precious accessories organized and protected. With compartments for rings, necklaces, earrings, and bracelets, it helps preserve the condition of your jewelry while adding a decorative touch to your space.",
    image: "images/jewelry/jewelry-box.png",
    price: 300,
    colors: [
      Colors.pink,
      Colors.orange,
      Colors.redAccent,
    ],
    category: "Jewelry",
    review: "(100 Reviews)",
    rate: 5.0,
    quantity: 1,
  ),
  Product(
    id: "p27",
    title: "Wedding Ring",
    categories: [
      'c4',
    ],
    description:
        "A wedding ring is a symbol of eternal love and commitment, crafted with precious metals and often adorned with diamonds or gemstones. Worn as a reminder of the bond shared between partners, it represents the start of a lifelong journey together.",
    image: "images/jewelry/wedding ring.png",
    price: 155,
    colors: [
      Colors.brown,
      Colors.purpleAccent,
      Colors.blueGrey,
    ],
    category: "Jewelry",
    review: "(80 Reviews)",
    rate: 4.5,
    quantity: 1,
  ),
  Product(
    id: "p28",
    title: "Necklace-Jewellery",
    categories: [
      'c4',
    ],
    description:
        "A necklace is a stunning piece of jewelry that adds elegance and charm to any outfit. Whether delicate or bold, it can feature precious metals, gemstones, or unique designs, making it the perfect accessory for special occasions or everyday wear.",
    image: "images/jewelry/necklace-jewellery.png",
    price: 5000,
    colors: [
      Colors.blueAccent,
      Colors.orange,
      Colors.green,
    ],
    category: "Jewellery",
    review: "(22 Reviews)",
    rate: 3.5,
    quantity: 1,
  ),
];*/
