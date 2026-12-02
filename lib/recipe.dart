
class Recipe {
  final String title;
  final String time;
  final String? image; // جعل الصورة اختيارية (تسمح بقبول قيمة فارغة)
  final List<String> ingredients;
  final List<String> steps;
  final String category;
  final bool isUserAdded; // للتمييز بين الوصفات الجاهزة والمضافة من المستخدم لتفعيل الحذف

  Recipe({
    required this.title,
    required this.time,
    this.image,
    required this.ingredients,
    required this.steps,
    required this.category,
    this.isUserAdded = false,
  });

  @override
  String toString() => '$title Time: $time';
}

// قائمة الوصفات العامة
List<Recipe> dummyRecipes = [
  Recipe(
    title: 'بانكيك الموز السريع',
    time: '15 دقيقة',
    image: 'assets/images/pancake.jpeg',
    ingredients: ['1 كوب طحين', '1 بيضة', '3/4 كوب حليب', 'ملعقة سكر', 'موزة مقطعة'],
    steps: [
      'اخلط الطحين، البيض والحليب جيداً في وعاء.',
      'سخن مقلاة غير مسرّبة على النار.',
      'اسكب الخليط واقلبه حتى ينضج ويصبح ذهبي اللون.',
      'قدمه مع شرائح الموز.'
    ],
    category: 'حلويات',
    isUserAdded: false,
  ),
  Recipe(
    title: 'سلطة سيزر الدجاج',
    time: '20 دقيقة',
    image: 'assets/images/caesar_salad.jpeg',
    ingredients: ['خس طازج مقطع', 'صدر دجاج مشوي ومقطع', 'صلصة سيزر', 'خبز محمص (كروتون)'],
    steps: [
      'اغسل الخس جيداً وقطه إلى قطع متوسطة.',
      'أضف قطع الدجاج المشوي فوق الخس.',
      'رش صلصة السيزر والخبز المحمص واخلطهما بلطف.'
    ],
    category: 'طبخ',
    isUserAdded: false,
  ),
  Recipe(
    title: 'عصير الأفوكادو بالعسل',
    time: '5 دقائق',
    image: 'assets/images/avocado_smoothie.jpeg',
    ingredients: ['1 حبة أفوكادو ناضجة', '1 كوب حليب بارد', 'ملعقة عسل كبيرة', 'مكسرات للتزيين'],
    steps: [
      'ضع الأفوكادو والحليب والعسل في الخلاط الكهربائي.',
      'اخلط المكونات جيداً حتى تصبح ناعمة وكثيفة.',
      'اسكبها في كوب وزينها بالمكسرات.'
    ],
    category: 'مشروبات',
    isUserAdded: false,
  ),
];