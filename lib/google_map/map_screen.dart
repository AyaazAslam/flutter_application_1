// import 'package:flutter/material.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:get/get.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:uuid/uuid.dart';

// import '../controllers/location_controller.dart';

// class MapScreen extends StatefulWidget {
//   final double? latitude;
//   final double? longitude;
//   final bool isViewer;

//   const MapScreen({
//     Key? key,
//     this.latitude,
//     this.longitude,
//     this.isViewer = false,
//   }) : super(key: key);

//   @override
//   State<MapScreen> createState() => _MapScreenState();
// }

// class _MapScreenState extends State<MapScreen> {
//   GoogleMapController? mapController;
//   final LocationController locationController = Get.put(LocationController());
//   TextEditingController searchController = TextEditingController();
//   String? currentAddress;
//   LatLng? searchedLocation;
//   String? searchedAddress;
//   String sessionToken = const Uuid().v4();
//   static const String googlePlacesApiKey =
//       'AIzaSyB0sppwm5PsZzrfHd0n2Pv4nSAz188b_Ls';

//   @override
//   void initState() {
//     super.initState();
//     if (!widget.isViewer) {
//       _getCurrentLocation();
//     }
//   }

//   Future<void> _getCurrentLocation() async {
//     try {
//       Position position = await Geolocator.getCurrentPosition();
//       List<Placemark> placemarks =
//           await placemarkFromCoordinates(position.latitude, position.longitude);
//       setState(() {
//         locationController.currentPosition.value = position;
//         currentAddress =
//             "${placemarks.first.street}, ${placemarks.first.locality}";
//       });
//     } catch (e) {
//       print("Error getting location: $e");
//     }
//   }

//   Future<void> _searchLocation() async {
//     try {
//       List<Location> locations =
//           await locationFromAddress(searchController.text);
//       if (locations.isNotEmpty) {
//         Location location = locations.first;
//         List<Placemark> placemarks = await placemarkFromCoordinates(
//             location.latitude, location.longitude);
//         setState(() {
//           searchedLocation = LatLng(location.latitude, location.longitude);
//           searchedAddress =
//               "${placemarks.first.street}, ${placemarks.first.locality}";
//           locationController.setSearchedLocation(searchedLocation!);
//         });
//         mapController
//             ?.animateCamera(CameraUpdate.newLatLngZoom(searchedLocation!, 15));
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Location not found')),
//       );
//     }
//   }

//   void _sendLocation(LatLng location, String address) {
//     // Here you would send the location to the receiver
//     // For now, we'll just print it
//     print("Sending location: $location, Address: $address");

