import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  Widget build(BuildContext context){
    return MaterialApp(
      title: "Hotels Overview",
      home: Scaffold(
        backgroundColor: Colors.amber,
        appBar: AppBar(
          title: Text("Hotel's Overview Page", style: TextStyle(color: Colors.white)),centerTitle: true,
          backgroundColor: Colors.black,
        ),
        body:ListView(
          padding: EdgeInsets.all(20),
          children:[
            MyListItem(hotelname: "Radisson blu",img: "assets/images/1.jpeg", price: 28313, description: "Experience luxurious stays and impeccable service at Radisson Blu."),
MyListItem(hotelname: "Taj",img: "assets/images/2.jpeg", price: 34100,description: "Taj Hotels offer a rich heritage and world-class hospitality."),
MyListItem(hotelname: "Luxe",img: "assets/images/3.jpeg", price: 29213,description: "Indulge in a premium experience with modern amenities at Luxe."),
MyListItem(hotelname: "Distrikt 9",img: "assets/images/4.jpeg", price: 39213,description: "Discover a trendy and vibrant atmosphere at Distrikt 9, ideal for the modern traveler."),
MyListItem(hotelname: "Darza",img: "assets/images/5.jpeg", price: 18213,description: "Enjoy a comfortable and affordable stay at Darza, your home away from home."),
MyListItem(hotelname: "Leela Palace",img: "assets/images/6.jpeg", price: 24213,description: "Leela Palace provides an opulent and regal experience with exceptional service."),
MyListItem(hotelname: "Au Revoir",img: "assets/images/7.jpeg", price: 26213,description: "Unwind and rejuvenate at Au Revoir, offering a peaceful and memorable retreat."),
MyListItem(hotelname: "Mango Hill",img: "assets/images/8.jpeg", price: 39343,description: "Escape to Mango Hill for a serene and picturesque getaway amidst nature's beauty."),
          ],
        ),
      )
    );
  }
}

class MyListItem extends StatelessWidget{
  final String hotelname, img, description;
  final double price;

  MyListItem({super.key, required this.hotelname, required this.img, required this.price, required this.description});
  final inrFormat = NumberFormat.currency(locale: 'en_IN', symbol:'₹', decimalDigits: 2);
  @override
  Widget build(BuildContext context){
    return Card(
        shape: const RoundedRectangleBorder(
          side:BorderSide(color: Colors.grey)
        ),
        elevation: 1,
        color: Colors.white,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              color: const Color.fromARGB(255, 172, 135, 67),
              width:300,
              height: 200,
              child: Image.asset(img, width:300, height:300)
            ),
            SizedBox(width: 100,),
            Column(
              children: [
                Text(hotelname, style:TextStyle(fontSize: 20, fontWeight: FontWeight.bold )),
                SizedBox(height:20),
                Text(inrFormat.format(price), style: TextStyle(
                  fontSize: 18
                ),),
                SizedBox(height:20),
                ElevatedButton(onPressed: (){}, child: Text("Book Now"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.orange
                ),),
                SizedBox(height:5),
                Text("12-Hours", style: TextStyle(
                  fontSize: 10
                ),),
                SizedBox(height:5),
                Text("Complementary breakfast", style: TextStyle(
                  fontSize: 10
                ),)
              ],
            ),
            SizedBox(width: 50,),
            Column(
              children: [
                Row(
                  children: [
                    Text(description, style:TextStyle(fontSize: 20, fontWeight: FontWeight.bold )),
                    Icon(Icons.local_fire_department, color: Colors.red,),
                  ]
                )
                ],
            ),
            SizedBox(width: 100,),
            Column(
              children: [
                Icon(Icons.location_on, size:50, color: Colors.green,),
                ],
            )
          ],
        )
    );
  } 
}
