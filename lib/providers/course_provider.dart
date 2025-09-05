import 'package:flutter/foundation.dart';
import '../models/course.dart';
import '../services/api_service.dart';

class CourseProvider with ChangeNotifier {
  List<Course> _courses = [];
  List<Course> _searchResults = [];
  bool _isLoading = false;
  bool _isSearching = false;
  String _error = '';
  String _searchQuery = '';
  int _currentPage = 1;
  int _searchPage = 1;
  bool _hasMoreCourses = true;
  bool _hasMoreSearchResults = true;

  // Getters
  List<Course> get courses => _courses;
  List<Course> get searchResults => _searchResults;
  bool get isLoading => _isLoading;
  bool get isSearching => _isSearching;
  String get error => _error;
  String get searchQuery => _searchQuery;
  bool get hasMoreCourses => _hasMoreCourses;
  bool get hasMoreSearchResults => _hasMoreSearchResults;

  // Load initial courses
  Future<void> loadCourses({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _courses.clear();
      _hasMoreCourses = true;
    }

    if (!_hasMoreCourses && !refresh) return;

    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final response = await ApiService.getCourses(
        page: _currentPage,
        pageSize: 20,
      );

      if (refresh) {
        _courses = response.courses;
      } else {
        _courses.addAll(response.courses);
      }

      _hasMoreCourses = response.hasNextPage;
      _currentPage++;
      _error = '';
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Search courses
  Future<void> searchCourses(String query, {bool refresh = false}) async {
    if (query.trim().isEmpty) {
      _searchResults.clear();
      _searchQuery = '';
      notifyListeners();
      return;
    }

    if (refresh) {
      _searchPage = 1;
      _searchResults.clear();
      _hasMoreSearchResults = true;
    }

    if (!_hasMoreSearchResults && !refresh) return;

    _isSearching = true;
    _error = '';
    _searchQuery = query;
    notifyListeners();

    try {
      final response = await ApiService.searchCourses(
        query: query,
        page: _searchPage,
        pageSize: 20,
      );

      if (refresh) {
        _searchResults = response.courses;
      } else {
        _searchResults.addAll(response.courses);
      }

      _hasMoreSearchResults = response.hasNextPage;
      _searchPage++;
      _error = '';
    } catch (e) {
      _error = e.toString();
    } finally {
      _isSearching = false;
      notifyListeners();
    }
  }

  // Load more courses (for pagination)
  Future<void> loadMoreCourses() async {
    if (!_isLoading && _hasMoreCourses) {
      await loadCourses();
    }
  }

  // Load more search results (for pagination)
  Future<void> loadMoreSearchResults() async {
    if (!_isSearching && _hasMoreSearchResults && _searchQuery.isNotEmpty) {
      await searchCourses(_searchQuery);
    }
  }

  // Clear search
  void clearSearch() {
    _searchResults.clear();
    _searchQuery = '';
    _searchPage = 1;
    _hasMoreSearchResults = true;
    notifyListeners();
  }

  // Clear error
  void clearError() {
    _error = '';
    notifyListeners();
  }
}
