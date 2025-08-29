import 'package:dio/dio.dart';

import '../../home/model/lab_model.dart';

class CartData{
  final Dio dio=Dio();
  addCartData({required String productId})async{
    var res =await dio.post("https://elwekala.onrender.com/cart/add",
data: {
  "nationalId": "01033568074258",
  "productId":productId,
  "quantity":1
}
    );
    print(res.data);
  }
 Future < List<LabModel>  > getCartData()async{
    var res =await dio.get("https://elwekala.onrender.com/cart/allProducts",
    data: {
      "nationalId": "01033568074258",
    }
    );

    List data=res.data["products"];
    List<LabModel> list=data.map((e) => LabModel.fromJson(e)).toList();
    print(list[0].image);
    return list;


  }


}