import 'package:flutter/material.dart';

class FlipkartFilterResult {
  final List<String> genders;
  final List<String> categories;
  final double minPrice;
  final double maxPrice;
  final double minRating;

  FlipkartFilterResult({
    required this.genders,
    required this.categories,
    required this.minPrice,
    required this.maxPrice,
    required this.minRating,
  });
}

class FlipkartFilterScreen extends StatefulWidget {
  const FlipkartFilterScreen({super.key});

  @override
  State<FlipkartFilterScreen> createState() =>
      _FlipkartFilterScreenState();
}

class _FlipkartFilterScreenState
    extends State<FlipkartFilterScreen> {
  int selectedIndex = 0;

  final List<String> leftMenu = [
    "Gender",
    "Category",
    "Price",
    "Rating",
  ];

  List<String> selectedGenders = [];
  List<String> selectedCategories = [];

  RangeValues priceRange = const RangeValues(0, 2000);
  double selectedRating = 0;

  final List<String> genderOptions = [
    "Men",
    "Women",
    "Kids",
  ];

  final List<String> categoryOptions = [
    "Fashion",
    "Accessories",
    "Home Set"
  ];

  Widget buildRightPanel() {
    switch (selectedIndex) {
      case 0:
        return buildCheckboxList(
            genderOptions, selectedGenders);
      case 1:
        return buildCheckboxList(
            categoryOptions, selectedCategories);
      case 2:
        return buildPriceSlider();
      case 3:
        return buildRatingFilter();
      default:
        return const SizedBox();
    }
  }

  Widget buildCheckboxList(
      List<String> options, List<String> selectedList) {
    return ListView(
      children: options.map((option) {
        return CheckboxListTile(
          value: selectedList.contains(option),
          title: Text(option),
          onChanged: (value) {
            setState(() {
              if (value == true) {
                selectedList.add(option);
              } else {
                selectedList.remove(option);
              }
            });
          },
        );
      }).toList(),
    );
  }

  Widget buildPriceSlider() {
    return Column(
      children: [
        RangeSlider(
          values: priceRange,
          min: 0,
          max: 2000,
          divisions: 20,
          labels: RangeLabels(
            "₹${priceRange.start.toInt()}",
            "₹${priceRange.end.toInt()}",
          ),
          onChanged: (values) {
            setState(() {
              priceRange = values;
            });
          },
        ),
        Text(
            "₹${priceRange.start.toInt()} - ₹${priceRange.end.toInt()}"),
      ],
    );
  }

  Widget buildRatingFilter() {
    return Column(
      children: [5, 4, 3, 2, 1].map((rating) {
        return RadioListTile<double>(
          value: rating.toDouble(),
          groupValue: selectedRating,
          title: Row(
            children: [
              Text("$rating"),
              const Icon(Icons.star, color: Colors.orange),
              const Text(" & above"),
            ],
          ),
          onChanged: (value) {
            setState(() {
              selectedRating = value!;
            });
          },
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Filters"),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                selectedGenders.clear();
                selectedCategories.clear();
                priceRange =
                const RangeValues(0, 2000);
                selectedRating = 0;
              });
            },
            child: const Text(
              "Clear All",
              style: TextStyle(color: Colors.red),
            ),
          )
        ],
      ),
      body: Row(
        children: [
          // LEFT SIDE
          Container(
            width: 120,
            color: Colors.grey.shade200,
            child: ListView.builder(

              itemCount: leftMenu.length,
              itemBuilder: (context, index) {
                return ListTile(
                  selected: selectedIndex == index,
                  selectedTileColor: Colors.white,
                  title: Text(leftMenu[index]),
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                );
              },
            ),
            ),

          // RIGHT SIDE
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: buildRightPanel(),
            ),
          )
        ],
      ),
      bottomNavigationBar: Padding(

        padding: const EdgeInsets.all(10),
        child: ElevatedButton(
          style:ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: Colors.black,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onPressed: () {
            Navigator.pop(
              context,
              FlipkartFilterResult(
                genders: selectedGenders,
                categories: selectedCategories,
                minPrice: priceRange.start,
                maxPrice: priceRange.end,
                minRating: selectedRating,
              ),
            );
          },
          child: const Text("APPLY FILTERS"),
        ),
      ),
    );
  }
}