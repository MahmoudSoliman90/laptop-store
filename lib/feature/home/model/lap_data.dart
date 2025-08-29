import 'package:dio/dio.dart';

import 'lab_model.dart';

class LabData{
  final Dio dio=Dio();
  getLabData()async{
    var res= await dio.get("https://elwekala.onrender.com/product/Laptops");
List data=res.data["product"];
List<LabModel> list=data.map((e) => LabModel.fromJson(e)).toList();
print(list[0].image);
return list;
  }
}