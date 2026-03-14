import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum NotificationType {
  newBooking('new_booking'),
  confirmation('confirmation'),
  refusal('refusal'),
  reminder('reminder'),
  cancellation('cancellation'),
  modification('modification'),
  reviewInvitation('review_invitation'),
  payoutStatus('payout_status');

  const NotificationType(this.value);
  final String value;
}
