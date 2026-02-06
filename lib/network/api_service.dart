import 'package:dio/dio.dart';
import 'dio_config.dart';
import 'api_constants.dart';
import '../models/category_model.dart';

class ApiService {
  late final Dio _dioClient;

  ApiService() {
    _dioClient = DioConfig.createDioInstance();
  }

  Future<List<CategoryModel>>  getCategories() async {
    try {
      print('Fetching categories from: ${ApiConstants.apiBaseUrl}${ApiConstants.categoriesEndpoint}');
      
      final apiResponse = await _dioClient.get(
        ApiConstants.categoriesEndpoint,
      );

      print(' Response status: ${apiResponse.statusCode}');
      print('Response data type: ${apiResponse.data.runtimeType}');
      print('Response data: ${apiResponse.data}');

      if (apiResponse.data is List) {
        final List<dynamic> categoriesData = apiResponse.data;
        print('Categories count: ${categoriesData.length}');
        
        final categories = categoriesData
            .map((categoryJson) {
              print('Parsing category: $categoryJson');
              return CategoryModel.fromJson(categoryJson as Map<String, dynamic>);
            })
            .toList();
        
        print('Successfully loaded ${categories.length} categories');
        return categories;
      } else {
        print(' Error: Response is not a List');
        throw Exception('Invalid response format: expected List but got ${apiResponse.data.runtimeType}');
      }
    } catch (error, stackTrace) {
      print('Error fetching categories: $error');
      print('Stack trace: $stackTrace');
      rethrow;
    }
  }

}
