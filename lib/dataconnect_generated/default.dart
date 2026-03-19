library afrocode_events;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'create_user.dart';

part 'create_event.dart';

part 'purchase_ticket.dart';

part 'delete_event.dart';

part 'list_events.dart';

part 'get_event.dart';

part 'list_users.dart';

part 'get_user.dart';

part 'list_tickets_by_user.dart';

part 'list_tickets_by_event.dart';







class DefaultConnector {
  
  
  CreateUserVariablesBuilder createUser ({required String displayName, required String email, }) {
    return CreateUserVariablesBuilder(dataConnect, displayName: displayName,email: email,);
  }
  
  
  CreateEventVariablesBuilder createEvent ({required String title, required String description, required DateTime date, required String time, required String location, required double ticketPrice, required int totalTickets, }) {
    return CreateEventVariablesBuilder(dataConnect, title: title,description: description,date: date,time: time,location: location,ticketPrice: ticketPrice,totalTickets: totalTickets,);
  }
  
  
  PurchaseTicketVariablesBuilder purchaseTicket ({required String eventId, required String purchaserId, required int quantity, required double totalPrice, required String ticketCode, }) {
    return PurchaseTicketVariablesBuilder(dataConnect, eventId: eventId,purchaserId: purchaserId,quantity: quantity,totalPrice: totalPrice,ticketCode: ticketCode,);
  }
  
  
  DeleteEventVariablesBuilder deleteEvent ({required String id, }) {
    return DeleteEventVariablesBuilder(dataConnect, id: id,);
  }
  
  
  ListEventsVariablesBuilder listEvents () {
    return ListEventsVariablesBuilder(dataConnect, );
  }
  
  
  GetEventVariablesBuilder getEvent ({required String id, }) {
    return GetEventVariablesBuilder(dataConnect, id: id,);
  }
  
  
  ListUsersVariablesBuilder listUsers () {
    return ListUsersVariablesBuilder(dataConnect, );
  }
  
  
  GetUserVariablesBuilder getUser ({required String id, }) {
    return GetUserVariablesBuilder(dataConnect, id: id,);
  }
  
  
  ListTicketsByUserVariablesBuilder listTicketsByUser ({required String purchaserId, }) {
    return ListTicketsByUserVariablesBuilder(dataConnect, purchaserId: purchaserId,);
  }
  
  
  ListTicketsByEventVariablesBuilder listTicketsByEvent ({required String eventId, }) {
    return ListTicketsByEventVariablesBuilder(dataConnect, eventId: eventId,);
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'us-central1',
    'default',
    'event-app-6d936-service',
  );

  DefaultConnector({required this.dataConnect});
  static DefaultConnector get instance {
    return DefaultConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}
