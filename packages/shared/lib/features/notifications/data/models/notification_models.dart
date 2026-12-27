import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/firestore_parsers.dart';
import '../../domain/entities/notification_entities.dart';

part 'notification_models.freezed.dart';
part 'notification_models.g.dart';

NotificationType _parseType(String raw) =>
    NotificationType.values.firstWhere(
      (t) => t.name == raw,
      orElse: () => NotificationType.system,
    );

@freezed
abstract class AppNotificationModel with _$AppNotificationModel {
  const AppNotificationModel._();

  const factory AppNotificationModel({
    required String id,
    required String title,
    required String body,
    required String type,
    String? refId,
    @Default(false) bool read,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime createdAt,
  }) = _AppNotificationModel;

  factory AppNotificationModel.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationModelFromJson(json);

  AppNotification toDomain() => AppNotification(
        id: id,
        title: title,
        body: body,
        type: _parseType(type),
        refId: refId,
        read: read,
        createdAt: createdAt,
      );
}

@freezed
abstract class AnnouncementModel with _$AnnouncementModel {
  const AnnouncementModel._();

  const factory AnnouncementModel({
    required String id,
    required String title,
    required String body,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime createdAt,
    @Default('') String createdBy,
  }) = _AnnouncementModel;

  factory AnnouncementModel.fromJson(Map<String, dynamic> json) =>
      _$AnnouncementModelFromJson(json);

  Announcement toDomain() => Announcement(
        id: id,
        title: title,
        body: body,
        createdAt: createdAt,
        createdBy: createdBy,
      );
}

