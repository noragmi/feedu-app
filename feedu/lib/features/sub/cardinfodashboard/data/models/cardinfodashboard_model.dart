import 'package:feedu/features/sub/cardinfodashboard/domain/entities/cardinfodashboard_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'cardinfodashboard_model.freezed.dart';
part 'cardinfodashboard_model.g.dart';

@freezed
abstract class CardinfodashboardModel with _$CardinfodashboardModel {
  const factory CardinfodashboardModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _CardinfodashboardModel;

  factory CardinfodashboardModel.fromJson(Map<String, Object?> json) => _$CardinfodashboardModelFromJson(json);
}



extension CardinfodashboardModelMapper on CardinfodashboardModel {
  CardinfodashboardEntity toEntity() {
    return CardinfodashboardEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
