import 'package:freezed_annotation/freezed_annotation.dart';

part 'inquiriesmodel.freezed.dart';
part 'inquiriesmodel.g.dart';

@freezed
abstract class Inquiriesmodel with _$Inquiriesmodel{
  const factory Inquiriesmodel({
    required int id,
    required String property_id,
    required String consumer_id,
    String? message,
    required DateTime created_at  
  }) = _Inquiriesmodel;

  factory Inquiriesmodel.fromJson(Map<String,dynamic> json) => _$InquiriesmodelFromJson(json);
}