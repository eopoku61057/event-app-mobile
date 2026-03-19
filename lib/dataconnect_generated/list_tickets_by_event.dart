part of 'default.dart';

class ListTicketsByEventVariablesBuilder {
  String eventId;

  final FirebaseDataConnect _dataConnect;
  ListTicketsByEventVariablesBuilder(this._dataConnect, {required  this.eventId,});
  Deserializer<ListTicketsByEventData> dataDeserializer = (dynamic json)  => ListTicketsByEventData.fromJson(jsonDecode(json));
  Serializer<ListTicketsByEventVariables> varsSerializer = (ListTicketsByEventVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ListTicketsByEventData, ListTicketsByEventVariables>> execute() {
    return ref().execute();
  }

  QueryRef<ListTicketsByEventData, ListTicketsByEventVariables> ref() {
    ListTicketsByEventVariables vars= ListTicketsByEventVariables(eventId: eventId,);
    return _dataConnect.query("ListTicketsByEvent", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ListTicketsByEventTickets {
  final String id;
  final String? purchaserId;
  final int quantity;
  final double totalPrice;
  final String? ticketCode;
  final Timestamp purchaseDate;
  final ListTicketsByEventTicketsPurchaser? purchaser;
  ListTicketsByEventTickets.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  purchaserId = json['purchaserId'] == null ? null : nativeFromJson<String>(json['purchaserId']),
  quantity = nativeFromJson<int>(json['quantity']),
  totalPrice = nativeFromJson<double>(json['totalPrice']),
  ticketCode = json['ticketCode'] == null ? null : nativeFromJson<String>(json['ticketCode']),
  purchaseDate = Timestamp.fromJson(json['purchaseDate']),
  purchaser = json['purchaser'] == null ? null : ListTicketsByEventTicketsPurchaser.fromJson(json['purchaser']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListTicketsByEventTickets otherTyped = other as ListTicketsByEventTickets;
    return id == otherTyped.id && 
    purchaserId == otherTyped.purchaserId && 
    quantity == otherTyped.quantity && 
    totalPrice == otherTyped.totalPrice && 
    ticketCode == otherTyped.ticketCode && 
    purchaseDate == otherTyped.purchaseDate && 
    purchaser == otherTyped.purchaser;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, purchaserId.hashCode, quantity.hashCode, totalPrice.hashCode, ticketCode.hashCode, purchaseDate.hashCode, purchaser.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    if (purchaserId != null) {
      json['purchaserId'] = nativeToJson<String?>(purchaserId);
    }
    json['quantity'] = nativeToJson<int>(quantity);
    json['totalPrice'] = nativeToJson<double>(totalPrice);
    if (ticketCode != null) {
      json['ticketCode'] = nativeToJson<String?>(ticketCode);
    }
    json['purchaseDate'] = purchaseDate.toJson();
    if (purchaser != null) {
      json['purchaser'] = purchaser!.toJson();
    }
    return json;
  }

  ListTicketsByEventTickets({
    required this.id,
    this.purchaserId,
    required this.quantity,
    required this.totalPrice,
    this.ticketCode,
    required this.purchaseDate,
    this.purchaser,
  });
}

@immutable
class ListTicketsByEventTicketsPurchaser {
  final String id;
  final String displayName;
  final String email;
  ListTicketsByEventTicketsPurchaser.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  displayName = nativeFromJson<String>(json['displayName']),
  email = nativeFromJson<String>(json['email']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListTicketsByEventTicketsPurchaser otherTyped = other as ListTicketsByEventTicketsPurchaser;
    return id == otherTyped.id && 
    displayName == otherTyped.displayName && 
    email == otherTyped.email;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, displayName.hashCode, email.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['displayName'] = nativeToJson<String>(displayName);
    json['email'] = nativeToJson<String>(email);
    return json;
  }

  ListTicketsByEventTicketsPurchaser({
    required this.id,
    required this.displayName,
    required this.email,
  });
}

@immutable
class ListTicketsByEventData {
  final List<ListTicketsByEventTickets> tickets;
  ListTicketsByEventData.fromJson(dynamic json):
  
  tickets = (json['tickets'] as List<dynamic>)
        .map((e) => ListTicketsByEventTickets.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListTicketsByEventData otherTyped = other as ListTicketsByEventData;
    return tickets == otherTyped.tickets;
    
  }
  @override
  int get hashCode => tickets.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['tickets'] = tickets.map((e) => e.toJson()).toList();
    return json;
  }

  ListTicketsByEventData({
    required this.tickets,
  });
}

@immutable
class ListTicketsByEventVariables {
  final String eventId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ListTicketsByEventVariables.fromJson(Map<String, dynamic> json):
  
  eventId = nativeFromJson<String>(json['eventId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListTicketsByEventVariables otherTyped = other as ListTicketsByEventVariables;
    return eventId == otherTyped.eventId;
    
  }
  @override
  int get hashCode => eventId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['eventId'] = nativeToJson<String>(eventId);
    return json;
  }

  ListTicketsByEventVariables({
    required this.eventId,
  });
}

