import 'package:api_new_project/grocery_detaile.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class Grocery extends StatefulWidget {
  const Grocery({super.key,});

  @override
  State<Grocery> createState() => _GroceryState();
}

class _GroceryState extends State<Grocery> {
  List<Map<String, dynamic>> recipes = [];
  List<Map<String,dynamic>>ingredients=[];
  List<Map<String,dynamic>>instructions=[];
  List<Map<String,dynamic>>tags=[];
  bool isLoading = true;
  String? errorMessage;

  Future<void> fetchData() async {
    try {
      Dio dio = Dio();
      final response = await dio.get("https://dummyjson.com/recipes");
      final data = response.data;

      setState(() {
        ingredients = List<Map<String, dynamic>>.from(data['recipes'] ?? []);
        instructions = List<Map<String, dynamic>>.from(data['recipes'] ?? []);
        recipes = List<Map<String, dynamic>>.from(data['recipes'] ?? []);
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load recipes: $e';
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(" FOOD APIS",style: TextStyle(
          color: Colors.red,fontSize: 25,fontWeight: FontWeight.w500
        ),),
        backgroundColor: Colors.lightGreen,
      ),
      backgroundColor: Colors.white,
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? Center(child: Text(errorMessage!))
          : recipes.isEmpty
          ?  Center(child: Text("No recipes found"))
          : GridView.builder(
        itemCount: recipes.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10),
          itemBuilder: (context,index){
           // final tags = List<String>.from(['tags']);
            return Card(
              child: InkWell(

                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>
                  GroceryDetaile(id: recipes[index]['id'].toString(),)));
                },
                child: Container(
                  width: 120,
                  height: 120,
                  decoration:
                  BoxDecoration(
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: Column(
                    children: [SizedBox(height: 40,),
                      Center(child:
                        CircleAvatar(
                          backgroundImage: NetworkImage(recipes[index]['image']),
                        ),),
                Padding(
                  padding: const EdgeInsets.only(top: 28.0),
                  child: Text(recipes[index]['name'] ?? 'N/A',
                    style: const TextStyle(fontSize: 10,color: Colors.black,
                      fontWeight: FontWeight.w500
                    ),),
                ),
                      //Text("ingredients${ingredients[index]['ingredients']??""}"),
                     // Text("instructions${instructions[index]['instructions']??""}"),
                     //  const Text("Prep Time"),
                      // Text("${recipes[index]['prepTimeMinutes'] ?? 0} min"),
                      // const Text("Cook Time"),
                      // Text("${recipes[index]['cookTimeMinutes'] ?? 0} min"),
                       //...tags.map((tag) => Text("• $tag")),
                    ],
                  ),
                ),
              ),
            );
          })
      //     ListView.builder(
      //   padding: const EdgeInsets.all(16.0),
      //   itemCount: recipes.length,
      //   itemBuilder: (context, index) {
      //     final recipe = recipes[index];
      //    final tags = List<String>.from(recipe['tags'] ?? []);
      //
      //     return Card(
      //       margin: const EdgeInsets.symmetric(vertical: 8.0),
      //       child: Padding(
      //         padding: const EdgeInsets.all(16.0),
      //         child: Column(
      //           crossAxisAlignment: CrossAxisAlignment.start,
      //           children: [
      //             // Recipe Image
      //             if (recipe['image'] != null)
      //               Image.network(
      //                 recipe['image'],
      //                 height: 200,
      //                 width: double.infinity,
      //                 fit: BoxFit.cover,
      //                 errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
      //               ),
      //             const SizedBox(height: 16),
      //             // Recipe Name
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               children: [
      //                 const Text(
      //                   "Name",
      //                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      //                 ),
      //                 Text(
      //                   recipe['name'] ?? 'N/A',
      //                   style: const TextStyle(fontSize: 18),
      //                 ),
      //               ],
      //             ),
      //             const SizedBox(height: 20),
      //             // Ingredients
      //             const Text(
      //               "Ingredients",
      //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      //             ),
      //             Text('${ingredients[index]['ingredients']??''}'),
      //             //...ingredients.map((item) => Text("• $item")),
      //             const SizedBox(height: 20),
      //             // Instructions
      //             const Text(
      //               "Instructions",
      //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      //             ),
      //             Text('${instructions[index]['ingredients']??''}'),
      //            // ...instructions.map((step) => Text("➡ $step")),
      //             const Divider(thickness: 2),
      //             const SizedBox(height: 20),
      //             // Prep Time
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               children: [
      //                 const Text("Prep Time"),
      //                 Text("${recipe['prepTimeMinutes'] ?? 0} min"),
      //               ],
      //             ),
      //             const Divider(),
      //             // Cook Time
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               children: [
      //                 const Text("Cook Time"),
      //                 Text("${recipe['cookTimeMinutes'] ?? 0} min"),
      //               ],
      //             ),
      //             const Divider(),
      //             // Servings
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               children: [
      //                 const Text("Servings"),
      //                 Text("${recipe['servings'] ?? 0}"),
      //               ],
      //             ),
      //             const Divider(),
      //             // Difficulty
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               children: [
      //                 const Text("Difficulty"),
      //                 Text(recipe['difficulty'] ?? 'N/A'),
      //               ],
      //             ),
      //             const Divider(),
      //             // Cuisine
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               children: [
      //                 const Text("Cuisine"),
      //                 Text(recipe['cuisine'] ?? 'N/A'),
      //               ],
      //             ),
      //             const Divider(),
      //             // Calories
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               children: [
      //                 const Text("Calories per Serving"),
      //                 Text("${recipe['caloriesPerServing'] ?? 0}"),
      //               ],
      //             ),
      //             const Divider(),
      //             // Tags
      //             const Text(
      //               "Tags",
      //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      //             ),
      //            //Text(tags[index]['tags']??''),
      //
      //             ...tags.map((tag) => Text("• $tag")),
      //             const Divider(),
      //           ],
      //         ),
      //       ),
      //     );
      //   },
      // ),
    );
  }
}








// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// class Grocery extends StatefulWidget {
//   const Grocery({super.key});
//
//   @override
//   State<Grocery> createState() => _GroceryState();
// }
//
//
// class _GroceryState extends State<Grocery> {
//   List<Map<String,dynamic>>recipes=[];
//   List <Map<String,dynamic>>ingredients=[];
//   List <Map<String,dynamic>> instructions=[];
//   bool isLoading = true; // To show loading state
//   String? errorMessage;
//
//  //  int id=0;
//  //  String name='';
//  // int prepTimeMinutes=0;
//  // int cookTimeMinutes=0;
//  // int servings=0;
//  // String difficulty='';
//  // String cuisine='';
//  // int caloriesPerServing=0;
//
//   fatchData()async {
//     Dio dio = Dio();
//
//     final response = await dio.get("https://dummyjson.com/recipes/1");
//     final data = response.data;
//     // name = data['name'];
//     // prepTimeMinutes=data['prepTimeMinutes'];
//     // cookTimeMinutes=data['cookTimeMinutes'];
//     // servings=data['servings'];
//     // difficulty=data['difficulty'];
//     // cuisine=data['cuisine'];
//     // caloriesPerServing=data['caloriesPerServing'];
//
//     ingredients = List<Map<String, dynamic>>.from(data['ingredients']);
//     instructions = List<Map<String, dynamic>>.from(data['instructions']);
//     recipes=List<Map<String, dynamic>>.from(data['recipes']);
//     setState(() {
//
//     });
//   }
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     fatchData();
//     setState(() {
//
//     });
//   }
//
//     @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Grocery APIS"),
//         backgroundColor: Colors.lightGreen,
//       ),
// backgroundColor: Colors.white,
//       body:ListView.builder(
//         itemCount: recipes.length,
//           itemBuilder:(context,index){
//             final recipe = recipes[index];
//
//             final ingredients = List<String>.from(recipe['ingredients'] ?? []);
//             final instructions = List<String>.from(recipe['instructions'] ?? []);
//
//             return Column(
//               children: [SizedBox(height: 100,),
//                 const SizedBox(height: 20),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     const Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 16.0),
//                       child: Text(
//                         "Name",
//                         style: TextStyle(
//                             fontSize: 18, fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                       child: Text(
//                         recipes[index]['name'],
//                         style: const TextStyle(fontSize: 18),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 20),
//                 const Text(
//                   "Ingredients",
//                   style: TextStyle(
//                       fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 ...ingredients.map((item) => Text("• $item")),
//
//
//                 //Text(ingredients.join(recipes[index]['ingredients'])),
//                 Text("instructions",
//                   style: TextStyle(
//                       fontSize: 18, fontWeight: FontWeight.bold),),
//                 SizedBox(height: 20,),
//                 ...instructions.map((step) => Text("➡ $step")),
//
//                 //  Text(instructions.join(recipes[index]['instructions'])),
//                 // Display ingredients as a list
//                 Divider(thickness: 6,),
//                 SizedBox(height: 40,),
//                 Row(
//                   children: [
//                     Expanded(child: Text("prepTimeMinutes")),
//                     Text(recipes[index]['prepTimeMinutes']),
//                   ],
//                 ) ,
//                 Divider(),
//                 Row(
//                   children: [
//                     Expanded(child: Text("cookTimeMinutes")),
//                   //  Text(cookTimeMinutes.toString())
//                   ],
//                 ),
//                 Divider(),
//                 Row(
//                   children: [
//                     Expanded(child: Text("servings")),
//                    // Text(servings.toString())
//                   ],
//                 ),
//                 Divider(),
//                 Row(
//                   children: [
//                     Expanded(child: Text("difficulty")),
//                    // Text(difficulty)
//                   ],
//                 ),
//                 Divider(),
//                 Row(
//                   children: [
//                     Expanded(child: Text("cuisine")),
//                    // Text(cuisine)
//                   ],
//                 ),
//                 Divider(),
//                 Row(
//                   children: [
//                     Expanded(child: Text("caloriesPerServing")),
//                     Text(recipes[index]['caloriesPerServing'])
//                   ],
//                 ),
//                 Row(
//                   children: [
//                     Expanded(child: Text("tags")),
//                     Text(recipes[index]['tags']['pizza'])
//                   ],
//                 ),
//                 Row(
//                   children: [
//                     Expanded(child: Text("tags")),
//                     Text(recipes[index]['tags']['Italian'])
//                   ],
//                 ),
//                 Divider(),
//               ]
//           );
//           })
//
//
//
//
//
//     );
//   }
// }
