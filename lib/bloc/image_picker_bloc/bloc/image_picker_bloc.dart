import 'package:bloc/bloc.dart';
import 'package:bloc_app_flutter/utils/image_picker.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

part 'image_picker_event.dart';
part 'image_picker_state.dart';

class ImagePickerBloc extends Bloc<ImagePickerEvent, ImagePickerState> {
  final ImagePickerService _imagePickerService;
  ImagePickerBloc(this._imagePickerService) : super(const ImagePickerState()) {
    on<CameraCaptureEvent>(_onCameraCaptureEvent);
  }

  void _onCameraCaptureEvent(
      CameraCaptureEvent event, Emitter<ImagePickerState> emit) async {
    XFile? file = await _imagePickerService.cameraCapture();
    emit(state.copyWith(imageFile: file));
  }
}
