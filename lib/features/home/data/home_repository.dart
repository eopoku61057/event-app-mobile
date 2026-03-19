import 'package:afrocode_events/dataconnect_generated/default.dart';

class HomeRepository {
  final DefaultConnector _connector;

  HomeRepository({DefaultConnector? connector})
      : _connector = connector ?? DefaultConnector.instance;

  Future<List<ListEventsEvents>> getEvents() async {
    final result = await _connector.listEvents().execute();
    return result.data.events;
  }

  Future<GetEventData?> getEvent(String id) async {
    final result = await _connector.getEvent(id: id).execute();
    return result.data;
  }
}
