enum HttpMethod { get, post, put, delete, patch }

enum SnackbarType { success, error, warning, info }

enum UserType { customer, driver, company }

enum DeliveryStopType { pickup, drop1, drop2 }

enum OrderStatus {
  active,
  pending,
  accepted,
  inDelivery,
  completed,
  cancelled,
  expired,
}

enum OrderLocationStatus {
  pending,
  arrived,
  loading,
  pickup,
  delivered,
  completed,
}
