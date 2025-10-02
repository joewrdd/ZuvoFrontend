class PaymentRequest {
  final String avatarId;
  final String? returnUrl;

  PaymentRequest({
    required this.avatarId,
    this.returnUrl,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'avatar_id': avatarId,
    };
    
    if (returnUrl != null) {
      data['return_url'] = returnUrl;
    }
    
    return data;
  }
}

class PaymentResponse {
  final String transactionId;
  final String paymentLink;
  final double amount;
  final String currency;
  final String status;

  PaymentResponse({
    required this.transactionId,
    required this.paymentLink,
    required this.amount,
    required this.currency,
    required this.status,
  });

  factory PaymentResponse.fromJson(Map<String, dynamic> json) {
    return PaymentResponse(
      transactionId: json['transaction_id'] as String,
      paymentLink: json['payment_link'] as String,
      amount: double.parse(json['amount'].toString()), // Handle Decimal from backend
      currency: json['currency'] as String,
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'transaction_id': transactionId,
      'payment_link': paymentLink,
      'amount': amount,
      'currency': currency,
      'status': status,
    };
  }
}

class PaymentStatusResponse {
  final String transactionId;
  final String status;
  final double amount;
  final String currency;
  final String avatarId;
  final DateTime createdAt;
  final DateTime? completedAt;
  final String? failureReason;

  PaymentStatusResponse({
    required this.transactionId,
    required this.status,
    required this.amount,
    required this.currency,
    required this.avatarId,
    required this.createdAt,
    this.completedAt,
    this.failureReason,
  });

  factory PaymentStatusResponse.fromJson(Map<String, dynamic> json) {
    return PaymentStatusResponse(
      transactionId: json['transaction_id'] as String,
      status: json['status'] as String,
      amount: double.parse(json['amount'].toString()), // Handle Decimal from backend
      currency: json['currency'] as String,
      avatarId: json['avatar_id'] as String,
      createdAt: DateTime.parse(json['created_at'] as String).toUtc(),
      completedAt: json['completed_at'] != null
          ? DateTime.parse(json['completed_at'] as String).toUtc()
          : null,
      failureReason: json['failure_reason'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'transaction_id': transactionId,
      'status': status,
      'amount': amount,
      'currency': currency,
      'avatar_id': avatarId,
      'created_at': createdAt.toIso8601String(),
      'completed_at': completedAt?.toIso8601String(),
      'failure_reason': failureReason,
    };
  }

  bool get isSucceeded => status == 'succeeded';
  bool get isFailed => status == 'failed';
  bool get isPending => status == 'pending';
  bool get isProcessing => status == 'processing';
  bool get isCancelled => status == 'cancelled';
}

enum PaymentStatus {
  pending,
  processing,
  succeeded,
  failed,
  cancelled,
  refunded,
}

class AvatarOwnershipResponse {
  final bool ownsAvatar;
  final String avatarId;

  AvatarOwnershipResponse({
    required this.ownsAvatar,
    required this.avatarId,
  });

  factory AvatarOwnershipResponse.fromJson(Map<String, dynamic> json) {
    return AvatarOwnershipResponse(
      ownsAvatar: json['owns_avatar'] as bool,
      avatarId: json['avatar_id'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'owns_avatar': ownsAvatar,
      'avatar_id': avatarId,
    };
  }
}