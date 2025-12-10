
import 'package:flutter/material.dart';

class RecordView extends StatelessWidget{
  const RecordView({super.key, required this.listData});
  final List<String> listData;

  @override
  Widget build(BuildContext context) {


    return Scaffold(
     backgroundColor: Colors.blueGrey.shade100,
    appBar: AppBar(
      title: Text(
        'Records',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 27,
          fontFamily: "DMSans"
        ),
        ),
      backgroundColor: Color(0xFF0C529D),
      centerTitle: true,
      iconTheme: IconThemeData(color: Colors.white),
      
    ), 
  
    body: Center(
      child: Column(
        children: [
          Icon(
            Icons.list,
            color: const Color.fromARGB(255, 12, 70, 171),
            size: 120,
            ),
            listData.isEmpty ?
            Text("There isn't any record!",
            style: TextStyle(
              fontSize: 30,
              color: const Color.fromARGB(255, 101, 97, 97)
            ),) :
            SizedBox(
              height: 500,
              child: ListView.builder(
                itemCount: listData.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 12, 70, 171),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${index + 1}- ${ listData[index]}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontFamily: "DMSans"
                        ),
                        ),
                    ),
                  );
                }
              ),
            )
      ]
      ),
    ),
    );
  }
  
}