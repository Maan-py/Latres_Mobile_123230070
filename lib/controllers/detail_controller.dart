import 'package:get/get.dart';
import 'package:tugas_film/models/tv_show.dart';
import 'package:tugas_film/services/api_service.dart';

class DetailController extends GetxController {
  RxBool isLoading = false.obs;

  Rxn<TvShow> tvShowDetail = Rxn<TvShow>();

  void fetchDetailShow(int id) async {
    try {
      isLoading.value = true;
      final result = await ApiService.getTvShowDetail(id);
      tvShowDetail.value = result;
    } catch (e) {
      print("Error fetching detail: $e");
    }
    {
      isLoading.value = false;
    }
  }
}
