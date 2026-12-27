import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/firestore_parsers.dart';
import '../../domain/entities/watch_progress.dart';

part 'watch_progress_model.freezed.dart';
part 'watch_progress_model.g.dart';

@freezed
abstract class WatchProgressModel with _$WatchProgressModel {
  const WatchProgressModel._();

  const factory WatchProgressModel({
    required String lessonId,
    @Default(0) int lastPosition,
    @Default(0) int watchedSeconds,
    @Default(false) bool completed,
    @Default(0) int viewCount,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime updatedAt,
  }) = _WatchProgressModel;

  factory WatchProgressModel.fromJson(Map<String, dynamic> json) =>
      _$WatchProgressModelFromJson(json);

  WatchProgress toDomain() => WatchProgress(
        lessonId: lessonId,
        lastPosition: lastPosition,
        watchedSeconds: watchedSeconds,
        completed: completed,
        viewCount: viewCount,
        updatedAt: updatedAt,
      );
}

