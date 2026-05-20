import 'package:dio/dio.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/network/api_endpoints.dart';
import 'package:feedu/core/network/dio_client.dart';

extension GithubClient on DioClient {

  Future<void> validateGitHubRepo({
    required String repoUrl,
    required String personalAccessToken,
  }) async {
    try {
      final parsed = _parseGitHubUrl(repoUrl);
      if (parsed == null) {
        throw const FormatException('Invalid GitHub URL format');
      }

      final (owner, repoName) = parsed;

      final response = await dio.get(
        ApiEndpoints.githubRepo(owner, repoName),
        options: Options(
          headers: {
            'Authorization': 'Bearer $personalAccessToken',
            'Accept': 'application/vnd.github+json',
            'X-GitHub-Api-Version': '2022-11-28',
          },
        ),
      );
      print("GitHub Repo Validated: ${response.data['full_name']}");
    } catch (error) {
      print("GitHub Validation ERROR: $error");
      throw FailureExceptions.getException(error);
    }
  }

  (String, String)? _parseGitHubUrl(String url){
    try {
       final uri = Uri.parse(url.trim());
      if (!uri.host.contains('github.com')) return null;

      final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
      if (segments.length < 2) return null;

      final owner = segments[0];
      var repo = segments[1];
      if (repo.endsWith('.git')) {
        repo = repo.substring(0, repo.length - 4);
      }
      return (owner, repo);
    } catch (_) {
      return null;
    }
  }
}
