# Architecture

The interface sends events to BLoCs, which call repositories, which talk to Firebase.
The basket is kept in memory with `provider`.

```
lib/
├── main.dart, app.dart     Startup and root widget
├── core/utils/             Date filtering and image picking
├── data/
│   ├── models/             Plain data classes
│   └── repositories/       Firebase access
├── logic/
│   ├── blocs/              Auth, store, product and action state
│   └── providers/          Basket state
└── presentation/
    ├── navigation/         Main and in-store navigation
    ├── screens/            Screens grouped by feature
    └── widgets/            Reusable components
```

## Firestore data

| Path | Content |
| --- | --- |
| `users/{userId}` | name, email, createdAt |
| `stores/{storeId}` | name, password, accessibility |
| `store_users/{id}` | storeId, userId, accessibility (0 to 3) |
| `stores/{storeId}/products/{productId}` | name, firstPrice, finalPrice, quantity, imageUrl, category |
| `stores/{storeId}/bills/{billId}` | storeId, userId, bill |
