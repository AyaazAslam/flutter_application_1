import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationController extends GetxController {
  var currentPosition = Rx<Position?>(null);
  var searchedLocation = Rx<LatLng?>(null);
  var markers = <Marker>[].obs;

  void setSearchedLocation(LatLng location) {
    searchedLocation.value = location;
  }

  void addMarker(Marker marker) {
    markers.add(marker);
  }

  void clearMarkers() {
    markers.clear();
  }
}
