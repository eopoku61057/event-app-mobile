part of 'default.dart';

class CreateEventVariablesBuilder {
  String title;
  String description;
  DateTime date;
  String time;
  String location;
  double ticketPrice;
  int totalTickets;
  Optional<String> _imageUrl = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _organizerId = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  CreateEventVariablesBuilder imageUrl(String? t) {
   _imageUrl.value = t;
   return this;
  }
  CreateEventVariablesBuilder organizerId(String? t) {
   _organizerId.value = t;
   return this;
  }

  CreateEventVariablesBuilder(this._dataConnect, {required  this.title,required  this.description,required  this.date,required  this.time,required  this.location,required  this.ticketPrice,required  this.totalTickets,});
  Deserializer<CreateEventData> dataDeserializer = (dynamic json)  => CreateEventData.fromJson(jsonDecode(json));
  Serializer<CreateEventVariables> varsSerializer = (CreateEventVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CreateEventData, CreateEventVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CreateEventData, CreateEventVariables> ref() {
    CreateEventVariables vars= CreateEventVariables(title: title,description: description,date: date,time: time,location: location,ticketPrice: ticketPrice,totalTickets: totalTickets,imageUrl: _imageUrl,organizerId: _organizerId,);
    return _dataConnect.mutation("CreateEvent", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CreateEventEventInsert {
  final String id;
  CreateEventEventInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateEventEventInsert otherTyped = other as CreateEventEventInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CreateEventEventInsert({
    required this.id,
  });
}

@immutable
class CreateEventData {
  final CreateEventEventInsert event_insert;
  CreateEventData.fromJson(dynamic json):
  
  event_insert = CreateEventEventInsert.fromJson(json['event_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateEventData otherTyped = other as CreateEventData;
    return event_insert == otherTyped.event_insert;
    
  }
  @override
  int get hashCode => event_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['event_insert'] = event_insert.toJson();
    return json;
  }

  CreateEventData({
    required this.event_insert,
  });
}

@immutable
class CreateEventVariables {
  final String title;
  final String description;
  final DateTime date;
  final String time;
  final String location;
  final double ticketPrice;
  final int totalTickets;
  late final Optional<String>imageUrl;
  late final Optional<String>organizerId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CreateEventVariables.fromJson(Map<String, dynamic> json):
  
  title = nativeFromJson<String>(json['title']),
  description = nativeFromJson<String>(json['description']),
  date = nativeFromJson<DateTime>(json['date']),
  time = nativeFromJson<String>(json['time']),
  location = nativeFromJson<String>(json['location']),
  ticketPrice = nativeFromJson<double>(json['ticketPrice']),
  totalTickets = nativeFromJson<int>(json['totalTickets']) {
  
  
  
  
  
  
  
  
  
    imageUrl = Optional.optional(nativeFromJson, nativeToJson);
    imageUrl.value = json['imageUrl'] == null ? null : nativeFromJson<String>(json['imageUrl']);
  
  
    organizerId = Optional.optional(nativeFromJson, nativeToJson);
    organizerId.value = json['organizerId'] == null ? null : nativeFromJson<String>(json['organizerId']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreateEventVariables otherTyped = other as CreateEventVariables;
    return title == otherTyped.title && 
    description == otherTyped.description && 
    date == otherTyped.date && 
    time == otherTyped.time && 
    location == otherTyped.location && 
    ticketPrice == otherTyped.ticketPrice && 
    totalTickets == otherTyped.totalTickets && 
    imageUrl == otherTyped.imageUrl && 
    organizerId == otherTyped.organizerId;
    
  }
  @override
  int get hashCode => Object.hashAll([title.hashCode, description.hashCode, date.hashCode, time.hashCode, location.hashCode, ticketPrice.hashCode, totalTickets.hashCode, imageUrl.hashCode, organizerId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['title'] = nativeToJson<String>(title);
    json['description'] = nativeToJson<String>(description);
    json['date'] = nativeToJson<DateTime>(date);
    json['time'] = nativeToJson<String>(time);
    json['location'] = nativeToJson<String>(location);
    json['ticketPrice'] = nativeToJson<double>(ticketPrice);
    json['totalTickets'] = nativeToJson<int>(totalTickets);
    if(imageUrl.state == OptionalState.set) {
      json['imageUrl'] = imageUrl.toJson();
    }
    if(organizerId.state == OptionalState.set) {
      json['organizerId'] = organizerId.toJson();
    }
    return json;
  }

  CreateEventVariables({
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.location,
    required this.ticketPrice,
    required this.totalTickets,
    required this.imageUrl,
    required this.organizerId,
  });
}

