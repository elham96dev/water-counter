
 import 'package:flutter/material.dart';
import 'package:water_counter/views/record.dart';

class HomeView extends StatefulWidget{
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
int counter = 0;
final List<String> recordList =[];
int recordCounter = 0;

  @override
  Widget build(BuildContext context) {
   return Scaffold(
    backgroundColor: Colors.blueGrey.shade100,
    appBar: AppBar(
      title: Text(
        'Water Counter',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 27,
          fontFamily: "DMSans"
        ),
        ),
      backgroundColor: Color(0xFF0C529D),
      centerTitle: true,
      // leading: Icon(Icons.list),
      actions: [
        // Icon(
        //   Icons.list,
        //   size: 38,
        //   color: Colors.white,
        // )
        IconButton(
          // onPressed: (){
          //   print("pressed");
          // },
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder :(context) => RecordView(
                  listData: recordList,
                  ),
                ) 
               );
          }, 
           icon: Icon(
            Icons.list,
            size: 38,
            color: Colors.white,
            ),
           ),
      ],
    ),
    body: SizedBox(
      width: double.infinity,
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
         height: 80, 
        ),
        Text(
          "Drink Water Now!",
           style: TextStyle(
            color:  Color(0xFF0C529D),
            fontSize: 45,
           fontWeight: FontWeight.bold,
           // fontWeight: FontWeight.w500,
            fontFamily: "Caveat"

           ),
        ),
        SizedBox(
          height: 95,
        ),
        
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Expanded(
            //   flex: 1,
            //   child: Text('widget1')),
            GestureDetector(
              onLongPress: () {
                setState(() {
                  counter = 0;
                  recordCounter = 0;
                  recordList.clear();
                });
              },
              child: Image.asset(
                'assets/images/glass-water.png',
                height: 180,
                width: 180,
                ),
            ),
            // Expanded(
            //   flex: 1,
            //   child: Text('widget2'))
            Column(
              children: [ 
              GestureDetector(
                onTap: () {
                  setState(() {
                    counter = 0;
                  });
                },
                  child: Text(
                    counter.toString(),
                    style: TextStyle(
                      color: Color(0xFF0C529D),
                      fontSize: 80,
                      fontWeight: FontWeight.w600
                    ),
                    ),
                ),
                Text('Record: ${recordCounter.toString()}',
                style: TextStyle(
                  color: Color(0xFF0C529D),
                  fontSize: 28,
                  fontWeight: FontWeight.bold
                ),
                ),
              ],
            )
            ],
        ),
        SizedBox(
          height: 95,
        ),
        Row(
          children: [
           Expanded(
            flex: 1,
            child: TextButton(onPressed: (){
              setState(() {
                  counter++;
              });
            },
             child: Container(
              width: double.infinity,
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(
                horizontal: 45,
                vertical: 10
              ),
              decoration: BoxDecoration(
                color: Color(0xFF0C529D),
                borderRadius: BorderRadius.circular(22)
              ),
              child: Text(
                '+',
                style: TextStyle(
                  fontSize: 35,
                  color: Colors.white
                ),
              ),
              ),
             ),
           ),
           
           Expanded(
            flex: 1,
            child: TextButton(onPressed: (){
              setState(() {
                if (counter > 0){
                   counter --;  
                }
             
              });
              
            },
             child: Container(
              width: double.infinity,
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(
                horizontal: 45,
                vertical: 10
              ),
              decoration: BoxDecoration(
                color: Color(0xFF0C529D),
                borderRadius: BorderRadius.circular(22)
              ),
              child: Text(
                '-',
                style: TextStyle(
                  fontSize: 35,
                  color: Colors.white
                ),
              ),
              ),
             ),
           ),

      ]),
      //--------------

    TextButton(onPressed: (){
              final date = DateTime.now();
              //print("record $counter at ${date.day}-${date.month}-${date.year}-${date.hour}-${date.minute}-${date.second}");
              recordList.add("record $counter at ${date.day}-${date.month}-${date.year}-${date.hour}-${date.minute}-${date.second}");
              print(recordList);
              setState(() {
                recordCounter = recordList.length; 
              });
            },
             child: Container(
              width: double.infinity,
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(
                horizontal: 45,
                vertical: 10
              ),
              decoration: BoxDecoration(
                color: Color(0xFF0C529D),
                borderRadius: BorderRadius.circular(22)
              ),
              child: Text(
                'save',
                style: TextStyle(
                  fontSize: 35,
                  color: Colors.white
                ),
              ),
              ),
             )

      ],
        )
        
      ),
      
    );
  } 
}