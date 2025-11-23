import 'package:flutter/material.dart';
import 'package:netflix_app/ui/widgets/now_playing.dart';
import 'package:netflix_app/ui/widgets/popular.dart';
import 'package:netflix_app/ui/widgets/top_rated.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NowPlaying(),
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),
            Popular(),
            SizedBox(height: MediaQuery.of(context).size.height * 0.01),
            TopRated(),
          ],
        
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color.fromRGBO(18, 18, 18, 1),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: 0,
        onTap: (index) {
          // handle navigation
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home,),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_collection_outlined),
            label: 'Coming soon',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.file_download_outlined),
            label: 'Downloads',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz,),
            label: 'More',
          ),
        ],
      ),
    );
  }
}
