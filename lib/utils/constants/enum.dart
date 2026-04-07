enum HttpMethod { get, post, put, delete, patch }

enum SnackbarType { success, error, warning, info }

enum UserType { customer, driver, company, singleDriver }

enum DeliveryStopType { pickup, drop1, drop2 }

enum AppLanguage { en, ar, ur }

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

// Driver Specific
enum BookingTripsStatus { completed, cancel, cancelled, scheduled, pending, arrived }

enum TripEnums { pending, arrived, completed, cancel, cancelled }

enum BookingStage {
  arrivedAtPickup,
  pickupDocsAttached,
  verifyPickUpOtp,
  selectDropDetail,
  arrivedAtDrop,
  dropDocsAttached,
  verifyDropOtp,
  tripCompleted,
}

// enum UserRole { customer, driver, singleDriver }

