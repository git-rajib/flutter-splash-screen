import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    void handleCreateNewNotification() {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('New notification action clicked')),
      );
    }

    void handleShowAboutDialog() {
      showAboutDialog(
        context: context,
        applicationName: 'Scheduled Notifications',
        applicationVersion: '1.0.0',
        applicationIcon: const Icon(Icons.notifications_active, color: Color(0xFF667EEA)),
      );
    }

    void handleExitApplication() {
      if (kIsWeb) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Exit is not supported on web')),
        );
        return;
      }
      SystemNavigator.pop();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Scheduled Notifications',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF667EEA),
        elevation: 0,
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(44),
          child: Align(
            alignment: Alignment.centerLeft,
            child: MenuBar(
              children: [
                SubmenuButton(
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.0),
                    child: Text('File', style: TextStyle(color: Colors.white)),
                  ),
                  menuChildren: [
                    MenuItemButton(
                      onPressed: handleCreateNewNotification,
                      child: const Text('New'),
                    ),
                    const MenuDivider(),
                    MenuItemButton(
                      onPressed: handleExitApplication,
                      child: const Text('Exit'),
                    ),
                  ],
                ),
                SubmenuButton(
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.0),
                    child: Text('Help', style: TextStyle(color: Colors.white)),
                  ),
                  menuChildren: [
                    MenuItemButton(
                      onPressed: handleShowAboutDialog,
                      child: const Text('About'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF667EEA), Colors.white],
            stops: [0.0, 0.3],
          ),
        ),
        child: const SafeArea(
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                Text(
                  'Welcome!',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Manage your notifications efficiently',
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),
                SizedBox(height: 40),
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.notifications_none,
                          size: 100,
                          color: Color(0xFF667EEA),
                        ),
                        SizedBox(height: 20),
                        Text(
                          'No notifications yet',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Your scheduled notifications will appear here',
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Add new notification functionality
        },
        backgroundColor: const Color(0xFF667EEA),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
