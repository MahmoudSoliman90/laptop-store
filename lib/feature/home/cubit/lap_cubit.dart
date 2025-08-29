import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:start_end_project/feature/home/model/lab_model.dart';

import '../model/lap_data.dart';
part 'lap_state.dart';

class LapCubit extends Cubit<LapState> {
  LapCubit() : super(LapInitial());

  LabData lap =  LabData();

  getDataCubit() async {
    emit(LapLoading());
    emit(LapSuccess(lap: await lap.getLabData()));
  }
}
