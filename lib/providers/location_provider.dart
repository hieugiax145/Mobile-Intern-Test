import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:intern_test/core/services/api/api_request.dart';
import 'package:intern_test/models/location_model.dart';

//ViewModel
class LocationProvider extends ChangeNotifier {
  final List<LocationModel> locations = [];

  TextEditingController searchController = TextEditingController();

  bool _isLoading = false;

  set isLoading(bool val) {
    _isLoading = val;
    notifyListeners();
  }

  bool get isLoading => _isLoading;

  //1 second debounce
  Timer? _debounce;
  CancelToken? _cancelToken;
  static const _debounceS = 1000;

  onSearchChange(String key) {
    _debounce?.cancel();
    if (key.trim().isEmpty) {
      _cancelToken?.cancel('cleared/too short');
      _cancelToken=null;
      isLoading = false;
      locations.clear();
      return;
    }
    isLoading = true;
    _debounce = Timer(Duration(milliseconds: _debounceS), () {
      fetchLocation(key.trim());
    });
  }

  onClear() {
    isLoading = false;
    locations.clear();
    searchController.clear();
    notifyListeners();
  }

  Future<void> fetchLocation(String keyword) async {
    _cancelToken?.cancel('new query');
    _cancelToken = CancelToken();

    await ApiRequest.getLocation(keyword, cancelToken: _cancelToken)
        .then((res) {
          if (res.statusCode == 200) {
            final data = res.data['items']
                .map<LocationModel>((e) => LocationModel.fromJson(e))
                .toList();
            locations
              ..clear()
              ..addAll(data);
          }
        })
        .whenComplete(()=>isLoading = false);
  }
}
