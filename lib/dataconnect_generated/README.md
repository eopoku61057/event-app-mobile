# afrocode_events SDK

## Installation
```sh
flutter pub get firebase_data_connect
flutterfire configure
```
For more information, see [Flutter for Firebase installation documentation](https://firebase.google.com/docs/data-connect/flutter-sdk#use-core).

## Data Connect instance
Each connector creates a static class, with an instance of the `DataConnect` class that can be used to connect to your Data Connect backend and call operations.

### Connecting to the emulator

```dart
String host = 'localhost'; // or your host name
int port = 9399; // or your port number
DefaultConnector.instance.dataConnect.useDataConnectEmulator(host, port);
```

You can also call queries and mutations by using the connector class.
## Queries

### ListEvents
#### Required Arguments
```dart
// No required arguments
DefaultConnector.instance.listEvents().execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListEventsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await DefaultConnector.instance.listEvents();
ListEventsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = DefaultConnector.instance.listEvents().ref();
ref.execute();

ref.subscribe(...);
```


### GetEvent
#### Required Arguments
```dart
String id = ...;
DefaultConnector.instance.getEvent(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetEventData, GetEventVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await DefaultConnector.instance.getEvent(
  id: id,
);
GetEventData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = DefaultConnector.instance.getEvent(
  id: id,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListUsers
#### Required Arguments
```dart
// No required arguments
DefaultConnector.instance.listUsers().execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListUsersData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await DefaultConnector.instance.listUsers();
ListUsersData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = DefaultConnector.instance.listUsers().ref();
ref.execute();

ref.subscribe(...);
```


### GetUser
#### Required Arguments
```dart
String id = ...;
DefaultConnector.instance.getUser(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetUserData, GetUserVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await DefaultConnector.instance.getUser(
  id: id,
);
GetUserData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = DefaultConnector.instance.getUser(
  id: id,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListTicketsByUser
#### Required Arguments
```dart
String purchaserId = ...;
DefaultConnector.instance.listTicketsByUser(
  purchaserId: purchaserId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListTicketsByUserData, ListTicketsByUserVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await DefaultConnector.instance.listTicketsByUser(
  purchaserId: purchaserId,
);
ListTicketsByUserData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String purchaserId = ...;

final ref = DefaultConnector.instance.listTicketsByUser(
  purchaserId: purchaserId,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListTicketsByEvent
#### Required Arguments
```dart
String eventId = ...;
DefaultConnector.instance.listTicketsByEvent(
  eventId: eventId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListTicketsByEventData, ListTicketsByEventVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await DefaultConnector.instance.listTicketsByEvent(
  eventId: eventId,
);
ListTicketsByEventData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String eventId = ...;

final ref = DefaultConnector.instance.listTicketsByEvent(
  eventId: eventId,
).ref();
ref.execute();

ref.subscribe(...);
```

## Mutations

### CreateUser
#### Required Arguments
```dart
String displayName = ...;
String email = ...;
DefaultConnector.instance.createUser(
  displayName: displayName,
  email: email,
).execute();
```

#### Optional Arguments
We return a builder for each query. For CreateUser, we created `CreateUserBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class CreateUserVariablesBuilder {
  ...
   CreateUserVariablesBuilder photoUrl(String? t) {
   _photoUrl.value = t;
   return this;
  }

  ...
}
DefaultConnector.instance.createUser(
  displayName: displayName,
  email: email,
)
.photoUrl(photoUrl)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<CreateUserData, CreateUserVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await DefaultConnector.instance.createUser(
  displayName: displayName,
  email: email,
);
CreateUserData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String displayName = ...;
String email = ...;

final ref = DefaultConnector.instance.createUser(
  displayName: displayName,
  email: email,
).ref();
ref.execute();
```


### CreateEvent
#### Required Arguments
```dart
String title = ...;
String description = ...;
DateTime date = ...;
String time = ...;
String location = ...;
double ticketPrice = ...;
int totalTickets = ...;
DefaultConnector.instance.createEvent(
  title: title,
  description: description,
  date: date,
  time: time,
  location: location,
  ticketPrice: ticketPrice,
  totalTickets: totalTickets,
).execute();
```

#### Optional Arguments
We return a builder for each query. For CreateEvent, we created `CreateEventBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class CreateEventVariablesBuilder {
  ...
   CreateEventVariablesBuilder imageUrl(String? t) {
   _imageUrl.value = t;
   return this;
  }
  CreateEventVariablesBuilder organizerId(String? t) {
   _organizerId.value = t;
   return this;
  }

  ...
}
DefaultConnector.instance.createEvent(
  title: title,
  description: description,
  date: date,
  time: time,
  location: location,
  ticketPrice: ticketPrice,
  totalTickets: totalTickets,
)
.imageUrl(imageUrl)
.organizerId(organizerId)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<CreateEventData, CreateEventVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await DefaultConnector.instance.createEvent(
  title: title,
  description: description,
  date: date,
  time: time,
  location: location,
  ticketPrice: ticketPrice,
  totalTickets: totalTickets,
);
CreateEventData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String title = ...;
String description = ...;
DateTime date = ...;
String time = ...;
String location = ...;
double ticketPrice = ...;
int totalTickets = ...;

final ref = DefaultConnector.instance.createEvent(
  title: title,
  description: description,
  date: date,
  time: time,
  location: location,
  ticketPrice: ticketPrice,
  totalTickets: totalTickets,
).ref();
ref.execute();
```


### PurchaseTicket
#### Required Arguments
```dart
String eventId = ...;
String purchaserId = ...;
int quantity = ...;
double totalPrice = ...;
String ticketCode = ...;
DefaultConnector.instance.purchaseTicket(
  eventId: eventId,
  purchaserId: purchaserId,
  quantity: quantity,
  totalPrice: totalPrice,
  ticketCode: ticketCode,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<PurchaseTicketData, PurchaseTicketVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await DefaultConnector.instance.purchaseTicket(
  eventId: eventId,
  purchaserId: purchaserId,
  quantity: quantity,
  totalPrice: totalPrice,
  ticketCode: ticketCode,
);
PurchaseTicketData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String eventId = ...;
String purchaserId = ...;
int quantity = ...;
double totalPrice = ...;
String ticketCode = ...;

final ref = DefaultConnector.instance.purchaseTicket(
  eventId: eventId,
  purchaserId: purchaserId,
  quantity: quantity,
  totalPrice: totalPrice,
  ticketCode: ticketCode,
).ref();
ref.execute();
```


### DeleteEvent
#### Required Arguments
```dart
String id = ...;
DefaultConnector.instance.deleteEvent(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<DeleteEventData, DeleteEventVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await DefaultConnector.instance.deleteEvent(
  id: id,
);
DeleteEventData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = DefaultConnector.instance.deleteEvent(
  id: id,
).ref();
ref.execute();
```

