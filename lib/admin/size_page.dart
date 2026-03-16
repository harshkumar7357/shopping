// import 'package:flutter/material.dart';
//
// class SizePage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xffE5F3F3),
//         body: Center(
//       child: Text("Size Page", style: TextStyle(fontSize: 28)),
//     )
//     );
//   }
// }
import 'package:flutter/material.dart';

class Sizepage extends StatefulWidget {
  const Sizepage({super.key});

  @override
  State<Sizepage> createState() => _SizePageState();
}

class _SizePageState extends State<Sizepage> {

  final TextEditingController sizeController = TextEditingController();

  List<String> sizes = [
    "XS",
    "SM",
    "M",
    "L",
    "XL"
  ];

  void addSize() {
    if (sizeController.text.trim().isEmpty) return;

    setState(() {
      sizes.add(sizeController.text);
      sizeController.clear();
    });
  }

  void deleteSize(int index) {
    setState(() {
      sizes.removeAt(index);
    });
  }

  void editSize(int index) {
    sizeController.text = sizes[index];

    setState(() {
      sizes.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffE5F3F3),

      appBar: AppBar(
        title: const Text("Manage Sizes"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),

        child: Column(
          children: [

            /// ADD SIZE CARD
            Container(
              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Add New Size",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [

                      Expanded(
                        child: TextField(
                          controller: sizeController,
                          decoration: InputDecoration(
                            hintText: "Enter Size Name",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      ElevatedButton(
                        onPressed: addSize,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),

                        child: const Text("+ Add Size"),
                      )
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// SIZE LIST
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),

                child: ListView.builder(
                  itemCount: sizes.length,

                  itemBuilder: (context, index) {

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: const Color(0xffF6F6F6),
                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Row(
                        children: [

                          /// SIZE NAME
                          Expanded(
                            child: Text(
                              sizes[index],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),

                          /// EDIT BUTTON
                          IconButton(
                            icon: const Icon(
                              Icons.edit,
                              color: Colors.orange,
                            ),
                            onPressed: () => editSize(index),
                          ),

                          /// DELETE BUTTON
                          IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                            onPressed: () => deleteSize(index),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}