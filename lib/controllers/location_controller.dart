import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class LocationController extends GetxController {
  final Rx<Position?> currentPosition = Rx<Position?>(null);
  final RxDouble totalDistance = 0.0.obs;
  final RxSet<Marker> markers = <Marker>{}.obs;
  final RxSet<Polyline> polylines = <Polyline>{}.obs;
  final Rx<LatLng?> sharedLocation = Rx<LatLng?>(null);

  late StreamSubscription<Position> positionStream;

  void initLocationTracking(double? sharedLat, double? sharedLng) {
    if (sharedLat != null && sharedLng != null) {
      sharedLocation.value = LatLng(sharedLat, sharedLng);

      // Start listening to location updates
      const locationSettings = LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // Update every 10 meters
      );

      positionStream =
          Geolocator.getPositionStream(locationSettings: locationSettings)
              .listen((Position position) {
        currentPosition.value = position;
        updateMarkers();
        updatePolyline();
        updateDistance();
      });
    }
  }

  void updateMarkers() {
    markers.clear();

    // Add viewer's current location marker
    if (currentPosition.value != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('viewer'),
          position: LatLng(
            currentPosition.value!.latitude,
            currentPosition.value!.longitude,
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          infoWindow: const InfoWindow(title: 'Your Location'),
        ),
      );
    }

    // Add shared location marker
    if (sharedLocation.value != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('shared'),
          position: sharedLocation.value!,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          infoWindow: const InfoWindow(title: 'Shared Location'),
        ),
      );
    }
  }

  void updatePolyline() {
    polylines.clear();
    if (currentPosition.value != null && sharedLocation.value != null) {
      polylines.add(
        Polyline(
          polylineId: const PolylineId('route'),
          points: [
            LatLng(
              currentPosition.value!.latitude,
              currentPosition.value!.longitude,
            ),
            sharedLocation.value!,
          ],
          color: Colors.blue,
          width: 3,
        ),
      );
    }
  }

  void updateDistance() {
    if (currentPosition.value != null && sharedLocation.value != null) {
      totalDistance.value = Geolocator.distanceBetween(
        currentPosition.value!.latitude,
        currentPosition.value!.longitude,
        sharedLocation.value!.latitude,
        sharedLocation.value!.longitude,
      );
    }
  }

  @override
  void onClose() {
    positionStream.cancel();
    super.onClose();
  }
}
