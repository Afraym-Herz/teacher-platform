import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

class VideoUploadNotifier extends AsyncNotifier<LessonVideo?> {
  @override
  Future<LessonVideo?> build() async => null;

  Future<Result<LessonVideo?>> refreshStatus(String lessonId) async {
    state = const AsyncLoading();
    final res = await ref.read(videoServiceProvider).refreshVideoStatus(lessonId);
    state = res.fold(
      (f) => AsyncError(f, StackTrace.current),
      (v) => AsyncData(v),
    );
    return res;
  }
}

final videoUploadProvider =
    AsyncNotifierProvider<VideoUploadNotifier, LessonVideo?>(
  VideoUploadNotifier.new,
);

