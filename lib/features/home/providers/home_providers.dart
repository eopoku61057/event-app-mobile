import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:afrocode_events/features/home/data/home_repository.dart';
import 'package:afrocode_events/dataconnect_generated/default.dart';

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepository();
});

final eventsProvider = FutureProvider<List<ListEventsEvents>>((ref) async {
  final repo = ref.watch(homeRepositoryProvider);
  return repo.getEvents();
});
