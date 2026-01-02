/// Model untuk hasil perhitungan luka bakar
class BurnResult {
  final double totalPercentage;
  final String category;
  final String categoryColor;
  final List<String> selectedParts;

  BurnResult({
    required this.totalPercentage,
    required this.category,
    required this.categoryColor,
    required this.selectedParts,
  });

  /// Menentukan kategori berdasarkan persentase TBSA
  static BurnResult calculate(double percentage, List<String> parts) {
    String category;
    String color;

    if (percentage < 10) {
      category = 'Ringan';
      color = 'green';
    } else if (percentage <= 20) {
      category = 'Sedang';
      color = 'orange';
    } else {
      category = 'Berat';
      color = 'red';
    }

    return BurnResult(
      totalPercentage: percentage,
      category: category,
      categoryColor: color,
      selectedParts: parts,
    );
  }
}
