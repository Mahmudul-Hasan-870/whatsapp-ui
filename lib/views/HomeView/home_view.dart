import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:whatsapp_ui/views/MessageScreen/message_screen.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map> users = [
      {
        "name": "Charlie",
        "message": "Nice to meet you!",
        "time": "14:23",
        "number_of_messages": 4,
        "image":
        "https://images.pexels.com/photos/5917850/pexels-photo-5917850.jpeg"
      },
      {
        "name": "Diana",
        "message": "Good morning!",
        "time": "08:45",
        "number_of_messages": 5,
        "image":
        "https://images.pexels.com/photos/5917850/pexels-photo-5917850.jpeg"
      },
      {
        "name": "George",
        "message": "See you soon!",
        "time": "19:12",
        "number_of_messages": 1,
        "image":
        "https://images.pexels.com/photos/5917850/pexels-photo-5917850.jpeg"
      },
      {
        "name": "Hannah",
        "message": "Good night!",
        "time": "23:08",
        "number_of_messages": 5,
        "image":
        "https://images.pexels.com/photos/5917850/pexels-photo-5917850.jpeg"
      },
      {
        "name": "Bob",
        "message": "Hello there!",
        "time": "11:20",
        "number_of_messages": 8,
        "image":
        "https://images.pexels.com/photos/5917850/pexels-photo-5917850.jpeg"
      },
      {
        "name": "Julia",
        "message": "What's up?",
        "time": "16:34",
        "number_of_messages": 4,
        "image":
        "https://images.pexels.com/photos/5917850/pexels-photo-5917850.jpeg"
      },
      {
        "name": "Ian",
        "message": "Take care!",
        "time": "20:55",
        "number_of_messages": 3,
        "image":
        "https://images.pexels.com/photos/5917850/pexels-photo-5917850.jpeg"
      },
      {
        "name": "Alice",
        "message": "Goodbye!",
        "time": "05:14",
        "number_of_messages": 2,
        "image":
        "https://images.pexels.com/photos/5917850/pexels-photo-5917850.jpeg"
      },
      {
        "name": "Fiona",
        "message": "Good morning!",
        "time": "07:30",
        "number_of_messages": 9,
        "image":
        "https://images.pexels.com/photos/5917850/pexels-photo-5917850.jpeg"
      },
      {
        "name": "Edward",
        "message": "Have a great day!",
        "time": "14:57",
        "number_of_messages": 0,
        "image":
        "https://images.pexels.com/photos/5917850/pexels-photo-5917850.jpeg"
      }
    ];

    return DefaultTabController(
      length: 4,
      initialIndex: 1,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF075E55),
          elevation: 0,
          title: Text(
            'WhatsApp',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.search,
                color: Colors.white,
                size: 24,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.more_vert,
                color: Colors.white,
                size: 24,
              ),
            ),
          ],
          bottom: TabBar(
            unselectedLabelColor: Colors.white70,
            labelColor: Colors.white,
            indicatorColor: Colors.white,
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorWeight: 3,
            labelStyle: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
            unselectedLabelStyle: GoogleFonts.poppins(
              fontSize: 13,
            ),
            tabs: [
              const Tab(
                icon: Icon(
                  Icons.camera_alt_rounded,
                  size: 22,
                ),
              ),
              Tab(
                child: Text(
                  "CHATS",
                  style: GoogleFonts.poppins(),
                ),
              ),
              Tab(
                child: Text(
                  "STATUS",
                  style: GoogleFonts.poppins(),
                ),
              ),
              Tab(
                child: Text(
                  "CALLS",
                  style: GoogleFonts.poppins(),
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: const Color(0xFF25D366),
          elevation: 6,
          shape: const CircleBorder(),
          child: const Icon(
            Icons.chat,
            color: Colors.white,
            size: 28,
          ),
        ),
        body: TabBarView(children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.camera_alt, size: 64, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  'Camera',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Container(
            color: Colors.white,
            child: ListView.separated(
              itemCount: users.length,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                indent: 80,
                color: Colors.grey[200],
              ),
              itemBuilder: (context, index) {
                final user = users[index];
                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MessageScreen(
                            name: user['name'],
                            image: user['image'],
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.grey[300]!,
                                width: 1,
                              ),
                            ),
                            child: CircleAvatar(
                              radius: 28,
                              backgroundImage: NetworkImage(user['image']),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        user['name'],
                                        style: GoogleFonts.poppins(
                                          color: Colors.black87,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          letterSpacing: 0.3,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Text(
                                      user['time'],
                                      style: GoogleFonts.poppins(
                                        color: Colors.grey[600],
                                        fontSize: 13,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        user['message'],
                                        style: GoogleFonts.poppins(
                                          color: Colors.grey[600],
                                          fontSize: 14,
                                          letterSpacing: 0.3,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ),
                                    ),
                                    if (user['number_of_messages'] > 0) ...[
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 7,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF25D366),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: Text(
                                            user['number_of_messages'].toString(),
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.circle, size: 64, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  'Status',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.phone, size: 64, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  'Calls',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
