import 'package:flutter/material.dart';
import 'package:tut/constants.dart';
import 'package:tut/models/status.dart';
import 'package:tut/widgets/add_status.dart';
import 'package:tut/widgets/status_view.dart';

class StatusScrollView extends StatelessWidget {
  const StatusScrollView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: demoUsers.length,
      itemBuilder: (_, index) {
        if (index == 0) {
          return AddStatusWidget();
        } else {
          final user = demoUsers[index - 1];
          final lastStatus = user.statuses.last;

          Widget displayItem = Image.network(
            lastStatus.status,
            fit: BoxFit.fill,
          );

          switch (lastStatus.type) {
            case StatusType.video:
              Text('');
              break;

            case StatusType.photo:
              displayItem = Image.network(lastStatus.status, fit: BoxFit.fill);
              break;

            case StatusType.text:
              displayItem = Center(
                child: Text(lastStatus.status, textAlign: TextAlign.center),
              );
              break;
          }

          return GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => StatusViewer(statuses: user.statuses),
                ),
              );
            },
            child: Stack(
              children: [
                Container(
                  height: 165,
                  width: 100,
                  margin: const EdgeInsets.only(right: 10),
                  decoration: lastStatus.type == StatusType.text
                      ? BoxDecoration(
                          color: Colors.teal,
                          borderRadius: BorderRadius.circular(10),
                        )
                      : null,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: displayItem,
                  ),
                ),
                Positioned(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircleAvatar(
                      backgroundImage: AssetImage(user.image),
                    ),
                  ),
                ),
              ],
            ),
          );
        }
      },
    );
  }
}
