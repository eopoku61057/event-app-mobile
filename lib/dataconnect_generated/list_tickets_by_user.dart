part of 'default.dart';

class ListTicketsByUserVariablesBuilder {
  String purchaserId;

  final FirebaseDataConnect _dataConnect;
  ListTicketsByUserVariablesBuilder(this._dataConnect, {required  this.purchaserId,});
  Deserializer<ListTicketsByUserData> dataDeserializer = (dynamic json)  => ListTicketsByUserData.fromJson(jsonDecode(json));
  Serializer<ListTicketsByUserVariables> varsSerializer = (ListTicketsByUserVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ListTicketsByUserData, ListTicketsByUserVariables>> execute() {
    return ref().execute();
  }

  QueryRef<ListTicketsByUserData, ListTicketsByUserVariables> ref() {
    ListTicketsByUserVariables vars= ListTicketsByUserVariables(purchaserId: purchaserId,);
    return _dataConnect.query("ListTicketsByUser", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ListTicketsByUserTickets {
  final String id;
  final String? eventId;
  final String? purchaserId;
  final int quantity;
  final double totalPrice;
  final String? ticketCode;
  final Timestamp purchaseDate;
  final ListTicketsByUserTicketsEvent? event;
  ListTicketsByUserTickets.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  eventId = json['eventId'] == null ? null : nativeFromJson<String>(json['eventId']),
  purchaserId = json['purchaserId'] == null ? null : nativeFromJson<String>(json['purchaserId']),
  quantity = nativeFromJson<int>(json['quantity']),
  totalPrice = nativeFromJson<double>(json['totalPrice']),
  ticketCode = json['ticketCode'] == null ? null : nativeFromJson<String>(json['ticketCode']),
  purchaseDate = Timestamp.fromJson(json['purchaseDate']),
  event = json['event'] == null ? null : ListTicketsByUserTicketsEvent.fromJson(json['event']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListTicketsByUserTickets otherTyped = other as ListTicketsByUserTickets;
    return id == otherTyped.id && 
    eventId == otherTyped.eventId && 
    purchaserId == otherTyped.purchaserId && 
    quantity == otherTyped.quantity && 
    totalPrice == otherTyped.totalPrice && 
    ticketCode == otherTyped.ticketCode && 
    purchaseDate == otherTyped.purchaseDate && 
    event == otherTyped.event;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, eventId.hashCode, purchaserId.hashCode, quantity.hashCode, totalPrice.hashCode, ticketCode.hashCode, purchaseDate.hashCode, event.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    if (eventId != null) {
      json['eventId'] = nativeToJson<String?>(eventId);
    }
    if (purchaserId != null) {
      json['purchaserId'] = nativeToJson<String?>(purchaserId);
    }
    json['quantity'] = nativeToJson<int>(quantity);
    json['totalPrice'] = nativeToJson<double>(totalPrice);
    if (ticketCode != null) {
      json['ticketCode'] = nativeToJson<String?>(ticketCode);
    }
    json['purchaseDate'] = purchaseDate.toJson();
    if (event != null) {
      json['event'] = event!.toJson();
    }
    return json;
  }

  ListTicketsByUserTickets({
    required this.id,
    this.eventId,
    this.purchaserId,
    required this.quantity,
    required this.totalPrice,
    this.ticketCode,
    required this.purchaseDate,
    this.event,
  });
}

@immutable
class ListTicketsByUserTicketsEvent {
  final String id;
  final String title;
  final DateTime date;
  final String time;
  final String location;
  final String? imageUrl;
  ListTicketsByUserTicketsEvent.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  title = nativeFromJson<String>(json['title']),
  date = nativeFromJson<DateTime>(json['date']),
  time = nativeFromJson<String>(json['time']),
  location = nativeFromJson<String>(json['location']),
  imageUrl = json['imageUrl'] == null ? null : nativeFromJson<String>(json['imageUrl']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListTicketsByUserTicketsEvent otherTyped = other as ListTicketsByUserTicketsEvent;
    return id == otherTyped.id && 
    title == otherTyped.title && 
    date == otherTyped.date && 
    time == otherTyped.time && 
    location == otherTyped.location && 
    imageUrl == otherTyped.imageUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, title.hashCode, date.hashCode, time.hashCode, location.hashCode, imageUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['title'] = nativeToJson<String>(title);
    json['date'] = nativeToJson<DateTime>(date);
    json['time'] = nativeToJson<String>(time);
    json['location'] = nativeToJson<String>(location);
    if (imageUrl != null) {
      json['imageUrl'] = nativeToJson<String?>(imageUrl);
    }
    return json;
  }

  ListTicketsByUserTicketsEvent({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    required this.location,
    this.imageUrl,
  });
}

@immutable
class ListTicketsByUserData {
  final List<ListTicketsByUserTickets> tickets;
  ListTicketsByUserData.fromJson(dynamic json):
  
  tickets = (json['tickets'] as List<dynamic>)
        .map((e) => ListTicketsByUserTickets.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListTicketsByUserData otherTyped = other as ListTicketsByUserData;
    return tickets == otherTyped.tickets;
    
  }
  @override
  int get hashCode => tickets.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['tickets'] = tickets.map((e) => e.toJson()).toList();
    return json;
  }

  ListTicketsByUserData({
    required this.tickets,
  });
}

@immutable
class ListTicketsByUserVariables {
  final String purchaserId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ListTicketsByUserVariables.fromJson(Map<String, dynamic> json):
  
  purchaserId = nativeFromJson<String>(json['purchaserId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListTicketsByUserVariables otherTyped = other as ListTicketsByUserVariables;
    return purchaserId == otherTyped.purchaserId;
    
  }
  @override
  int get hashCode => purchaserId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['purchaserId'] = nativeToJson<String>(purchaserId);
    return json;
  }

  ListTicketsByUserVariables({
    required this.purchaserId,
  });
}

