import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl, ParseErrorLogger? errorLogger}) = _ApiService;

  @GET('/posts')
  Future<List<Map<String, dynamic>>> getPosts();

  @GET('/posts/{id}')
  Future<Map<String, dynamic>> getPost(@Path('id') int id);
}
