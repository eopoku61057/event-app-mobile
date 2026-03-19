part of 'default.dart';

class GetEventVariablesBuilder {
  String id;

  final FirebaseDataConnect _dataConnect;
  GetEventVariablesBuilder(this._dataConnect, {required  this.id,});
  Deserializer<GetEventData> dataDeserializer = (dynamic json)  => GetEventData.fromJson(jsonDecode(json));
  Serializer<GetEventVariables> varsSerializer = (GetEventVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetEventData, GetEventVariables>> execute() {
    return ref().execute();
  }

  QueryRef<GetEventData, GetEventVariables> ref() {
    GetEventVariables vars= GetEventVariables(id: id,);
    return _dataConnect.query("GetEvent", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetEventEvent {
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
  GetEventEvent.fromJson(dynamic json):
  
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

    final GetEventEvent otherTyped = other as GetEventEvent;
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

  GetEventEvent({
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
class GetEventData {
  final GetEventEvent? event;
  GetEventData.fromJson(dynamic json):
  
  event = json['event'] == null ? null : GetEventEvent.fromJson(json['event']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetEventData otherTyped = other as GetEventData;
    return event == otherTyped.event;
    
  }
  @override
  int get hashCode => event.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (event != null) {
      json['event'] = event!.toJson();
    }
    return json;
  }

  GetEventData({
    this.event,
  });
}

@immutable
class GetEventVariables {
  final String id;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetEventVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetEventVariables otherTyped = other as GetEventVariables;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  GetEventVariables({
    required this.id,
  });
}

