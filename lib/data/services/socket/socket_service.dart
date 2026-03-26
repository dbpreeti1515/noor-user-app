import 'dart:developer';
import 'package:socket_io_client/socket_io_client.dart' as io;
import 'package:seer_app/data/datasources/local/user_preference.dart';

class SocketService {
  static final SocketService _instance = SocketService._internal();
  factory SocketService() => _instance;
  SocketService._internal();

  io.Socket? _socket;

  io.Socket? get socket => _socket;

  // Initialize socket connection
  Future<void> initSocket(String baseUrl, {Function? onConnect}) async {
    if (socket != null && socket!.connected) return;

    final token = await UserPreferences().getAccessToken();
    log("Initializing Socket at: $baseUrl with token: $token");

    _socket = io.io(
      baseUrl,
      io.OptionBuilder()
          .setTransports(['websocket']) // Required for better stability
          .setAuth({'token': token})
          .setQuery({'token': token})
          .setExtraHeaders({
            if (token != null) 'Authorization': 'Bearer $token',
          })
          .enableAutoConnect()
          .build(),
    );

    _socket!.onConnect((_) {
      log("Socket Connected Successfully");
      onConnect?.call();
    });

    _socket!.onDisconnect((_) {
      log("Socket Disconnected");
    });

    _socket!.onConnectError((data) {
      log("Socket Connect Error: $data");
    });

    _socket!.onError((data) {
      log('🔥 Socket Error: $data');
    });
  }

  // Join a specific room/trip
  void joinTrip(String tripId) {
    if (_socket != null && _socket!.connected) {
      log('Joining Trip Room: $tripId');
      _socket!.emit('join_trip', tripId);
    }
  }

  // Leave a trip room
  void leaveTrip(String tripId) {
    if (_socket != null && _socket!.connected) {
      log('Leaving Trip Room: $tripId');
      _socket!.emit('leave_trip', tripId);
    }
  }

  // Generic event listener
  void on(String event, Function(dynamic) handler) {
    _socket?.on(event, handler);
  }

  // Generic event emitter
  void emit(String event, dynamic data) {
    _socket?.emit(event, data);
  }

  // Close connection
  void dispose() {
    _socket?.disconnect();
    _socket?.dispose();
    _socket = null;
  }
}
