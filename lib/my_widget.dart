// import 'package:flutter/material.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;

// void main() {
//   runApp(MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: VillesPage(),
//   ));
// }

// class VillesPage extends StatefulWidget {
//   @override
//   State<VillesPage> createState() => _VillesPageState();
// }

// class _VillesPageState extends State<VillesPage> {

//   List<dynamic> villes = [];
//   bool isLoading = true;      // ✅ loading state
//   String errorMessage = '';   // ✅ error state

//   @override
//   void initState() {
//     super.initState();
//     fetchVilles();  // ✅ fetch on start
//   }

//   // ✅ Fetch API function
//   Future<void> fetchVilles() async {
//     try {
//       final response = await http.get(
//         Uri.parse('http://busmaroc.store/population.php'),
//       );

//       if (response.statusCode == 200) {
//         Map<String, dynamic> data = jsonDecode(response.body);
//         setState(() {
//           villes = data['villes'];   // ✅ List of Maps
//           isLoading = false;
//         });
//       } else {
//         setState(() {
//           errorMessage = 'Error: ${response.statusCode}';
//           isLoading = false;
//         });
//       }
//     } catch (e) {
//       setState(() {
//         errorMessage = 'Failed to connect: $e';
//         isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Villes du Maroc'),
//         backgroundColor: Colors.green,
//       ),
//       body: isLoading
//           ? Center(child: CircularProgressIndicator())  // ✅ loading
//           : errorMessage.isNotEmpty
//               ? Center(child: Text(errorMessage))        // ✅ error
//               : ListView.builder(
//                   itemCount: villes.length,
//                   itemBuilder: (context, index) {
//                     Map<String, dynamic> ville = villes[index]; // ✅ Map

//                     return Card(
//                       margin: EdgeInsets.all(10),
//                       elevation: 4,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [

//                           // ✅ Image
//                           Image.network(
//                             ville['image'],
//                             width: double.infinity,
//                             height: 200,
//                             fit: BoxFit.cover,
//                             errorBuilder: (context, error, stack) =>
//                                 Container(
//                                   height: 200,
//                                   color: Colors.grey[300],
//                                   child: Icon(Icons.broken_image, size: 80),
//                                 ),
//                           ),

//                           Padding(
//                             padding: EdgeInsets.all(12),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 // ✅ Ville name
//                                 Text(
//                                   ville['nom'],
//                                   style: TextStyle(
//                                     fontSize: 22,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 SizedBox(height: 5),
//                                 Text('📍 ${ville['region']}',
//                                     style: TextStyle(color: Colors.grey[600])),
//                                 SizedBox(height: 8),
//                                 Text('👥 Population: ${ville['population']['total']}'),
//                                 Text('👨 Hommes: ${ville['population']['hommes']}'),
//                                 Text('👩 Femmes: ${ville['population']['femmes']}'),
//                                 Text('📐 Surface: ${ville['surface']} km²'),
//                                 Text('🏙️ Densité: ${ville['densite']} hab/km²'),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: VillesPage(),
  ));
}

class VillesPage extends StatefulWidget {
  @override
  State<VillesPage> createState() => _VillesPageState();
}

class _VillesPageState extends State<VillesPage> {
  List<dynamic> villes = [];
  bool isLoading = true;
  String errorMessage = '';
  Map<String, dynamic>? selectedVille; // ✅ selected ville as Map

  @override
  void initState() {
    super.initState();
    fetchVilles();
  }

