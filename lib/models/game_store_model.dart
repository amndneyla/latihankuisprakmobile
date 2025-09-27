class GameStore {
  String name;
  String releaseDate;
  List<String> tags;
  String price;
  String about;
  List<String> imageUrls;
  double reviewAverage;
  int reviewCount;
  String linkStore;

  GameStore({
    required this.name,
    required this.releaseDate,
    required this.tags,
    required this.price,
    required this.about,
    required this.imageUrls,
    required this.reviewAverage,
    required this.reviewCount,
    required this.linkStore,
  });
}
