// SOP Reference: 06-models-and-data.md
//
// Freezed model for JSONPlaceholder /users API.
// Run `dart run build_runner build` to generate .freezed.dart and .g.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    int? id,
    String? name,
    String? username,
    String? email,
    String? phone,
    String? website,
    AddressModel? address,
    CompanyModel? company,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

@freezed
abstract class AddressModel with _$AddressModel {
  const factory AddressModel({
    String? street,
    String? suite,
    String? city,
    String? zipcode,
  }) = _AddressModel;

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);
}

@freezed
abstract class CompanyModel with _$CompanyModel {
  const factory CompanyModel({
    String? name,
    String? catchPhrase,
    String? bs,
  }) = _CompanyModel;

  factory CompanyModel.fromJson(Map<String, dynamic> json) =>
      _$CompanyModelFromJson(json);
}
