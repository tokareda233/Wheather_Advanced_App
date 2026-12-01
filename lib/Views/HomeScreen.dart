import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/Providers/WheatherProvider.dart';
import 'package:weather_app/Views/SearchPage.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    Wheatherprovider proObj=Provider.of<Wheatherprovider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Wheather App",style: TextStyle(color: Colors.white),),
        elevation: 9,
        centerTitle: true,
       backgroundColor: (proObj.weatherModel?.weatherconditionName == null)? Colors.blue  
    : (proObj.weatherModel!.weatherconditionName.contains("Sunny")? Colors.orange: Colors.blue),  
        actions: [
          IconButton(onPressed: (){
           Navigator.push(context, MaterialPageRoute(builder: (context) => Search(),));
          }, icon: Icon(Icons.search,color: Colors.white,))
        ],
      ),

      body: Consumer<Wheatherprovider>(
        builder:(context, value, child) {
        if(value.weatherModel==null){
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
               
                Text("There is no wheather 😊",style: TextStyle(fontSize: 25)),
                SizedBox(height: 15,),
                Text("Start Searching now 😎",style: TextStyle(fontSize: 25))
              ],
            ),
          );
        }

        //asdfasf
        else{
          return Container(
           decoration: BoxDecoration(
        gradient: value.weatherModel!.weatherconditionName.contains("Sunny")
        ? LinearGradient(
            colors: [Colors.orange, Colors.yellow,Colors.white],  begin: Alignment.topCenter,end: Alignment.bottomCenter,
          )
        : LinearGradient(
            colors: [Colors.blue,const Color.fromARGB(255, 120, 203, 242),Colors.white], begin: Alignment.topCenter, end: Alignment.bottomCenter,
          ),
          ),
           child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                
                Text(value.weatherModel!.name,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
                SizedBox(height: 10,),
                Text("Updated at: ${value.weatherModel!.lastUpdated}",style: TextStyle(fontWeight: FontWeight.bold),),
                SizedBox(height: 25,),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                   Image.network('https:${value.weatherModel!.image}',width: 64,height: 64,),
                    SizedBox(width: 15,),
                    Text("${value.weatherModel!.temp} °C",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                    SizedBox(width: 15,),
                    Column(
                      children: [
                        Text("maxTemp: ${value.weatherModel!.maxtemp}°C"),
                        Text("minTemp: ${value.weatherModel!.mintemp}°C"),
                      ],
                    )
                  ],
                ),
                SizedBox(height: 25,),
                Text(value.weatherModel!.weatherconditionName,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),)


              ],
            ),
           ),
          );
        }
      },),
    );
  }
}