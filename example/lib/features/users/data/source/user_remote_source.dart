// SOP Reference: 02-architecture.md, 05-networking.md
//
// Remote source makes raw API calls and returns parsed models.
// It does NOT return Either - that's the repository's job.
// It throws on failure - the repository catches.

import '../../../../core/network/api_client.dart';
import '../../../../core/network/endpoints.dart';
import '../model/user_model.dart';

class UserRemoteSource {
  final DioApiClient _client;

  const UserRemoteSource(this._client);

  /// Fetches all users from the API
  Future<List<UserModel>> getUsers() async {
    final response = await _client.get(Endpoints.users);
    final List<dynamic> data = response as List<dynamic>;
    return data
        .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Fetches a single user by ID
  Future<UserModel> getUserById(int id) async {
    final response = await _client.get('${Endpoints.userById}/$id');
    return UserModel.fromJson(response as Map<String, dynamic>);
  }
}
