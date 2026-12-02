
import 'package:flutter/material.dart';
import 'recipe.dart';
import 'recipe_detail_screen.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Recipe> filteredRecipes = dummyRecipes;
  final TextEditingController searchController = TextEditingController();
  String selectedCategory = 'الكل';

  void _filterRecipes(String query) {
    setState(() {
      filteredRecipes = dummyRecipes.where((recipe) {
        final matchesQuery = recipe.title.toLowerCase().contains(query.toLowerCase());
        final matchesCategory = selectedCategory == 'الكل' || recipe.category == selectedCategory;
        return matchesQuery && matchesCategory;
      }).toList();
    });

    if (query.trim().isNotEmpty) {
      final exactMatch = dummyRecipes.firstWhere(
            (recipe) => recipe.title.toLowerCase() == query.trim().toLowerCase(),
        orElse: () => Recipe(title: '', time: '', ingredients: [], steps: [], category: ''),
      );

      if (exactMatch.title.isNotEmpty) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RecipeDetailScreen(recipe: exactMatch),
          ),
        );
      }
    }
  }

  // حذف الوصفة المضافة
  void _deleteRecipe(Recipe recipe) {
    setState(() {
      dummyRecipes.remove(recipe);
      _filterRecipes(searchController.text);
    });
  }

  void _showAddRecipeDialog() {
    final titleController = TextEditingController();
    final timeController = TextEditingController();
    final ingredientsController = TextEditingController();
    final stepsController = TextEditingController();
    String chosenCategory = 'طبخ';

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('إضافة وصفة جديدة 🍳', style: TextStyle(color: Color(0xFFB71C1C), fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: titleController, decoration: const InputDecoration(labelText: 'اسم الوصفة')),
                TextField(controller: timeController, decoration: const InputDecoration(labelText: 'وقت التحضير (مثال: 20 دقيقة)')),
                TextField(controller: ingredientsController, decoration: const InputDecoration(labelText: 'المكونات (افصل بينها بفاصلة ,)')),
                TextField(controller: stepsController, decoration: const InputDecoration(labelText: 'الخطوات (افصل بينها بفاصلة ,)')),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: chosenCategory,
                  items: ['طبخ', 'حلويات', 'مشروبات'].map((cat) {
                    return DropdownMenuItem(value: cat, child: Text(cat));
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) chosenCategory = val;
                  },
                  decoration: const InputDecoration(labelText: 'اختر التصنيف'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFB71C1C), foregroundColor: Colors.white),
              onPressed: () {
                if (titleController.text.isNotEmpty) {
                  setState(() {
                    dummyRecipes.add(
                      Recipe(
                        title: titleController.text,
                        time: timeController.text.isNotEmpty ? timeController.text : '15 دقيقة',
                        image: null, // بدون صورة نهائياً لتفادي ظهور صور عشوائية
                        ingredients: ingredientsController.text.split(','),
                        steps: stepsController.text.split(','),
                        category: chosenCategory,
                        isUserAdded: true, // مؤشر بأنها مضافة من المستخدم وقابلة للحذف
                      ),
                    );
                    _filterRecipes(searchController.text);
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('إضافة'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick Flavors 🍳', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFFB71C1C),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFB71C1C),
        onPressed: _showAddRecipeDialog,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                TextField(
                  controller: searchController,
                  onChanged: _filterRecipes,
                  decoration: InputDecoration(
                    hintText: 'ابحث عن اسم الوصفة (اكتب الاسم بالكامل للانتقال)...',
                    prefixIcon: const Icon(Icons.search, color: Color(0xFFB71C1C)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(color: Color(0xFFB71C1C)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(color: Color(0xFFB71C1C), width: 2),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: ['الكل', 'طبخ', 'حلويات', 'مشروبات'].map((cat) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: ChoiceChip(
                          label: Text(cat),
                          selected: selectedCategory == cat,
                          selectedColor: const Color(0xFFB71C1C),
                          labelStyle: TextStyle(color: selectedCategory == cat ? Colors.white : Colors.black),
                          onSelected: (bool selected) {
                            setState(() {
                              selectedCategory = cat;
                              _filterRecipes(searchController.text);
                            });
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredRecipes.length,
              itemBuilder: (context, index) {
                final recipe = filteredRecipes[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    // إذا لم تكن هناك صورة، لا يتم عرض أي عنصر في الـ leading لتجنب الأخطاء
                    leading: recipe.image != null
                        ? ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        recipe.image!,
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    )
                        : Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.restaurant_menu, color: Colors.red),
                    ),
                    title: Text(
                      recipe.title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6.0),
                      child: Text('⏱️ وقت التحضير: ${recipe.time} | 📂 ${recipe.category}', style: const TextStyle(color: Colors.grey)),
                    ),
                    // إضافة زر حذف إذا كانت الوصفة أضافها المستخدم
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (recipe.isUserAdded)
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _deleteRecipe(recipe),
                          ),
                        const Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFFB71C1C)),
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RecipeDetailScreen(recipe: recipe),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}