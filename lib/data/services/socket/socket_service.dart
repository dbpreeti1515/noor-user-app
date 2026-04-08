import 'dart:developer';
import 'package:socket_io_client/socket_io_client.dart' as io;
import 'package:seer_app/data/datasources/local/user_preference.dart';

class SocketService {
  Function(dynamic)? onChatMessageReceived;
  static final SocketService _instance = SocketService._internal();
  factory SocketService() => _instance;
  SocketService._internal();

  io.Socket? _socket;

  io.Socket? get socket => _socket;

  bool get isConnected => _socket?.connected ?? false;

  // Initialize socket connection
  Future<void> initSocket({
    dynamic userId,
    String? baseUrl,
    Function? onConnect,
  }) async {
    if (socket != null && socket!.connected) return;

    final String url =
        baseUrl ??
        "https://seerbackend-syub5.ondigitalocean.app/"; // Default URL

    final token = await UserPreferences().getAccessToken();
    log("Initializing Socket at: $url with token: $token");

    _socket = io.io(
      url,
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
      log('Ã°Å¸â€Â¥ Socket Error: $data');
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

  // Join a chat room
  void joinChatRoom(String roomId) {
    if (_socket != null && _socket!.connected) {
      log('Joining Chat Room: $roomId');
      _socket!.emit('join_room', roomId);
    }
  }

  // Join feed (driver specific)
  void joinFeed(String userId) {
    if (_socket != null && _socket!.connected) {
      log('Joining Feed for User: $userId');
      _socket!.emit('join_feed', userId);
    }
  }

  // Generic event listener remover
  void off(String event) {
    _socket?.off(event);
  }

  void disconnect() {
    _socket?.disconnect();
  }

  // Close connection
  void dispose() {
    disconnect();
    _socket?.dispose();
    _socket = null;
  }
}
