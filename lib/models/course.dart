class Course {
  final String name;
  final String description;
  final String category;
  final String image;
  final double actualPriceUsd;
  final double salePriceUsd;
  final String saleEnd;
  final String url;
  final String cleanUrl;
  final String couponCode;

  Course({
    required this.name,
    required this.description,
    required this.category,
    required this.image,
    required this.actualPriceUsd,
    required this.salePriceUsd,
    required this.saleEnd,
    required this.url,
    required this.cleanUrl,
    required this.couponCode,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    // Extract coupon code from URL if present
    String couponCode = '';
    String url = json['url']?.toString() ?? '';
    if (url.contains('couponCode=')) {
      couponCode = url.split('couponCode=')[1].split('&')[0];
    }

    return Course(
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      actualPriceUsd: (json['actual_price_usd'] ?? 0.0).toDouble(),
      salePriceUsd: (json['sale_price_usd'] ?? 0.0).toDouble(),
      saleEnd: json['sale_end']?.toString() ?? '',
      url: url,
      cleanUrl: json['clean_url']?.toString() ?? '',
      couponCode: couponCode,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'category': category,
      'image': image,
      'actual_price_usd': actualPriceUsd,
      'sale_price_usd': salePriceUsd,
      'sale_end': saleEnd,
      'url': url,
      'clean_url': cleanUrl,
    };
  }

  // Helper getters for compatibility with existing UI
  String get title => name;
  String get imageUrl => image;
  String get enrollmentUrl => url;
  String get expirationDate => saleEnd;
  String get instructor => 'Udemy Instructor'; // Default since not provided in API
  double get rating => 4.5; // Default rating
  int get studentsCount => 1000; // Default student count
  String get language => 'English'; // Default language
  int get duration => 10; // Default duration in hours
}

class CourseResponse {
  final List<Course> courses;
  final int total;

  CourseResponse({
    required this.courses,
    required this.total,
  });

  factory CourseResponse.fromJson(Map<String, dynamic> json) {
    final List<dynamic> coursesJson = json['courses'] ?? [];
    final List<Course> courses = coursesJson
        .map((courseJson) => Course.fromJson(courseJson))
        .toList();

    return CourseResponse(
      courses: courses,
      total: json['total'] ?? 0,
    );
  }

  // Helper getters for pagination
  int get currentPage => 1;
  int get totalPages => 1;
  int get totalCourses => total;
  bool get hasNextPage => false;
}
