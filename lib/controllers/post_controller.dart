import '../data/services/post_service.dart';

class PostController {
  final PostService _service = PostService();

  Future createPost(String content) async {
    return await _service.createPost(content);
  }
}
