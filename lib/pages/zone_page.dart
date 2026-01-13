import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:tracking_system/helper/UserData.dart';
import 'package:tracking_system/model/assign_area_model.dart' as area;
import 'package:tracking_system/model/assign_route_model.dart' as route;
import 'package:tracking_system/model/my_route_model.dart' as my_route;
import 'package:tracking_system/model/visit_model.dart';
import 'package:tracking_system/pages/take_picture_screen.dart';
import 'package:tracking_system/provider/attendence_provider.dart';
import 'package:tracking_system/provider/location_provider.dart';
import 'package:tracking_system/provider/route_plan_provider.dart';
import 'package:tracking_system/widgets/fft_widget.dart';
import '../camera_helper/camera.dart';
import '../model/store_model.dart';
import 'dart:io';

class ZonePage extends StatefulWidget {
  const ZonePage({Key key}) : super(key: key);

  @override
  _ZonePageState createState() => _ZonePageState();
}

class _ZonePageState extends State<ZonePage> {

  bool isInit = false;
  BitmapDescriptor storeIconRed;
  BitmapDescriptor storeIconGreen;
  BitmapDescriptor storeIconBlue;
  BitmapDescriptor checkIconGreen;
  BitmapDescriptor checkIconBlue;

  bool isLoading = false;
  File photoFile;

  Set<Marker> markers = {};
  final Set<Polyline> _polyline = {};
  static LatLng showLocation =
      LatLng(UserData.lat, UserData.long); //location to show in map

  GoogleMapController controller;

  LatLng initialCameraPosition = const LatLng(23.7970717, 90.410656);

  @override
  void initState() {
    //context.read<AttendanceProvider>().checkIn;
    getIcons();
    super.initState();
    context.read<RoutePlanProvider>().loadAllData();
    context.read<LocationProvider>().getUserLocation();
  }

  //get all data

  Future re_formate_map_data() async {
    for (var element in context.read<RoutePlanProvider>().routeList) {
      _polyline.add(getRoutePolylineData(element));
    }
    for (var element in context.read<RoutePlanProvider>().areaList) {
      _polyline.add(getAreaPolylineData(element));
    }
    for (var element in context.read<RoutePlanProvider>().storeList) {
      markers.add(getMarkerList(element));
    }

    for (var element in context.read<RoutePlanProvider>().checkList) {
      markers.add(getCheckInMarkerList(element));

      //_polyline.add(getCheckInPolylineData(element));
    }

    _polyline
        .add(getUserPolylineData(context.read<RoutePlanProvider>().myRoute));
  }

  // Charger image del Marker

