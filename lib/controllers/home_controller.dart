import 'package:get/get.dart';
import 'package:tugas_film/models/tv_show.dart';
import 'package:tugas_film/services/api_service.dart';

class HomeController extends GetxController {
  RxInt currentIndex = 0.obs;

  RxBool isLoading = false.obs;
  RxList tvShows = <TvShow>[].obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchTvShows();
  }

  void fetchTvShows() async {
    try {
      isLoading.value = true;
      final result = await ApiService.getTvShows();
      tvShows.value = result;
      // print("TV Shows loaded: $tvShows");
    } catch (e) {
      print("Error fetching TV shows: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void changeTab(int index) {
    currentIndex.value = index;
  }
}
