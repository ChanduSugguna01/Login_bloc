import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/image_model.dart';
import '../repositories/image_repository.dart';

class ImageEvent {}
class FetchImages extends ImageEvent {}

class ImageState {
  final List<ImageModel> images;
  final bool isLoading;
  final String? error;
  ImageState({this.images = const [], this.isLoading = false, this.error});
}

class ImageBloc extends Bloc<ImageEvent, ImageState> {
  final ImageRepository repository;
  ImageBloc(this.repository) : super(ImageState()) {
    on<FetchImages>((event, emit) async {
      emit(ImageState(isLoading: true));
      try {
        final images = await repository.fetchImages();
        emit(ImageState(images: images));
      } catch (e) {
        emit(ImageState(error: e.toString()));
      }
    });
  }
}