  getIcons() async {
    storeIconRed = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(10, 10)),
      "assets/image/store_red.png",
    );
    storeIconGreen = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(10, 10)),
      "assets/image/store_green.png",
    );
    storeIconBlue = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(10, 10)),
      "assets/image/store_blue.png",
    );
    checkIconGreen = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(0, 0)),
      "assets/image/checkIn_green.png",
    );
    checkIconBlue = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(0, 0)),
      "assets/image/checkIn_blue.png",
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FFT(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text(
            "Map View",
          ),
        ),
        body: context.watch<RoutePlanProvider>().isLoading
            ? const Center(child: CircularProgressIndicator())
            : GoogleMap(
                //that needs a list<Polyline>
                polylines: _polyline,
                markers: markers,
                myLocationButtonEnabled: true,
                myLocationEnabled: true,
                // on below line specifying map type.
                mapType: MapType.normal,
                onLongPress: UserData.punchFromAnywhere
                    ? (latlong) {
                        showRioConfirmationDialog(context, latlong);
                      }
                    : null,
                // on below line setting compass enabled.
                compassEnabled: true,
                padding: const EdgeInsets.only(top: 520),
                onMapCreated: _onMapCreated,
                onCameraMoveStarted: () {
                  setState(() {});
                },
                initialCameraPosition: CameraPosition(
                  target: initialCameraPosition,
                  zoom: 14,
                ),
              ),
      ),
    );
  }

  Future<void> _onMapCreated(GoogleMapController controllerParam) async {
    await re_formate_map_data();
    setState(() {
      controller = controllerParam;
      // _setMapFitToTour(_polyline);
      moveToMyLocation();
    });
  }

  Polyline getRoutePolylineData(route.AssignRoute element) {
    return Polyline(
      polylineId: PolylineId(element.name),
      visible: true,
      //latlng is List<LatLng>
      points: getRouteSegment(element.geoLocation),
      width: 4,
      color: Colors.black,
    );
  }

  Polyline getAreaPolylineData(area.AssignArea element) {
    return Polyline(
      polylineId: PolylineId(element.name),
      visible: true,
      //latlng is List<LatLng>
      points: getAreaSegment(element.geoLocation),
      width: 4,
      color: Colors.deepOrange,
    );
  }

  Polyline getUserPolylineData(my_route.MyRouteModel element) {
    return Polyline(
      polylineId: PolylineId(element.name),
      visible: true,
      points: getMyLineSegment(element.geoLocation, element.type),
      width: 4,
      color: Colors.blue,
    );
  }

  Polyline getCheckInPolylineData(VisitModel visitModel) {
    String latLong = visitModel.punchedGeoLocation;
    //print(latLong);
    var parts = latLong.split(",");

    return Polyline(
      polylineId: PolylineId(visitModel.punchtime),
      visible: true,
      //latlng is List<LatLng>
      points: getCheckInSegment(parts),
      width: 4,
      color: Colors.deepOrange,
    );
  }

  List<LatLng> getMyLineSegment(
      List<my_route.GeoLocation> geoLocation, String type) {
    List<LatLng> segmentList2 = [];

    for (var element in geoLocation) {
      segmentList2
          .add(LatLng(double.parse(element.lat), double.parse(element.lon)));
    }

    if (segmentList2.isNotEmpty) {
      // print(segmentList.length);
      markers.add(Marker(
        //add first marker
        markerId: MarkerId(segmentList2.first.latitude.toString()),
        position: LatLng(segmentList2.first.latitude,
            segmentList2.first.longitude), //position of marker
        infoWindow: const InfoWindow(
          //popup info
          title: 'Starting point',
        ),
        icon: BitmapDescriptor.defaultMarker, //Icon for Marker
      ));
      markers.add(Marker(
        //add first marker
        markerId: MarkerId(segmentList2.last.latitude.toString()),
        position: LatLng(segmentList2.last.latitude,
            segmentList2.last.longitude), //position of marker
        infoWindow: const InfoWindow(
          //popup info
          title: 'End point',
        ),
        icon: BitmapDescriptor.defaultMarker, //Icon for Marker
      ));
    }

    return segmentList2;
  }

  List<LatLng> getRouteSegment(List<route.GeoLocation> geoLocation) {
    List<LatLng> segmentList = [];

    for (var element in geoLocation) {
      segmentList
          .add(LatLng(double.parse(element.lat), double.parse(element.lon)));
    }

    return segmentList;
  }

  List<LatLng> getAreaSegment(List<area.GeoLocation> geoLocation) {
    List<LatLng> segmentList2 = [];

    for (var element in geoLocation) {
      segmentList2
          .add(LatLng(double.parse(element.lat), double.parse(element.lon)));
    }
    return segmentList2;
  }

  List<LatLng> getCheckInSegment(List<String> geoLocation) {
    List<LatLng> segmentList3 = [];

    for (var element in geoLocation) {
      segmentList3
          .add(LatLng(double.parse(element[0]), double.parse(element[1])));
    }
    return segmentList3;
  }

  Marker getMarkerList(Store store) {
    return Marker(
      markerId: MarkerId(store.name),
      position: LatLng(double.parse(store.geoLocation.lat),
          double.parse(store.geoLocation.lon)), //position of marker

      infoWindow: InfoWindow(
        //popup info
        title: "Shop : " + store.name.toString() + "(${store.type})",
      ),

      onTap: () {
        showConfirmationDialog(context, store);
      },

      icon: store.status == 'NOT_CHECKED'
          ? storeIconRed
          : store.status == 'CHECK_IN'
              ? storeIconGreen
              : storeIconBlue, //Icon for Marker
    );
  }

  Marker getCheckInMarkerList(VisitModel visitModel) {
    String latLong = visitModel.punchedGeoLocation;
    //print(latLong);
    var parts = latLong.split(",");

    return Marker(
      markerId: MarkerId(visitModel.punchtime),
      position: LatLng(
          double.parse(parts[0]), double.parse(parts[1])), //position of marker
      infoWindow: InfoWindow(
        //popup info
        title: "CheckIn : + ${visitModel.punchStatus}",
      ),

      icon: visitModel.punchStatus != 'CHECK_IN'
          ? checkIconGreen
          : checkIconBlue, //Icon for Marker
    );
  }

  void showConfirmationDialog(BuildContext context, Store store) {
    // Create AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text('Are you in visit ${store.name}'),
      alignment: Alignment.center,
      actionsAlignment: MainAxisAlignment.spaceBetween,
      content: const SingleChildScrollView(
          child: Text('Are you sure to Check IN or Check Out ?')),
      actions: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 40,
          child: ElevatedButton(
            child: const Text("No"),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 40,
          child: ElevatedButton(
            child: const Text("Confirm"),
            onPressed: () async {
              Navigator.of(context).pop();
              await context.read<LocationProvider>().getUserLocation();
              if (context.read<LocationProvider>().userLocation == null) {
                return;
              }
              CameraDescription camera =
                  await MyCamera().getCamera(CameraLensDirection.front);
              bool status = await Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => TakePictureScreen(
                          onCapture: (file) async {
                            photoFile = File(
                              file.path,
                            );
                          },
                          camera: camera,
                        )),
              );

              if ((status != null && status) ||
                  TakePictureScreen.cameraProblem) {
                await context.read<AttendanceProvider>().attemptCheckIn(
                    context,
                    context.read<LocationProvider>().userAddress,
                    context.read<LocationProvider>().userLocation,
                    photoFile,
                    store.id.toString());
              }
            },
          ),
        ),
      ],
    );

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  void showRioConfirmationDialog(BuildContext context, var latLong) {
    // Create AlertDialog
    AlertDialog alert = AlertDialog(
      title: const Text(
          'Are you in visit here?'), //${_userAddress.first.addressLine}
      alignment: Alignment.center,
      actionsAlignment: MainAxisAlignment.spaceBetween,
      content: const SingleChildScrollView(
          child: Text('Are you sure to Check IN or Check Out ?')),
      actions: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 40,
          child: ElevatedButton(
            child: const Text("No"),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 40,
          child: ElevatedButton(
              child: const Text("Confirm"),
              onPressed: () async {
                Navigator.of(context).pop();

                await context.read<LocationProvider>().getUserLocation();
                if (context.read<LocationProvider>().userLocation == null) {
                  return;
                }

                CameraDescription camera =
                    await MyCamera().getCamera(CameraLensDirection.front);
                bool status = await Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => TakePictureScreen(
                            onCapture: (file) async {
                              photoFile = File(
                                file.path,
                              );
                            },
                            camera: camera,
                          )),
                );

                if ((status != null && status) ||
                    TakePictureScreen.cameraProblem) {
                  await context.read<AttendanceProvider>().attemptRioCheckIn(
                      context,
                      context.read<LocationProvider>().userAddress,
                      context.read<LocationProvider>().userLocation,
                      photoFile,
                      latLong.toString());
                }
              }),
        ),
      ],
    );

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  void _setMapFitToTour(Set<Polyline> p) {
    double minLat = p.first.points.first.latitude;
    double minLong = p.first.points.first.longitude;
    double maxLat = p.first.points.first.latitude;
    double maxLong = p.first.points.first.longitude;

    for (var poly in p) {
      for (var point in poly.points) {
        if (point.latitude < minLat) minLat = point.latitude;
        if (point.latitude > maxLat) maxLat = point.latitude;
        if (point.longitude < minLong) minLong = point.longitude;
        if (point.longitude > maxLong) maxLong = point.longitude;
      }
    }
    controller.moveCamera(CameraUpdate.newLatLngBounds(
        LatLngBounds(
            southwest: LatLng(minLat, minLong),
            northeast: LatLng(maxLat, maxLong)),
        20));
  }

  moveToMyLocation() {
    setState(() {
      controller.moveCamera(CameraUpdate.newLatLngZoom(
          LatLng(context.read<LocationProvider>().userLocation.latitude,
              context.read<LocationProvider>().userLocation.longitude),
          21));
    });
  }
}
