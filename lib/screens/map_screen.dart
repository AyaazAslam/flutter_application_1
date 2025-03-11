import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';
import 'package:get/get.dart';
import '../controllers/location_controller.dart';

class MapScreen extends StatefulWidget {
  final double? latitude;
  final double? longitude;
  final bool isViewer;

  const MapScreen(
      {Key? key, this.latitude, this.longitude, this.isViewer = false})
      : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? mapController;
  final LocationController locationController = Get.put(LocationController());
  TextEditingController searchController = TextEditingController();
  String? currentAddress;
  LatLng? searchedLocation;
  String? searchedAddress;
  String sessionToken = const Uuid().v4();
  static const String googlePlacesApiKey =
      'AIzaSyB0sppwm5PsZzrfHd0n2Pv4nSAz188b_Ls';

  @override
  void initState() {
    super.initState();
    if (!widget.isViewer) {
      _getCurrentLocation();
    }
  }

  Future<void> _getCurrentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition();
      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      setState(() {
        locationController.currentPosition.value = position;
        currentAddress =
            "${placemarks.first.street}, ${placemarks.first.locality}";
      });
    } catch (e) {
      print("Error getting location: $e");
    }
  }

  Future<void> _searchLocation() async {
    try {
      List<Location> locations =
          await locationFromAddress(searchController.text);
      if (locations.isNotEmpty) {
        Location location = locations.first;
        List<Placemark> placemarks = await placemarkFromCoordinates(
            location.latitude, location.longitude);
        setState(() {
          searchedLocation = LatLng(location.latitude, location.longitude);
          searchedAddress =
              "${placemarks.first.street}, ${placemarks.first.locality}";
        });
        mapController
            ?.animateCamera(CameraUpdate.newLatLngZoom(searchedLocation!, 15));
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Location not found')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                if (!widget.isViewer)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: searchController,
                      decoration: InputDecoration(
                        hintText: 'Enter search location...',
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.search),
                          onPressed: _searchLocation,
                        ),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                SizedBox(
                  height: 500,
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: widget.isViewer && widget.latitude != null
                          ? LatLng(widget.latitude!, widget.longitude!)
                          : const LatLng(0, 0),
                      zoom: 15,
                    ),
                    markers: locationController.markers.toSet(),
                    onMapCreated: (controller) => mapController = controller,
                    myLocationEnabled: !widget.isViewer,
                  ),
                ),
                if (!widget.isViewer)
                  Column(
                    children: [
                      if (locationController.currentPosition.value != null)
                        _buildLocationTile(
                          icon: Icons.my_location,
                          title: 'Send Current Location',
                          subtitle: currentAddress ?? 'Fetching...',
                          onTap: () {
                            Navigator.pop(context, {
                              'latitude': locationController
                                  .currentPosition.value!.latitude,
                              'longitude': locationController
                                  .currentPosition.value!.longitude,
                              'address': currentAddress,
                            });
                          },
                        ),
                      if (searchedLocation != null)
                        _buildLocationTile(
                          icon: Icons.location_on,
                          title: 'Send Searched Location',
                          subtitle: searchedAddress ?? 'Search for a location',
                          onTap: () {
                            Navigator.pop(context, {
                              'latitude': searchedLocation!.latitude,
                              'longitude': searchedLocation!.longitude,
                              'address': searchedAddress,
                            });
                          },
                        ),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.all(8.0),
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 5)
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Text(subtitle),
        onTap: onTap,
      ),
    );
  }
}