//     // Navigate back with the selected location
//     Navigator.pop(context, {
//       'latitude': location.latitude,
//       'longitude': location.longitude,
//       'address': address,
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Stack(
//           children: [
//             Column(
//               children: [
//                 if (!widget.isViewer)
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: TextField(
//                       controller: searchController,
//                       decoration: InputDecoration(
//                         hintText: 'Enter search location...',
//                         suffixIcon: IconButton(
//                           icon: const Icon(Icons.search),
//                           onPressed: _searchLocation,
//                         ),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                       ),
//                     ),
//                   ),
//                 SizedBox(
//                   height: 500,
//                   child: GoogleMap(
//                     initialCameraPosition: CameraPosition(
//                       target: widget.isViewer && widget.latitude != null
//                           ? LatLng(widget.latitude!, widget.longitude!)
//                           : const LatLng(0, 0),
//                       zoom: 15,
//                     ),
//                     markers: locationController.markers.toSet(),
//                     onMapCreated: (controller) => mapController = controller,
//                     myLocationEnabled: !widget.isViewer,
//                   ),
//                 ),
//                 if (!widget.isViewer)
//                   Column(
//                     children: [
//                       if (locationController.currentPosition.value != null)
//                         _buildLocationTile(
//                           icon: Icons.my_location,
//                           title: 'Send Current Location',
//                           subtitle: currentAddress ?? 'Fetching...',
//                           onTap: () {
//                             if (locationController.currentPosition.value !=
//                                 null) {
//                               _sendLocation(
//                                 LatLng(
//                                   locationController
//                                       .currentPosition.value!.latitude,
//                                   locationController
//                                       .currentPosition.value!.longitude,
//                                 ),
//                                 currentAddress ?? 'No address found',
//                               );
//                             }
//                           },
//                         ),
//                       if (locationController.searchedLocation.value != null)
//                         _buildLocationTile(
//                           icon: Icons.location_on,
//                           title: 'Send Searched Location',
//                           subtitle: searchedAddress ?? 'Search for a location',
//                           onTap: () {
//                             if (locationController.searchedLocation.value !=
//                                 null) {
//                               _sendLocation(
//                                 locationController.searchedLocation.value!,
//                                 searchedAddress ?? 'No address found',
//                               );
//                             }
//                           },
//                         ),
//                     ],
//                   ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildLocationTile({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required VoidCallback onTap,
//   }) {
//     return Container(
//       margin: const EdgeInsets.all(8.0),
//       padding: const EdgeInsets.all(8.0),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: ListTile(
//         leading: Icon(icon, color: Colors.blue),
//         title: Text(title),
//         subtitle: Text(subtitle),
//         onTap: onTap,
//       ),
//     );
//   }
// }import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatefulWidget {
  final bool isViewer; // To determine if the screen is for viewing only
  final double? initialLatitude; // Initial latitude for viewer mode
  final double? initialLongitude; // Initial longitude for viewer mode

  const MapScreen({
    Key? key,
    this.isViewer = false,
    this.initialLatitude,
    this.initialLongitude,
  }) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _mapController;
  final TextEditingController _searchController = TextEditingController();
  LatLng? _currentLocation;
  LatLng? _searchedLocation;
  String? _currentAddress;
  String? _searchedAddress;
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};

  @override
  void initState() {
    super.initState();
    if (!widget.isViewer) {
      _getCurrentLocation();
    } else if (widget.initialLatitude != null &&
        widget.initialLongitude != null) {
      _currentLocation =
          LatLng(widget.initialLatitude!, widget.initialLongitude!);
      _addMarker(_currentLocation!, "Initial Location");
    }
  }

  // Get the user's current location
  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Location services are disabled.')),
        );
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Location permissions are denied')),
          );
          return;
        }
      }

      Position position = await Geolocator.getCurrentPosition();
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      setState(() {
        _currentLocation = LatLng(position.latitude, position.longitude);
        _currentAddress =
            "${placemarks.first.street}, ${placemarks.first.locality}";
        _addMarker(_currentLocation!, "Current Location");
      });

      _mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(_currentLocation!, 15),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error getting location: $e')),
      );
    }
  }

  // Search for a location using an address
  Future<void> _searchLocation() async {
    try {
      List<Location> locations =
          await locationFromAddress(_searchController.text);
      if (locations.isNotEmpty) {
        Location location = locations.first;
        List<Placemark> placemarks = await placemarkFromCoordinates(
          location.latitude,
          location.longitude,
        );

        setState(() {
          _searchedLocation = LatLng(location.latitude, location.longitude);
          _searchedAddress =
              "${placemarks.first.street}, ${placemarks.first.locality}";
          _addMarker(_searchedLocation!, "Searched Location");
        });

        _mapController?.animateCamera(
          CameraUpdate.newLatLngZoom(_searchedLocation!, 15),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Location not found')),
      );
    }
  }

  // Add a marker to the map
  void _addMarker(LatLng position, String markerId) {
    setState(() {
      _markers.add(
        Marker(
          markerId: MarkerId(markerId),
          position: position,
          infoWindow: InfoWindow(title: markerId),
        ),
      );
    });
  }

  // Send the selected location back to the previous screen
  void _sendLocation(LatLng location, String address) {
    Navigator.pop(context, {
      'latitude': location.latitude,
      'longitude': location.longitude,
      'address': address,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Google Map Screen'),
      ),
      body: Column(
        children: [
          if (!widget.isViewer)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Enter address...',
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: _searchLocation,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          Expanded(
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: _currentLocation ?? const LatLng(0, 0),
                zoom: 15,
              ),
              markers: _markers,
              polylines: _polylines,
              onMapCreated: (controller) => _mapController = controller,
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
            ),
          ),
          if (!widget.isViewer)
            Column(
              children: [
                if (_currentLocation != null)
                  ListTile(
                    leading: const Icon(Icons.my_location, color: Colors.blue),
                    title: const Text('Send Current Location'),
                    subtitle: Text(_currentAddress ?? 'Fetching address...'),
                    onTap: () {
                      _sendLocation(_currentLocation!, _currentAddress!);
                    },
                  ),
                if (_searchedLocation != null)
                  ListTile(
                    leading: const Icon(Icons.location_on, color: Colors.red),
                    title: const Text('Send Searched Location'),
                    subtitle: Text(_searchedAddress ?? 'No address found'),
                    onTap: () {
                      _sendLocation(_searchedLocation!, _searchedAddress!);
                    },
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
