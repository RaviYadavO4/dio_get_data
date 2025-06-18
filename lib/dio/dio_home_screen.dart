import 'package:dio/dio.dart';
import 'package:dio_get_data/dio/cart_model.dart';
import 'package:flutter/material.dart';

class DioHomeScreen extends StatefulWidget {
  const DioHomeScreen({super.key});

  @override
  State<DioHomeScreen> createState() => _DioHomeScreenState();
}

class _DioHomeScreenState extends State<DioHomeScreen> {
    CartModel? cart;
    
    Future<void> getData() async {
        const String apiUrl = "https://dummyjson.com/carts";
        try {
          Response response = await Dio().get(apiUrl);
          if (response != null) {
            setState(() {
              cart = CartModel.fromJson(response.data);
            });
            
          } else {
            throw Exception("Api Response is null or in an unExpected format");
          }
        } catch (e) {
            print(e.toString());
        }
    }


    @override
  void initState() {
    getData();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Center(child: Text("Fetch Data from API Using Dio",textAlign: TextAlign.center,),),
        backgroundColor: Colors.white,),
        body: cart == null ? const Center(child: CircularProgressIndicator(),):
        GridView.builder(
            itemCount: cart!.carts!.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
            crossAxisSpacing: 12.0,
            mainAxisSpacing: 12.0
            ),
             itemBuilder: (context,index){
                return Material(
                    borderRadius: BorderRadius.circular(20.0),
                    elevation: 5,
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                        Image.network(cart!.carts![index].products![1].thumbnail ?? "",
                        height: 140,
                        width: 200,),
                        Text(cart!.carts![index].products![1].title ?? "",
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 18),
                        )
                    ],),
                );
             }),
    );
  }
}