class ApiResponse<T> {
  final Status status;
  final String message;
  final TokenModel? token;
  final T? data;
  final dynamic pagination;

  ApiResponse({
    required this.status,
    required this.message,
    this.token,
    this.data,
    this.pagination,
  });

  static Status _parseStatus(dynamic status) {
    if (status is bool) {
      return status ? Status.success : Status.failure;
    }
    if (status is String) {
      switch (status.toLowerCase()) {
        case 'success':
        case 'true':
          return Status.success;
        case 'failure':
        case 'false':
          return Status.failure;
        case 'error':
          return Status.error;
      }
    }
    return Status.failure;
  }

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic dataJson)? fromJsonT,
  ) {
    TokenModel? parsedToken;
    if (json['token'] != null) {
      parsedToken = TokenModel.fromJson(json['token']);
    }

    T? parsedData;
    if (json['data'] != null && fromJsonT != null) {
      parsedData = fromJsonT(json['data']);
    }

    return ApiResponse<T>(
      status: _parseStatus(json['status']),
      message: json['message'] ?? '',
      token: parsedToken,
      data: parsedData,
      pagination: json['pagination'],
    );
  }

  factory ApiResponse.fromVoidJson(Map<String, dynamic> json) {
    return ApiResponse<T>(
      status: _parseStatus(json['status']),
      message: json['message'] ?? "",
      token: json['token'] != null ? TokenModel.fromJson(json['token']) : null,
      data: null,
    );
  }

  Map<String, dynamic> toJson({
    Map<String, dynamic>? Function(T data)? toJsonT,
  }) {
    final Map<String, dynamic> map = {
      "status": status.name,
      "message": message,
    };

    if (token != null) {
      map["token"] = token!.toJson();
    }

    if (data != null) {
      if (toJsonT != null) {
        map["data"] = toJsonT(data as T);
      } else {
        map["data"] = data;
      }
    }

    return map;
  }

  @override
  String toString() {
    return "ApiResponse(status: $status, message: $message, token: $token, data: $data)";
  }
}

enum Status { success, failure, error }

extension StatusExtension on Status {
  String get name {
    switch (this) {
      case Status.success:
        return "success";
      case Status.failure:
        return "failure";
      case Status.error:
        return "error";
    }
  }
}

class TokenModel {
  final String accessToken;
  //final String refreshToken;

  TokenModel({required this.accessToken /*required this.refreshToken*/});

  factory TokenModel.fromJson(String? json) {
    return TokenModel(
      accessToken: json ?? "",
      // refreshToken: json['refreshToken'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {"accessToken": accessToken /*"refreshToken": refreshToken*/};
  }

  ///refreshToken: $refreshToken
  @override
  String toString() => "TokenModel(accessToken: $accessToken)";
}


