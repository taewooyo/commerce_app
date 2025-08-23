import '../../repository/display.repository.dart';
import '../base/remote.usecase.dart';

class DisplayUseCase {
  final DisplayRepository _displayRepository;

  DisplayUseCase(this._displayRepository);

  Future excute<T>({required RemoteUsecase usecase}) async {
    return await usecase(_displayRepository);
  }
}