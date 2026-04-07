import 'dart:developer';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/common/common_models/common_chat_model.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_chatting_section/models/get_all_messages.dart';
import 'package:seer_app/utils/api_constants/api_constants.dart';

import 'package:socket_io_client/socket_io_client.dart' as io;

class ChatService {
  static final ChatService _instance = ChatService._internal();
  factory ChatService() => _instance;
  ChatService._internal();

  io.Socket? _socket;
  bool _isConnected = false;

  bool get isConnected => _isConnected;

  // Callback for new messages
  Function(CommonChatModel)? onChatMessageReceived;
  Function(GetAllMessages)? onMarketplaceMessageReceived;

  Future<void> initSocket() async {
    final token = await UserPreferences().getAccessToken();
    if (token == null) {
      log(":no_entry_sign: Socket connection failed: Access token is null");
      return;
    }

    if (_socket != null && _socket!.connected) {
      log("ðŸ”Œ Socket already connected, ensuring listeners are active");
      _setupListeners();
      return;
    }

    log(":electric_plug: Initializing socket connection...");

    _socket = io.io(
      ApiConstants.baseUrls.url.replaceAll('/api/v1/', ''),
      io.OptionBuilder()
          .setTransports(['websocket'])
          .setQuery({'token': token})
          .enableAutoConnect()
          .enableReconnection()
          .setReconnectionDelay(2000)
          .build(),
    );

    _setupListeners();
  }

  void _setupListeners() {
    _socket?.off('connect');
    _socket?.onConnect((_) {
      _isConnected = true;
      log(":white_check_mark: Socket connected");
    });

    _socket?.off('disconnect');
    _socket?.onDisconnect((_) {
      _isConnected = false;
      log(":x: Socket disconnected");
    });

    _socket?.off('connect_error');
    _socket?.onConnectError((err) {
      log(":no_entry_sign: Socket connection error: $err");
    });

    _socket?.off('chat:message');
    _socket?.on('chat:message', (data) {
      log(":envelope_with_arrow: New message received: $data");
      if (onChatMessageReceived != null && data != null) {
        try {
          Map<String, dynamic>? messageData;

          if (data is Map) {
            messageData = Map<String, dynamic>.from(data);
          } else if (data is List && data.isNotEmpty && data[0] is Map) {
            messageData = Map<String, dynamic>.from(data[0]);
          }

          if (messageData != null) {
            final message = CommonChatModel.fromJson(messageData);
            onChatMessageReceived!(message);
          } else {
            log(":warning: Unexpected socket data format: ${data.runtimeType}");
          }
        } catch (e, stack) {
          log(":x: Error parsing chat message: $e");
          log(stack.toString());
        }
      }
    });

    _socket?.off('marketplace_chat:message');
    _socket?.on('marketplace_chat:message', (data) {
      log(":envelope_with_arrow: New marketplace message received: $data");
      if (onMarketplaceMessageReceived != null && data != null) {
        try {
          Map<String, dynamic>? socketData;
          if (data is Map) {
            socketData = Map<String, dynamic>.from(data);
          }
          if (socketData != null && socketData.containsKey('message')) {
            final message = GetAllMessages.fromJson(
              Map<String, dynamic>.from(socketData['message']),
            );
            log("ðŸ“ˆ Received marketplace message: ${message.sId}");
            onMarketplaceMessageReceived!(message);
          }
        } catch (e, stack) {
          log(":x: Error parsing marketplace chat message: $e");
          log(stack.toString());
        }
      }
    });

    // Handle generic events if needed
    _socket?.offAny();
    _socket?.onAny((event, data) {
      log(":satellite_antenna: Socket Event: $event -> $data");
    });
  }

  void joinChatRoom(String tripId) {
    log(":house: Joining chat room for trip: $tripId");
    if (_socket != null && _isConnected) {
      log(":house: Joining chat room for trip: $tripId");
      _socket?.emit('join_chat', tripId);
    } else {
      log(":warning: Cannot join chat room: Socket not connected");
    }
  }

  void leaveChatRoom(String tripId) {
    if (_socket != null && _isConnected) {
      log(":door: Leaving chat room for trip: $tripId");
      _socket?.emit('leave_chat', "join_chat");
    }
  }

  void joinMarketplaceChat(String conversationId) {
    log(":house: Joining marketplace chat room: $conversationId");
    if (_socket != null && _isConnected) {
      log("ðŸ“¡ Emitting join_marketplace_chat for $conversationId");
      _socket?.emit('join_marketplace_chat', conversationId);
    } else {
      log(
        ":warning: Cannot join marketplace chat: Socket not connected. Retrying on connect.",
      );
      _socket?.once('connect', (_) {
        log(
          "ðŸ”„ Socket connected! Retrying marketplace join for $conversationId",
        );
        _socket?.emit('join_marketplace_chat', conversationId);
      });
    }
  }

  void leaveMarketplaceChat(String conversationId) {
    log(":door: Leaving marketplace chat room: $conversationId");
    if (_socket != null && _isConnected) {
      _socket?.emit('leave_marketplace_chat', conversationId);
    }
  }

  void disconnect() {
    _socket?.disconnect();
    _socket = null;
    _isConnected = false;
  }

  void dispose() {
    disconnect();
  }
}




