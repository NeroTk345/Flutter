import 'package:flutter/material.dart';
import '../../services/api.dart';
import '../../models/category.dart';
import '../../widgets/category_edit.dart';

class CategoriesList extends StatefulWidget {
  const CategoriesList({super.key});

  @override
  CategoriesListState createState() => CategoriesListState();
}

class CategoriesListState extends State<CategoriesList> {
  Future<List<Category>>? futureCategories;
  ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    futureCategories = apiService.fetchCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories List'),
      ),
      body: FutureBuilder<List<Category>>(
          future: futureCategories,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return ListView.builder(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    Category category = snapshot.data![index];
                    return ListTile(
                      title: Text(category.name),
                      trailing: IconButton(
                          onPressed: () {
                            showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                builder: (BuildContext context) {
                                  return CategoryEdit(
                                    category,
                                    onSaved: () {
                                      // Real-time update added for convenience as prep for your next lesson!
                                      setState(() {
                                        futureCategories = apiService.fetchCategories();
                                      });
                                    }
                                  );
                                });
                          },
                          icon: const Icon(Icons.edit)),
                    );
                  });
            } else if (snapshot.hasError) {
              return Center(child: Text('Fout: ${snapshot.error}'));
            }
            return const Center(child: CircularProgressIndicator());
          }),
    );
  }
}