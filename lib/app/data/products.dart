final List<Map<String, dynamic>> mockProducts = List.generate(
  12,
  (index) => {
    "imagePath": "assets/images/portion.png",
    "title": "Ração ProPeixe 32% - Anhambi (Produto ${index + 1})",
    "price": (23.99 + index).toStringAsFixed(2),
  },
);
