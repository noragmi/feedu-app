import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:feedu/features/splash/domain/entities/splash_entity.dart';

part 'splash_model.freezed.dart';
part 'splash_model.g.dart';

@freezed
abstract class SplashModel with _$SplashModel {
  // We use a private constructor to allow us to define custom methods like toEntity()
  const SplashModel._();

  const factory SplashModel({required bool isLoggedIn, required String role}) =
      _SplashModel;

  // Factory for JSON serialization
  factory SplashModel.fromJson(Map<String, dynamic> json) =>
      _$SplashModelFromJson(json);

  // Mapping to the Domain Entity
  SplashEntity toEntity() => SplashEntity(isLoggedIn: isLoggedIn, role: role);
}
