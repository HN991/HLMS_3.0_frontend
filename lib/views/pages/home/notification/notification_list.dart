import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show NotificationProvider;

class NotificationList extends StatelessWidget {
  const NotificationList({super.key});

  @override
  Widget build(BuildContext context) {
    var notificationProvider = Provider.of<NotificationProvider>(context);

    return ListView.builder(
      itemCount: notificationProvider.notificationList.length,
      itemBuilder: (context, index) {
        var notification = notificationProvider.notificationList[index];

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  width: 1, color: const Color.fromRGBO(223, 226, 236, 1)),
            ),
            child: ListTile(
              leading: Stack(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.blue,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.notifications,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  if (notification.isNew!)
                    Positioned(
                      top: 2,
                      right: 2,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.red,
                        ),
                        // child: const Center(
                        //   child: Text(
                        //     '•',
                        //     style: TextStyle(fontSize: 10, color: Colors.white),
                        //   ),
                        // ),
                      ),
                    ),
                ],
              ),
              title: Text(
                notification.notificationTitle,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                notification.notificationBody,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.keyboard_arrow_right_outlined),
            ),
          ),
        );
      },
    );
  }
}
