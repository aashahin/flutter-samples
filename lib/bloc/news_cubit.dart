import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:hive/hive.dart';
import 'package:news_v3/bloc/news_state.dart';
import 'package:news_v3/models/news_model.dart';
import 'package:news_v3/services/news_services.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit() : super(NewsInitial());

  final NewsServices newsServices = NewsServices();

  // load all news
  Future<void> fetchAllNews({int limit = 10, int page = 1}) async {
    if (state is NewsLoaded) {
      emit(NewsPaginationLoading((state as NewsLoaded).articles));
    } else {
      emit(NewsLoading());
    }
    try {
      final List<ConnectivityResult> connectivityResult =
          await (Connectivity().checkConnectivity());
      final hasConnection =
          connectivityResult.any((result) => result != ConnectivityResult.none);

      final box = Hive.box<Articles>('news_box');

      if (!hasConnection) {
        final offlineData = box.values;
        emit(NewsLoaded(List.from(offlineData)));

        return;
      }

      final newses = await newsServices.getAllData(limit: limit, page: page);
      emit(NewsLoaded(newses));

      await box.clear();
      await box.addAll(newses);
    } catch (e) {
      emit(NewsError('Error in fetch: ${e.toString()}'));
    }
  }
}