  Future<void> fetchVilles() async {
    try {
      final response = await http.get(
        Uri.parse('http://busmaroc.store/population.php'),
      );
      if (response.statusCode == 200) {
        Map<String, dynamic> data = jsonDecode(response.body);
        setState(() {
          villes = data['villes'];
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'Error: ${response.statusCode}';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to connect: $e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Villes du Maroc'),
        backgroundColor: const Color.fromARGB(255, 18, 57, 141),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : errorMessage.isNotEmpty
              ? Center(child: Text(errorMessage))
              : Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [

                      // ✅ Dropdown Menu
                      DropdownButtonFormField<Map<String, dynamic>>(
                        decoration: InputDecoration(
                          labelText: 'Sélectionner une ville',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          prefixIcon: Icon(Icons.location_city),
                        ),
                        value: selectedVille,
                        hint: Text('Choisir une ville...'),
                        items: villes.map((ville) {
                          return DropdownMenuItem<Map<String, dynamic>>(
                            value: ville,
                            child: Text(ville['nom']),  // ✅ show ville name
                          );
                        }).toList(),
                        onChanged: (Map<String, dynamic>? newVille) {
                          setState(() {
                            selectedVille = newVille;  // ✅ update selected
                          });
                        },
                      ),

                      SizedBox(height: 20),

                      // ✅ Show info only when a ville is selected
                      if (selectedVille != null) ...[

                        // Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            selectedVille!['image'],
                            width: double.infinity,
                            height: 200,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stack) => Container(
                              height: 200,
                              color: Colors.grey[300],
                              child: Icon(Icons.broken_image, size: 80),
                            ),
                          ),
                        ),

                        SizedBox(height: 16),

                        // Info Card
                        Card(
                          elevation: 9,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Ville Name
                                Text(
                                  selectedVille!['nom'],
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    // color: Colors.blue,
                                  ),
                                ),
                                Divider(),
                                // Region
                                Row(children: [
                                  Icon(Icons.map, color: Colors.blue),
                                  SizedBox(width: 8),
                                  Text('${selectedVille!['region']}'),
                                ]),
                                SizedBox(height: 8),
                                // Population
                                Row(children: [
                                  Icon(Icons.people, color: Colors.blue),
                                  SizedBox(width: 8),
                                  Text('Population: ${selectedVille!['population']['total']}'),
                                ]),
                                SizedBox(height: 8),
                                // Hommes
                                Row(children: [
                                  Icon(Icons.man, color: Colors.blue),
                                  SizedBox(width: 8),
                                  Text('Hommes: ${selectedVille!['population']['hommes']}'),
                                ]),
                                SizedBox(height: 8),
                                // Femmes
                                Row(children: [
                                  Icon(Icons.woman, color: Colors.blue),
                                  SizedBox(width: 8),
                                  Text('Femmes: ${selectedVille!['population']['femmes']}'),
                                ]),
                                SizedBox(height: 8),
                                // Surface
                                Row(children: [
                                  Icon(Icons.square_foot, color: Colors.blue),
                                  SizedBox(width: 8),
                                  Text('Surface: ${selectedVille!['surface']} km²'),
                                ]),
                                SizedBox(height: 8),
                                // Densité
                                Row(children: [
                                  Icon(Icons.density_medium, color: Colors.blue),
                                  SizedBox(width: 8),
                                  Text('Densité: ${selectedVille!['densite']} hab/km²'),
                                ]),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
    );
  }
} 


// import 'package:flutter/material.dart';

// class MyWidget extends StatefulWidget {
//   const MyWidget({super.key});

//   @override
//   State<MyWidget> createState() => _MyWidgetState();
// }

// class _MyWidgetState extends State<MyWidget> {

//   String? selectedValue;
//   List<String> items = ['Apple', 'Banana', 'Orange'];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Select Example')),
//       body: Center(
//         child: Column(          
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.network(     
//               'https://picsum.photos/200/300',
//               width: 200,
//               height: 300,
//               fit: BoxFit.cover,
//             ),
//             SizedBox(height: 20), // ✅ spacing
//             DropdownButton<String>(
//               hint: Text('Select a ville'),
//               value: selectedValue,
//               items: items.map((String item) {
//                 return DropdownMenuItem<String>(
//                   value: item,
//                   child: Text(item),
//                 );
//               }).toList(),
//               onChanged: (String? newValue) {
//                 setState(() {
//                   selectedValue = newValue;
//                 });
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }