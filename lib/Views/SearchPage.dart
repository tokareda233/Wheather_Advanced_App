import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/Providers/WheatherProvider.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search City",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Center(
          child:  TextField(
              onSubmitted: (value) async {
                Navigator.pop(context);
                await Provider.of<Wheatherprovider>(context,listen: false).getWheather(value);
              },
              decoration: const InputDecoration(
                
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.orangeAccent),
                    borderRadius: BorderRadius.all(Radius.circular(18))
                    ),
                label: Text('Search',style: TextStyle(color: Colors.orangeAccent),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(18),
                  ),
                ),
                suffixIcon: Icon(Icons.search_sharp, color: Colors.orangeAccent),
                hintText: "Enter City Name",
              ),
              )
        ),
      ),
    );
  }
}