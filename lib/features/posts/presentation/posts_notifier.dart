import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/post_service.dart';
import '../data/post_model.dart';
import '../../../core/dio_client.dart';

final dioProvider = Provider((ref) => DioClient());
final postServiceProvider = Provider((ref) => PostService(ref.read(dioProvider)));

final postsNotifierProvider =
StateNotifierProvider<PostsNotifier, AsyncValue<List<PostModel>>>(
        (ref) => PostsNotifier(ref.read(postServiceProvider)));

class PostsNotifier extends StateNotifier<AsyncValue<List<PostModel>>> {
  final PostService service;

  PostsNotifier(this.service) : super(const AsyncLoading()) {
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    try {
      final data = await service.getPosts();
      state = AsyncData(data);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}
