import 'package:tut/models/status.dart';

class User {
  final String image;
  List<Status> statuses;

  User({required this.image, this.statuses = const []});
}
