import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

final staffListProvider = FutureProvider<List<StaffMember>>((ref) async {
  final res = await ref.read(staffServiceProvider).getAllStaff();
  return res.fold((f) => throw f, (list) => list);
});

final pendingStaffRequestsProvider =
    FutureProvider<List<StaffRequest>>((ref) async {
  final res = await ref.read(staffServiceProvider).getPendingRequests();
  return res.fold((f) => throw f, (list) => list);
});

