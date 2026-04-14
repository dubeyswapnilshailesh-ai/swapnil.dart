import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: LoginPage(),
    );
  }
}

// LOGIN PAGE
class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("LIQUID LUSH",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            SizedBox(height: 30),
            TextField(decoration: InputDecoration(labelText: "Username")),
            TextField(
                obscureText: true,
                decoration: InputDecoration(labelText: "Password")),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => HomePage()),
                );
              },
              child: Text("Login"),
            )
          ],
        ),
      ),
    );
  }
}

// MODEL
class Drink {
  String name;
  int price;
  String img;

  Drink({required this.name, required this.price, required this.img});
}

// HOME
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Drink> drinks = [];
  List<Drink> cart = [];

  @override
  void initState() {
    super.initState();
    generateDrinks();
  }

  void generateDrinks() {
    drinks = [
      Drink(
          name: "Gold Label Whisky",
          price: 499,
          img: "https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b?w=500"),
      Drink(
          name: "Artic Vodka",
          price: 699,
          img: "https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=500"),
      Drink(
          name: "Blue Curacao",
          price: 549,
          img: "https://images.unsplash.com/photo-1470337458703-46ad1756a187?w=500"),
      Drink(
          name: "Spiced Dark Rum",
          price: 799,
          img: "https://images.unsplash.com/photo-1595981267035-7b04ca84a82d?w=500"),
      Drink(
          name: "Classic Mojito",
          price: 599,
          img: "https://images.unsplash.com/photo-1563227812-0ea4c22e6cc8?w=500"),
      Drink(
          name: "Premium Lager",
          price: 349,
          img: "https://images.unsplash.com/photo-1510626176961-4b57d4fbad03?w=500"),
      Drink(
          name: "Vintage Wine",
          price: 999,
          img: "https://images.unsplash.com/photo-1622483767028-3f66f32aef97?w=500"),
      Drink(
          name: "Cocktail Special",
          price: 749,
          img: "https://images.unsplash.com/photo-1547595628-c61a29f496f0?w=500"),
    ];
  }

  void addToCart(Drink d) {
    setState(() {
      cart.add(d);
    });
  }

  void openCart() {
    showModalBottomSheet(
      context: context,
      builder: (_) => CartSheet(cart: cart),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("LIQUID LUSH"),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart),
                onPressed: openCart,
              ),
              Positioned(
                right: 6,
                top: 6,
                child: CircleAvatar(
                  radius: 8,
                  backgroundColor: Colors.blue,
                  child: Text(
                    cart.length.toString(),
                    style: TextStyle(fontSize: 10),
                  ),
                ),
              )
            ],
          ),
        ],
      ),

      body: GridView.builder(
        padding: EdgeInsets.all(6),
        itemCount: drinks.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 6,
          mainAxisSpacing: 6,
          childAspectRatio: 0.8,
        ),
        itemBuilder: (_, i) {
          final d = drinks[i];

          return Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                Image.network(
                  d.img,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Text(d.name,
                          textAlign: TextAlign.center,
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("₹${d.price}",
                          style: TextStyle(color: Colors.blue)),
                      SizedBox(height: 5),

                      // 🔥 UPDATED BUTTON
                      ElevatedButton(
                        onPressed: () => addToCart(d),
                        child: Text("ADD TO CART"),
                      )
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}

// CART
class CartSheet extends StatelessWidget {
  final List<Drink> cart;

  CartSheet({required this.cart});

  int get total => cart.fold(0, (sum, item) => sum + item.price);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      padding: EdgeInsets.all(10),
      child: Column(
        children: [
          Text("My Order"),
          Expanded(
            child: ListView.builder(
              itemCount: cart.length,
              itemBuilder: (_, i) {
                final item = cart[i];
                return ListTile(
                  title: Text(item.name),
                  subtitle: Text("₹${item.price}"),
                );
              },
            ),
          ),
          Text("Total ₹$total"),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => OrderPage(cart: cart),
                ),
              );
            },
            child: Text("Checkout"),
          )
        ],
      ),
    );
  }
}

// ORDER PAGE
class OrderPage extends StatefulWidget {
  final List<Drink> cart;

  OrderPage({required this.cart});

  @override
  _OrderPageState createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  final name = TextEditingController();
  final address = TextEditingController();
  final phone = TextEditingController();

  String payment = "COD";

  int get total =>
      widget.cart.fold(0, (sum, item) => sum + item.price);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Order Details")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Total ₹$total",
                style: TextStyle(fontSize: 20, color: Colors.blue)),

            TextField(controller: name, decoration: InputDecoration(labelText: "Name")),
            TextField(controller: address, decoration: InputDecoration(labelText: "Address")),
            TextField(controller: phone, decoration: InputDecoration(labelText: "Phone")),

            SizedBox(height: 20),

            RadioListTile(
              value: "COD",
              groupValue: payment,
              title: Text("Cash"),
              onChanged: (v) => setState(() => payment = v.toString()),
            ),
            RadioListTile(
              value: "UPI",
              groupValue: payment,
              title: Text("UPI"),
              onChanged: (v) => setState(() => payment = v.toString()),
            ),
            RadioListTile(
              value: "CARD",
              groupValue: payment,
              title: Text("Card"),
              onChanged: (v) => setState(() => payment = v.toString()),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => TrackingPage()),
                );
              },
              child: Text("Place Order"),
            )
          ],
        ),
      ),
    );
  }
}

// TRACKING
class TrackingPage extends StatefulWidget {
  @override
  _TrackingPageState createState() => _TrackingPageState();
}

class _TrackingPageState extends State<TrackingPage> {
  double progress = 0;
  String status = "Preparing...";

  @override
  void initState() {
    super.initState();
    Timer.periodic(Duration(milliseconds: 100), (t) {
      setState(() {
        progress += 0.02;
        if (progress > 0.5) status = "On the way";
        if (progress >= 1) {
          t.cancel();
          status = "Delivered 🎉";
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tracking")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LinearProgressIndicator(value: progress),
            SizedBox(height: 20),
            Text(status),
          ],
        ),
      ),
    );
  }
}