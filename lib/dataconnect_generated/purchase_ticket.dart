part of 'default.dart';

class PurchaseTicketVariablesBuilder {
  String eventId;
  String purchaserId;
  int quantity;
  double totalPrice;
  String ticketCode;

  final FirebaseDataConnect _dataConnect;
  PurchaseTicketVariablesBuilder(this._dataConnect, {required  this.eventId,required  this.purchaserId,required  this.quantity,required  this.totalPrice,required  this.ticketCode,});
  Deserializer<PurchaseTicketData> dataDeserializer = (dynamic json)  => PurchaseTicketData.fromJson(jsonDecode(json));
  Serializer<PurchaseTicketVariables> varsSerializer = (PurchaseTicketVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<PurchaseTicketData, PurchaseTicketVariables>> execute() {
    return ref().execute();
  }

  MutationRef<PurchaseTicketData, PurchaseTicketVariables> ref() {
    PurchaseTicketVariables vars= PurchaseTicketVariables(eventId: eventId,purchaserId: purchaserId,quantity: quantity,totalPrice: totalPrice,ticketCode: ticketCode,);
    return _dataConnect.mutation("PurchaseTicket", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class PurchaseTicketTicketInsert {
  final String id;
  PurchaseTicketTicketInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final PurchaseTicketTicketInsert otherTyped = other as PurchaseTicketTicketInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  PurchaseTicketTicketInsert({
    required this.id,
  });
}

@immutable
class PurchaseTicketData {
  final PurchaseTicketTicketInsert ticket_insert;
  PurchaseTicketData.fromJson(dynamic json):
  
  ticket_insert = PurchaseTicketTicketInsert.fromJson(json['ticket_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final PurchaseTicketData otherTyped = other as PurchaseTicketData;
    return ticket_insert == otherTyped.ticket_insert;
    
  }
  @override
  int get hashCode => ticket_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['ticket_insert'] = ticket_insert.toJson();
    return json;
  }

  PurchaseTicketData({
    required this.ticket_insert,
  });
}

@immutable
class PurchaseTicketVariables {
  final String eventId;
  final String purchaserId;
  final int quantity;
  final double totalPrice;
  final String ticketCode;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  PurchaseTicketVariables.fromJson(Map<String, dynamic> json):
  
  eventId = nativeFromJson<String>(json['eventId']),
  purchaserId = nativeFromJson<String>(json['purchaserId']),
  quantity = nativeFromJson<int>(json['quantity']),
  totalPrice = nativeFromJson<double>(json['totalPrice']),
  ticketCode = nativeFromJson<String>(json['ticketCode']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final PurchaseTicketVariables otherTyped = other as PurchaseTicketVariables;
    return eventId == otherTyped.eventId && 
    purchaserId == otherTyped.purchaserId && 
    quantity == otherTyped.quantity && 
    totalPrice == otherTyped.totalPrice && 
    ticketCode == otherTyped.ticketCode;
    
  }
  @override
  int get hashCode => Object.hashAll([eventId.hashCode, purchaserId.hashCode, quantity.hashCode, totalPrice.hashCode, ticketCode.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['eventId'] = nativeToJson<String>(eventId);
    json['purchaserId'] = nativeToJson<String>(purchaserId);
    json['quantity'] = nativeToJson<int>(quantity);
    json['totalPrice'] = nativeToJson<double>(totalPrice);
    json['ticketCode'] = nativeToJson<String>(ticketCode);
    return json;
  }

  PurchaseTicketVariables({
    required this.eventId,
    required this.purchaserId,
    required this.quantity,
    required this.totalPrice,
    required this.ticketCode,
  });
}

