import 'dart:developer';
import 'package:seer_app/utils/api_constants/api_constants.dart';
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

  final Map<String, List<Function(dynamic)>> _pendingListeners = {};

  // Initialize socket connection
  Future<void> initSocket({String? baseUrl, Function? onConnect}) async {
    if (socket != null && socket!.connected) {
      log("Socket already connected");
      onConnect?.call();
      return;
    }

    final String url =
        baseUrl ?? ApiConstants.baseUrls.url.replaceAll('/api/v1/', '');
    final token = await UserPreferences().getAccessToken();
    log("Initializing Socket at: $url with token: $token");

    _socket = io.io(
      url,
      io.OptionBuilder()
          .setTransports(['websocket'])
          .setAuth({'token': token})
          .setQuery({if (token != null) 'token': token})
          .setExtraHeaders({
            if (token != null) 'Authorization': 'Bearer $token',
          })
          .enableAutoConnect()
          .build(),
    );

    // Register pending listeners
    _pendingListeners.forEach((event, handlers) {
      log("Registering pending listener for event: $event");
      for (var handler in handlers) {
        _socket!.on(event, handler);
      }
    });
    _pendingListeners.clear();

    _socket!.onConnect((_) {
      log("Socket Connected Successfully");
      onConnect?.call();
    });

    _socket!.onReconnect((_) {
      log("Socket Reconnected");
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
    if (_socket != null) {
      _socket!.on(event, handler);
    } else {
      log("Queueing listener for event: $event (Socket not initialized)");
      _pendingListeners.putIfAbsent(event, () => []).add(handler);
    }
  }

  // Generic event emitter
  void emit(String event, dynamic data) {
    _socket?.emit(event, data);
  }

  // Join feed (driver specific)
  void joinFeed() {
    if (_socket != null && _socket!.connected) {
      log('Joining Feed Room');
      _socket!.emit('join_feed');
    } else {
      log('Socket NOT connected, cannot join feed');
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
    log("Socket disposed000000");
    disconnect();
    _socket?.dispose();
    _socket = null;
  }
}
