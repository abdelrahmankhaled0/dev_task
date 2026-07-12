import 'package:dev_task/core/services/remote/dio_helper.dart';
import 'package:dev_task/features/repositories/data/models/repo_model.dart';
import 'package:hive_flutter/adapters.dart';

class RepositoriesRepo {
  static Future<List<RepoModel>?> getRepos({required int page}) async {
    var box = Hive.box("repoBox");
    try {
      final res = await DioHelper.get(
        endPoint: "/users/square/repos",
        queryParameters: {"page": page, "per_page": 10},
        headers: {
          "Authorization": "Bearer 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",
        },
      );

      if (res.statusCode == 200) {
        final responseData = res.data as List;
        if (page == 1) {
          await box.put("cached_repos", responseData);
        } else {
          List<dynamic> cashedData = box.get("cached_repos", defaultValue: []);
          cashedData.addAll(responseData);
          await box.put("cached_repos", cashedData);
        }
        return responseData
            .map((json) => RepoModel.fromjson(json as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e) {
      if (box.containsKey("cached_repos")) {
        List<dynamic> cachedData = box.get('cached_repos');
        return cachedData
            .map((json) => RepoModel.fromjson(Map<String, dynamic>.from(json)))
            .toList();
      }
      rethrow;
    }
  }
}
