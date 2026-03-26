// SOP Reference: 03-state-management.md
//
// GetX controller for the Users feature.
// - Receives repository via constructor (DI)
// - Uses TheStates for API lifecycle tracking
// - Reactive variables with .obs

import 'package:get/get.dart';

import '../../../../core/enum/the_states.dart';
import '../../../../core/utils/dialog_helper.dart';
import '../../data/model/user_model.dart';
import '../../data/repository/user_repository.dart';

class UserController extends GetxController {
  final UserRepository _repository;

  UserController({required UserRepository repository})
      : _repository = repository;

  // --- Reactive State ---
  final userList = <UserModel>[].obs;
  final Rx<TheStates> userListState = TheStates.initial.obs;

  final Rxn<UserModel> selectedUser = Rxn<UserModel>();
  final Rx<TheStates> userDetailState = TheStates.initial.obs;

  // --- Lifecycle ---
  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  // --- Public Methods ---

  /// Fetch all users from the API
  Future<void> fetchUsers() async {
    userListState.value = TheStates.loading;

    final result = await _repository.getUsers();

    result.fold(
      (error) {
        userListState.value = TheStates.error;
        DialogHelper.showSnackBar(error.message, isError: true);
      },
      (users) {
        userList.value = users;
        userListState.value = TheStates.success;
      },
    );
  }

  /// Fetch a single user by ID
  Future<void> fetchUserById(int id) async {
    userDetailState.value = TheStates.loading;

    final result = await _repository.getUserById(id);

    result.fold(
      (error) {
        userDetailState.value = TheStates.error;
        DialogHelper.showSnackBar(error.message, isError: true);
      },
      (user) {
        selectedUser.value = user;
        userDetailState.value = TheStates.success;
      },
    );
  }

  /// Set selected user from list (avoid extra API call)
  void selectUser(UserModel user) {
    selectedUser.value = user;
    userDetailState.value = TheStates.success;
  }
}
