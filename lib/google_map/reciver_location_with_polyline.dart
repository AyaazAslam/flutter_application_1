// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// class ReceiverMapScreen extends StatefulWidget {
//   final LatLng senderLocation;
//   final LatLng receiverLocation;

//   const ReceiverMapScreen({
//     Key? key,
//     required this.senderLocation,
//     required this.receiverLocation,
//   }) : super(key: key);

//   @override
//   _ReceiverMapScreenState createState() => _ReceiverMapScreenState();
// }

// class _ReceiverMapScreenState extends State<ReceiverMapScreen> {
//   late GoogleMapController mapController;
//   Set<Polyline> polylines = {};

//   @override
//   void initState() {
//     super.initState();
//     _createPolylines();
//   }

//   void _createPolylines() {
//     Polyline polyline = Polyline(
//       polylineId: const PolylineId('route'),
//       color: Colors.blue,
//       points: [widget.senderLocation, widget.receiverLocation],
//       width: 5,
//     );

//     setState(() {
//       polylines.add(polyline);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: GoogleMap(
//         initialCameraPosition: CameraPosition(
//           target: widget.senderLocation,
//           zoom: 12,
//         ),
//         polylines: polylines,
//         markers: {
//           Marker(
//             markerId: const MarkerId('sender'),
//             position: widget.senderLocation,
//           ),
//           Marker(
//             markerId: const MarkerId('receiver'),
//             position: widget.receiverLocation,
//           ),
//         },
//         onMapCreated: (controller) {
//           setState(() {
//             mapController = controller;
//           });
//         },
//       ),
//     );
//   }
// }
