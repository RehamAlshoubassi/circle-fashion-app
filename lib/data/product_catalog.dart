import '../models/product.dart';

//store products
const productCatalog = <Product>[
  Product(
    id: 'trenchcoat',
    name: 'Trenchcoat',
    nameAr: 'معطف ترنش',
    category: ProductCategory.coats,
    price: 120,
    images: [
      'assets/products/p44.png',
      'assets/products/p43.png',
      'assets/products/p45.png',
    ],
    description:
        'A long, relaxed trenchcoat with a wide collar and button front. A timeless layer you can wear season after season.',
    descriptionAr:
        'معطف طويل بقصة واسعة وياقة عريضة وأزرار أمامية. قطعة كلاسيكية ترتديها موسمًا بعد موسم.',
  ),
  Product(
    id: 'belted-skirt',
    name: 'Belted Skirt',
    nameAr: 'تنورة بحزام',
    category: ProductCategory.bottoms,
    price: 45,
    images: [
      'assets/products/p49.png',
      'assets/products/p50.png',
      'assets/products/p51.png',
    ],
    description:
        'A flowing midi skirt with a matching belt that sits at the waist. Easy to pair with shirts and knitwear.',
    descriptionAr:
        'تنورة ميدي منسدلة مع حزام مطابق عند الخصر. سهلة التنسيق مع القمصان والكنزات.',
  ),
  Product(
    id: 'women-blazer',
    name: 'Women Blazer',
    nameAr: 'بليزر نسائي',
    category: ProductCategory.suits,
    price: 44,
    images: [
      'assets/products/p23.png',
      'assets/products/p22.png',
      'assets/products/p24.png',
    ],
    description:
        'A tailored blazer with a clean cut, made to dress up a simple outfit for work or events.',
    descriptionAr:
        'بليزر بقصة أنيقة ومرتبة، يضيف لمسة رسمية لأي إطلالة بسيطة في العمل أو المناسبات.',
  ),
  Product(
    id: 'jumpsuit',
    name: 'Jumpsuit',
    nameAr: 'جمبسوت',
    category: ProductCategory.dresses,
    price: 80,
    images: [
      'assets/products/p31.png',
      'assets/products/p33.png',
      'assets/products/p32.png',
    ],
    description:
        'A one-piece jumpsuit with a tie neck and wide legs. Comfortable and modest with a polished look.',
    descriptionAr:
        'جمبسوت قطعة واحدة بربطة عند الرقبة وأرجل واسعة. مريح ومحتشم بإطلالة راقية.',
  ),
  Product(
    id: 'formal-suit',
    name: 'Formal Suit',
    nameAr: 'بدلة رسمية',
    category: ProductCategory.suits,
    price: 100,
    images: [
      'assets/products/p1.png',
      'assets/products/p2.png',
      'assets/products/p3.png',
    ],
    description:
        'A two-piece formal suit with a structured jacket and straight trousers.',
    descriptionAr: 'بدلة رسمية من قطعتين: جاكيت بقصة محددة وبنطال مستقيم.',
  ),
  Product(
    id: 'short-sleeve-shirt',
    name: 'Short Sleeve Shirt',
    nameAr: 'قميص بأكمام قصيرة',
    category: ProductCategory.tops,
    price: 50,
    images: [
      'assets/products/p5.png',
      'assets/products/p4.png',
      'assets/products/p6.png',
    ],
    description:
        'A light short sleeve shirt with a soft collar, cool enough for warm days.',
    descriptionAr: 'قميص خفيف بأكمام قصيرة وياقة ناعمة، مناسب للأيام الدافئة.',
  ),
  Product(
    id: 'long-sleeve-shirt',
    name: 'Long Sleeve Shirt',
    nameAr: 'قميص بأكمام طويلة',
    category: ProductCategory.tops,
    price: 55,
    images: [
      'assets/products/p7.png',
      'assets/products/p8.png',
      'assets/products/p9.png',
    ],
    description:
        'A long sleeve button-down shirt in a deep tone, smart for the office or evenings out.',
    descriptionAr: 'قميص بأزرار وأكمام طويلة بلون عميق، أنيق للعمل أو السهرات.',
  ),
  Product(
    id: 'formal-pants',
    name: 'Formal Pants',
    nameAr: 'بنطال رسمي',
    category: ProductCategory.bottoms,
    price: 50,
    images: [
      'assets/products/p59.png',
      'assets/products/p60.png',
      'assets/products/p61.png',
    ],
    description:
        'Straight-leg formal pants with a neat crease and a comfortable waist.',
    descriptionAr: 'بنطال رسمي بقصة مستقيمة وكسرة مرتبة وخصر مريح.',
  ),
  Product(
    id: 'phelps-dress',
    name: 'Phelps Dress',
    nameAr: 'فستان فيلبس',
    category: ProductCategory.dresses,
    price: 70,
    images: [
      'assets/products/p52.png',
      'assets/products/p53.png',
      'assets/products/p54.png',
    ],
    description:
        'A long dress with flared sleeves and a fitted waist for special occasions.',
    descriptionAr: 'فستان طويل بأكمام واسعة وخصر محدد، مناسب للمناسبات الخاصة.',
  ),
  Product(
    id: 'ruffled-maxi-dress',
    name: 'Ruffled Maxi Dress',
    nameAr: 'فستان ماكسي بكشكش',
    category: ProductCategory.dresses,
    price: 60,
    images: [
      'assets/products/p34.png',
      'assets/products/p35.png',
      'assets/products/p36.png',
    ],
    description:
        'A maxi dress with a ruffled hem and a bow at the neck, light and elegant.',
    descriptionAr: 'فستان ماكسي بأطراف مكشكشة وفيونكة عند الرقبة، خفيف وأنيق.',
  ),
  Product(
    id: 'long-sleeve-dress',
    name: 'Long Sleeve Dress',
    nameAr: 'فستان بأكمام طويلة',
    category: ProductCategory.dresses,
    price: 70,
    images: [
      'assets/products/p39.png',
      'assets/products/p38.png',
      'assets/products/p37.png',
    ],
    description:
        'A floor-length dress with a high neck and long sleeves in a warm neutral shade.',
    descriptionAr:
        'فستان طويل حتى الأرض بياقة عالية وأكمام طويلة بلون دافئ هادئ.',
  ),
  Product(
    id: 'ruffle-midi-dress',
    name: 'Ruffle Midi Dress',
    nameAr: 'فستان ميدي بكشكش',
    category: ProductCategory.dresses,
    price: 70,
    images: [
      'assets/products/p71.png',
      'assets/products/p70.png',
      'assets/products/p72.png',
    ],
    description: 'A midi dress with ruffle details and a soft, airy fabric.',
    descriptionAr: 'فستان ميدي بتفاصيل مكشكشة وقماش ناعم خفيف.',
  ),
  Product(
    id: 'denim-shirt',
    name: 'Denim Shirt',
    nameAr: 'قميص جينز',
    category: ProductCategory.tops,
    price: 40,
    images: [
      'assets/products/p66.png',
      'assets/products/p65.png',
      'assets/products/p67.png',
    ],
    description:
        'A casual denim-look shirt with short sleeves and a chest pocket.',
    descriptionAr: 'قميص كاجوال بمظهر الجينز وأكمام قصيرة وجيب على الصدر.',
  ),
  Product(
    id: 'cargo-pants',
    name: 'Cargo Pants',
    nameAr: 'بنطال كارغو',
    category: ProductCategory.bottoms,
    price: 35,
    images: [
      'assets/products/p16.png',
      'assets/products/p17.png',
      'assets/products/p18.png',
    ],
    description:
        'Relaxed cargo pants with side pockets, made for everyday comfort.',
    descriptionAr: 'بنطال كارغو مريح بجيوب جانبية للاستخدام اليومي.',
  ),
  Product(
    id: 'embroidered-t-shirt',
    name: 'Embroidered T-Shirt',
    nameAr: 'تيشيرت مطرّز',
    category: ProductCategory.tops,
    price: 57,
    images: [
      'assets/products/p62.png',
      'assets/products/p63.png',
      'assets/products/p64.png',
    ],
    description: 'A cotton t-shirt with an embroidered neckline pattern.',
    descriptionAr: 'تيشيرت قطني بتطريز على فتحة الرقبة.',
  ),
  Product(
    id: 'sleeveless-jacket',
    name: 'Sleeveless Jacket',
    nameAr: 'جاكيت بدون أكمام',
    category: ProductCategory.coats,
    price: 59,
    images: [
      'assets/products/p14.png',
      'assets/products/p13.png',
      'assets/products/p15.png',
    ],
    description:
        'A sleeveless jacket that adds a light layer over shirts and dresses.',
    descriptionAr: 'جاكيت بدون أكمام يضيف طبقة خفيفة فوق القمصان والفساتين.',
  ),
];

Product? findProduct(String id) {
  for (final product in productCatalog) {
    if (product.id == id) return product;
  }
  return null;
}
