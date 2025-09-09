import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  static const String id = 'Home_screen';
  const HomeScreen({Key? key}) : super(key: key);
  @override
  State<HomeScreen> createState() => _HomeScreenstate();
}

class _HomeScreenstate extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: false,
          actions: [
            const Icon(Icons.search),
            const SizedBox(
              width: 10,
            ),
            PopupMenuButton(
              child: const Icon(Icons.more_vert_outlined),
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: '1',
                  child: Text('Advertise'),
                ),
                const PopupMenuItem(
                  value: '2',
                  child: Text('Business tools'),
                ),
                const PopupMenuItem(
                  value: '3',
                  child: Text('New group'),
                ),
                const PopupMenuItem(
                  value: '4',
                  child: Text('Settings'),
                ),
                const PopupMenuItem(
                  value: '5',
                  child: Text('Labels'),
                ),
                const PopupMenuItem(
                  value: '6',
                  child: Text('Communities'),
                ),
                const PopupMenuItem(
                  value: '7',
                  child: Text('Link devices'),
                )
              ],
            )
          ],
          title: const Text('Whatsapp'),
          bottom: const TabBar(tabs: [
            Tab(
              child: Icon(Icons.camera_alt_outlined),
            ),
            Tab(
              child: Text('Chats'),
            ),
            Tab(
              child: Text('Status'),
            ),
            Tab(
              child: Text('Calls'),
            ),
          ]),
        ),
        body: TabBarView(children: [
          const Text('camera'),
          ListView.builder(
              itemCount: 100,
              itemBuilder: (context, index) {
                return const ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQVlnDL-Cbpfxnmdm9PIqiw4LW_CrrqtYcHxg&usqp=CAU'),
                  ),
                  title: Text('John Wick chats '),
                  subtitle: Text('Where is my dog?'),
                  trailing: Text('6:35 Pm'),
                );
              }),
          ListView.builder(
              itemCount: 100,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Text('New updates'),
                        ListTile(
                          leading: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.green,
                                  width: 3,
                                )),
                            child: const CircleAvatar(
                              backgroundImage: NetworkImage(
                                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQVlnDL-Cbpfxnmdm9PIqiw4LW_CrrqtYcHxg&usqp=CAU'),
                            ),
                          ),
                          title: const Text('John Wick status '),
                          subtitle: const Text('35:5 min ago'),
                        ),
                      ],
                    ),
                  );
                } else {
                   return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Text('Viewed updates'),
                        ListTile(
                          leading: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                 
                                  width: 3,
                                )),
                            child: const CircleAvatar(
                              backgroundImage: NetworkImage(
                                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQVlnDL-Cbpfxnmdm9PIqiw4LW_CrrqtYcHxg&usqp=CAU'),
                            ),
                          ),
                          title: const Text('John Wick status '),
                          subtitle: const Text('Viewed 35:5 min ago'),
                        ),
                      ],
                    ),
                  );
                }
              }),
          ListView.builder(
              itemCount: 100,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const CircleAvatar(
                    backgroundImage: NetworkImage(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQVlnDL-Cbpfxnmdm9PIqiw4LW_CrrqtYcHxg&usqp=CAU'),
                  ),
                  title: const Text('John Wick Calls'),
                  subtitle: Text(index / 2 == 0
                      ? 'you missed call'
                      : 'Call time is 3:34 min'),
                  trailing:
                      Icon(index / 2 == 0 ? Icons.phone : Icons.video_call),
                );
              })
        ]),
      ),
    );
  }
}
