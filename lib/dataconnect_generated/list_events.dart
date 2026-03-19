part of 'default.dart';

class ListEventsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListEventsVariablesBuilder(this._dataConnect, );
  Deserializer<ListEventsData> dataDeserializer = (dynamic json)  => ListEventsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListEventsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<ListEventsData, void> ref() {
    
    return _dataConnect.query("ListEvents", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListEventsEvents {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String time;
  final String location;
  final double ticketPrice;
  final int totalTickets;
  final String? imageUrl;
  final String? organizerId;
  final Timestamp createdAt;
  ListEventsEvents.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  title = nativeFromJson<String>(json['title']),
  description = nativeFromJson<String>(json['description']),
  date = nativeFromJson<DateTime>(json['date']),
  time = nativeFromJson<String>(json['time']),
  location = nativeFromJson<String>(json['location']),
  ticketPrice = nativeFromJson<double>(json['ticketPrice']),
  totalTickets = nativeFromJson<int>(json['totalTickets']),
  imageUrl = json['imageUrl'] == null ? null : nativeFromJson<String>(json['imageUrl']),
  organizerId = json['organizerId'] == null ? null : nativeFromJson<String>(json['organizerId']),
  createdAt = Timestamp.fromJson(json['createdAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListEventsEvents otherTyped = other as ListEventsEvents;
    return id == otherTyped.id && 
    title == otherTyped.title && 
    description == otherTyped.description && 
    date == otherTyped.date && 
    time == otherTyped.time && 
    location == otherTyped.location && 
    ticketPrice == otherTyped.ticketPrice && 
    totalTickets == otherTyped.totalTickets && 
    imageUrl == otherTyped.imageUrl && 
    organizerId == otherTyped.organizerId && 
    createdAt == otherTyped.createdAt;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, title.hashCode, description.hashCode, date.hashCode, time.hashCode, location.hashCode, ticketPrice.hashCode, totalTickets.hashCode, imageUrl.hashCode, organizerId.hashCode, createdAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['title'] = nativeToJson<String>(title);
    json['description'] = nativeToJson<String>(description);
    json['date'] = nativeToJson<DateTime>(date);
    json['time'] = nativeToJson<String>(time);
    json['location'] = nativeToJson<String>(location);
    json['ticketPrice'] = nativeToJson<double>(ticketPrice);
    json['totalTickets'] = nativeToJson<int>(totalTickets);
    if (imageUrl != null) {
      json['imageUrl'] = nativeToJson<String?>(imageUrl);
    }
    if (organizerId != null) {
      json['organizerId'] = nativeToJson<String?>(organizerId);
    }
    json['createdAt'] = createdAt.toJson();
    return json;
  }

  ListEventsEvents({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.location,
    required this.ticketPrice,
    required this.totalTickets,
    this.imageUrl,
    this.organizerId,
    required this.createdAt,
  });
}

@immutable
class ListEventsData {
  final List<ListEventsEvents> events;
  ListEventsData.fromJson(dynamic json):
  
  events = (json['events'] as List<dynamic>)
        .map((e) => ListEventsEvents.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListEventsData otherTyped = other as ListEventsData;
    return events == otherTyped.events;
    
  }
  @override
  int get hashCode => events.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['events'] = events.map((e) => e.toJson()).toList();
    return json;
  }

  ListEventsData({
    required this.events,
  });
}

