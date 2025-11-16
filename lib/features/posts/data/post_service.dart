import 'package:dio/dio.dart';
import '../../../core/dio_client.dart';
import 'post_model.dart';

class PostService {
  final DioClient dioClient;

  PostService(this.dioClient);

  Future<List<PostModel>> getPosts() async {
    final response = await dioClient.dio.get("/posts");

    return (response.data as List)
        .map((json) => PostModel.fromJson(json))
        .toList();
  }
}
