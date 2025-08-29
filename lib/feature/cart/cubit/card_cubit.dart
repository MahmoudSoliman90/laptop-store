import 'package:bloc/bloc.dart';


import '../../home/model/lab_model.dart';
import '../data/dataa.dart';
import 'card_state.dart';

class CardCubit extends Cubit<CardState> {
  CardCubit() : super(CardInitial());
  CartData cart = CartData();

  addCardCubit({required String productId}) async {
    await cart.addCartData(productId: productId);
    emit(CardSuccessState());
  }

  getCardCubit() async {
    emit(CardLoading());
     List <LabModel> data = await cart.getCartData();
    emit(CardGetState(product: data));
  }
}
