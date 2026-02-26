import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(const BasketBallCounter());
}
class BasketBallCounter extends StatefulWidget {
  const BasketBallCounter({super.key});

  @override
  State<BasketBallCounter> createState() => _BasketBallCounterState();
}

class _BasketBallCounterState extends State<BasketBallCounter> {
   int countA =0;
   int countB =0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
    home:  Scaffold(
appBar: AppBar(title: Text("Point'sCounter"),
  backgroundColor: Color(0xff4F3277),
 ),
      body:Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children:[ Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
          Column(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("Team A",style: TextStyle( fontSize: 40),),
                Text(countA.toString(),style: TextStyle(height: 2 , fontSize: 90)),
                SizedBox(height: 55,
                  child: ElevatedButton(style: ElevatedButton.styleFrom( foregroundColor: Colors.black, backgroundColor: Colors.black54,
                    side: BorderSide(
                      color: Colors.black,
                      width: 1,
                    ),
                  ),onPressed: (){
                    setState(() {
                      countA++;
                    });
                  }, child:Text("1 point",style: TextStyle( fontSize: 20))),
                ), SizedBox(height: 9),
                SizedBox(height: 55,
                  child: ElevatedButton(style: ElevatedButton.styleFrom( foregroundColor: Colors.black,backgroundColor: Colors.black54,
                    side: BorderSide(
                      color: Colors.black,
                      width: 1,
                    ),
                  ),onPressed: (){
                    setState(() {
                      countA+=2;
                    });
                  }, child:Text("2 points",style: TextStyle( fontSize: 20))),
                ), SizedBox(height: 9),
                SizedBox(height: 55,
                  child: ElevatedButton(style: ElevatedButton.styleFrom( foregroundColor: Colors.black,backgroundColor: Colors.black54,
                    side: BorderSide(
                      color: Colors.black,
                      width: 1,
                    ),
                  ),onPressed: (){
                    setState(() {
                      countA+=3;
                    });
                  }, child:Text("3 points",style: TextStyle( fontSize: 20))),
                ),
              ],
            ),
          Padding(padding: EdgeInsets.all(10)),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
            Text("Team B",style: TextStyle( fontSize: 40),),
            Text(countB.toString(),style: TextStyle(height: 2, fontSize: 90)),
              SizedBox(height: 55,
                child: ElevatedButton(style: ElevatedButton.styleFrom( foregroundColor: Colors.black,backgroundColor: Colors.black54,
                  side: BorderSide(
                    color: Colors.black,
                    width: 1,
                  ),
                ),onPressed: (){
                  setState(() {
                    countB+=1;
                  });
                }, child:Text("1 point",style: TextStyle( fontSize: 20))),
              ), SizedBox(height: 9),
              SizedBox(height: 55,
                child: ElevatedButton(style: ElevatedButton.styleFrom( foregroundColor: Colors.black,backgroundColor: Colors.black54,
                  side: BorderSide(
                    color: Colors.black,
                    width: 1,
                  ),
                ),onPressed: (){
                  setState(() {
                    countB+=2;
                  });
                }, child:Text("2 points",style: TextStyle( fontSize: 20))),
              ),
            SizedBox(height: 9),
            SizedBox(height: 55,
              child: ElevatedButton(style: ElevatedButton.styleFrom( foregroundColor: Colors.black,backgroundColor: Colors.black54,
                side: BorderSide(
                  color: Colors.black,
                  width: 1,
                ),
              ),onPressed: (){
              setState(() {
                      countB+=3;
              });
              }, child:Text("3 points",style: TextStyle( fontSize: 20))),
            ),
            ],
            ),
          ],
        ) ,SizedBox(height: 9),  SizedBox(height: 50,width: 120,
          child: ElevatedButton(style: ElevatedButton.styleFrom( foregroundColor: Colors.black54,backgroundColor: Colors.grey,
            side: BorderSide(
              color: Colors.black,
              width: 1,
            ),
          ),onPressed: (){
            setState(() {
              countB=0;
              countA=0;
            });
          }, child:Text("Rest",style: TextStyle(height: 1 , fontSize: 30)) ),
        ),
        ]
      )
      )
    );
  }
}
