import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

class Home_Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: Icon(Icons.menu, color: Colors.white),
        title: Text(
          'TOPRATED',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 2,
            shadows: [
              Shadow(
                blurRadius: 4.0,
                color: Colors.black26,
                offset: Offset(2, 2),
              ),
            ],
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              print('search clicked');
            },
            icon: Icon(Icons.search, color: Colors.white),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              icon: Icon(Icons.notification_important, color: Colors.white),
              onPressed: () {
                print('notification clicked');
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Series',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              height: 200, // لازم عشان يبان
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  moviePoster(
                    "https://tsf7.com/wp-content/uploads/2022/11/The-Punisher-scaled-1.jpg",
                  ),
                  moviePoster(
                    "https://tse4.mm.bing.net/th/id/OIP.JZBXwQBqb1b2nDggq9WSdAHaJQ?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),
                  moviePoster(
                    "https://tse3.mm.bing.net/th/id/OIP.1oje38StdffZ4WatpVYS4AAAAA?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),
                  moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),
                  moviePoster(
                    "https://th.bing.com/th/id/OSK.X0XkZAF72sUYbpG_C-eakh_evadqwnkNoNiLsmzNgU8?w=160&h=238&c=4&rs=1&qlt=80&o=6&dpr=1.3&pid=SANGAM",
                  ),
                  moviePoster(
                    "https://th.bing.com/th/id/OSK.qygqSlrofE7XCwO6kz1gGdTs3CY2Tbv9JibFly9C1NY?w=160&h=238&c=4&rs=1&qlt=80&o=6&dpr=1.3&pid=SANGAM",
                  ),
                  moviePoster(
                    "https://th.bing.com/th/id/OSK.FV9TX8WqT_roX0Pc4-E9iUDlKrUay5R6vsuAZjqjitM?w=160&h=238&c=4&rs=1&qlt=80&o=6&dpr=1.3&pid=SANGAM",
                  ),
                  moviePoster(
                    "https://th.bing.com/th/id/OSK.aEmSUtq-xbXkOkjjQPiTH8WOWA0_SHgPcti8XpA2pog?w=160&h=238&c=4&rs=1&qlt=80&o=6&dpr=1.3&pid=SANGAM",
                  ),
                  moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),
                  moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'movie',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              height: 200, // لازم عشان يبان
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  moviePoster(
                    "https://tsf7.com/wp-content/uploads/2022/11/The-Punisher-scaled-1.jpg",
                  ),
                  moviePoster(
                    "https://tse4.mm.bing.net/th/id/OIP.JZBXwQBqb1b2nDggq9WSdAHaJQ?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),
                  moviePoster(
                    "https://tse3.mm.bing.net/th/id/OIP.1oje38StdffZ4WatpVYS4AAAAA?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),
                  moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),
                  moviePoster(
                    "https://th.bing.com/th/id/OSK.X0XkZAF72sUYbpG_C-eakh_evadqwnkNoNiLsmzNgU8?w=160&h=238&c=4&rs=1&qlt=80&o=6&dpr=1.3&pid=SANGAM",
                  ),
                  moviePoster(
                    "https://th.bing.com/th/id/OSK.qygqSlrofE7XCwO6kz1gGdTs3CY2Tbv9JibFly9C1NY?w=160&h=238&c=4&rs=1&qlt=80&o=6&dpr=1.3&pid=SANGAM",
                  ),
                  moviePoster(
                    "https://th.bing.com/th/id/OSK.FV9TX8WqT_roX0Pc4-E9iUDlKrUay5R6vsuAZjqjitM?w=160&h=238&c=4&rs=1&qlt=80&o=6&dpr=1.3&pid=SANGAM",
                  ),
                  moviePoster(
                    "https://th.bing.com/th/id/OSK.aEmSUtq-xbXkOkjjQPiTH8WOWA0_SHgPcti8XpA2pog?w=160&h=238&c=4&rs=1&qlt=80&o=6&dpr=1.3&pid=SANGAM",
                  ),
                  moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),
                  moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'anime',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              height: 200, // لازم عشان يبان
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  moviePoster(
                    "https://tsf7.com/wp-content/uploads/2022/11/The-Punisher-scaled-1.jpg",
                  ),
                  moviePoster(
                    "https://tse4.mm.bing.net/th/id/OIP.JZBXwQBqb1b2nDggq9WSdAHaJQ?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),
                  moviePoster(
                    "https://tse3.mm.bing.net/th/id/OIP.1oje38StdffZ4WatpVYS4AAAAA?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),
                  moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),
                  moviePoster(
                    "https://th.bing.com/th/id/OSK.X0XkZAF72sUYbpG_C-eakh_evadqwnkNoNiLsmzNgU8?w=160&h=238&c=4&rs=1&qlt=80&o=6&dpr=1.3&pid=SANGAM",
                  ),
                  moviePoster(
                    "https://th.bing.com/th/id/OSK.qygqSlrofE7XCwO6kz1gGdTs3CY2Tbv9JibFly9C1NY?w=160&h=238&c=4&rs=1&qlt=80&o=6&dpr=1.3&pid=SANGAM",
                  ),
                  moviePoster(
                    "https://th.bing.com/th/id/OSK.FV9TX8WqT_roX0Pc4-E9iUDlKrUay5R6vsuAZjqjitM?w=160&h=238&c=4&rs=1&qlt=80&o=6&dpr=1.3&pid=SANGAM",
                  ),
                  moviePoster(
                    "https://th.bing.com/th/id/OSK.aEmSUtq-xbXkOkjjQPiTH8WOWA0_SHgPcti8XpA2pog?w=160&h=238&c=4&rs=1&qlt=80&o=6&dpr=1.3&pid=SANGAM",
                  ),
                  moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),
                  moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),moviePoster(
                    "https://tse1.mm.bing.net/th/id/OIP.Mkt37V9lU0Hn1xcEgywLrgHaK9?rs=1&pid=ImgDetMain&o=7&rm=3",
                  ),
                ],
              ),
            ),


          ],
        ),
      ),
    );
  }

  Widget moviePoster(String url) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          url, // 🟢 هنا بيستخدم اللينك اللي انت بعتّه
          width: 120,
          height: 180,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
