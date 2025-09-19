import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Midterm',
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     //1.
      appBar: AppBar(
        title: const Text('Francis Randy A. Oldenaria'), 
        backgroundColor: Colors.teal,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
    
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),

      // 2.
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  color: Colors.amber,
                  margin: const EdgeInsets.all(8.0),
                  padding: const EdgeInsets.all(16.0),
                  child: const Text(
                    'Container 1',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  color: Colors.lightBlue,
                  margin: const EdgeInsets.all(8.0),
                  padding: const EdgeInsets.all(16.0),
                  child: const Text(
                    'Container 2',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Kung ako nalang sana ang yung minahal dika muling mag-iisa.',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          // 3. 
          Expanded(
            child: Center(
              child: Image.network(
                'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAJQAAACUCAMAAABC4vDmAAAAk1BMVEX6+vpUxfj///optvYBV5v//foAj/P///9drPQ1nvPu9vkAjPNCwfg2m/Td8fry+Pq75Pm5y90Sk/Pe7Pl7uvVytPWpz/cAT5dPpvRJovTP5fgcl/PG3/in3fm41/cASpUAiPOZ2fiA0vrK6voAsPZ2zPkhg8STrMqUxfbm8fmM1fkAq/Vzs94AQpEAOI2GpMZ3nMNgv57OAAAEpElEQVR4nO2bbVviOBSGQ+DE0tCNG9rSl1BEV6d1xt35/79uTxrKW4O6l9DUvXJ/AWvVe855chLQIcTj8Xg8Ho/H4/F4PJ7/APRxrUTgjz6ha6nXRY+1YyWxXUzOWKypY6ntuRI6OY4UfbXUya0SAVvvHNfpm+Rp4tqJ2urkVsmeJ8dOxOJ07zxP48s42DLuVmmUGbf2zs/MPn0nnycLsB5fnsY4n0i/ThPXdaK23rlVsuZp69jJ0rtR5mnr+ky37im5n5nfJU+uZ6atTl2eHL3BYZkFk653EN73Ebd3ei9PIF57voun2ztZe9d9TlheuN8P0D6xvZgnCB/7jX0aZnidl2rfO2JxGqJOLScHlsV2l2MI+72b3A+kdGr1fsYHq5Nm38FR5OnMarHdlQLE89RdnjraDh7l6fmv6XmlBszTDv1y7+CEdUJOrBZPLjbD7b53RGCdNCdObg5X60OejNOx1uB52mFx2ndw+DydqonHg9OuVgvHTuTMaTr4zLQQPp86aS0n6+4IuP957jT9NcCh7n3Ouzedvqx+3I3N6mWzeXNvBa8nTm+r1ervf5xbkaNavbxtVpofrp2OrLB3Wmo2G1GusE5aajYbhRV57JyMEjKCtOsO6jzNDowhV88vq2OlUXQQxO/NbDY2KyJ+r86t3OcK7vq12rjP1V2/Vu7TPs5c3VlytXFuBZYOus8ViD/7OP9TJXLXx7WSx+P5vyNOMVdcO8XJMbUgUAex3QrIbnjTG2uLUkrJ9uQhoQGPrDsHhElqnKpkedM3OUQkyzzLOxKBUmxuk4KG81S70Pghv7lU1tAD5LJUwaWRClh2e6nTn/CuFPmE1Nd9L0u1ZTNX9DOgKFVRClRLNbtPAiVNiBcPN1ISwlffOb4oJeKgNmsMl2MSQpEEUmZB0KRBJKMgiLUoqAAXShk3rQZNg5qkpYzSW0mFcx6YLtKEy5Aq/OElrtMi5hJFWEAx+jFnch5JzkxfY56kjEmWfbGDrRQ9/h11J5XLwFSKxrIMoalqKZM0bYo0l/M6rageHjJIlUozJivQN7J8LpN4Xn1dao7f11CJi1L4oIOOoQGTKcBucRnrlQvLnEVNKyXLSojlVw/IKHWAF3BZqr/68q7zoCRPqZZiNbnC8tPDc8/HUkdzClQpa9N4GgYsaqWkusbvbFAqT6sdaUM+L0VTXHaFQeHKBC0VFdeYqmait/9caubLp6VqrHHUUTKhpeZXk7KPBJQKP5CS/MHAOX9oBpL6sFIVHJ/EBpUKmD1TJY6Iw5cNIUWyrn2ktK++IpLdabCp4xoGkKKBnC91IWjFS5uUnlOlmQBUcZ7RIaRqJpMQ12WFU7WVaris2xv0yqdmxKMVrtsC98JiiEqBKBmL4jh/iOo2U4QwPCbMFdXbS5ThhoxRZzyoa9wC2xpeUYrl51LmjE5Vrpc8y5R6kO0F7cBrPDDl+Kg3O0gzfQuXWdV+ZcyvI0WUKk5fmkChVHsFlhXmt1rSRqndvfgx/lRYpnHcbt7QKHxaV43ZApdKXefNqv4f1e2vmEfonhx2Wtg/b+89fIsR/A9Ej8fj8Xg8Ho/H4/F4vg3/Al/eeAVNwDM8AAAAAElFTkSuQmCC',
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),

      // 4. 
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
            
          ),
        ],
      ),
    );
  }
}
