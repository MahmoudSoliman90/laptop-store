import 'package:start_end_project/feature/home/model/lab_model.dart';

sealed class CardState {}

final class CardInitial extends CardState {}
final class CardLoading extends CardState {}

final class CardSuccessState extends CardState {}

final class CardGetState extends CardState {
  final List<LabModel> product;
  CardGetState({required this.product});
}
