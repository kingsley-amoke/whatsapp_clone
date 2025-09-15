enum StatusType { photo, video, text }

class Status {
  final String status;
  final StatusType type;

  Status({required this.status, required this.type});
}
