import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../../../core/ui/helpers/messages.dart';
import '../../../core/ui/helpers/size_extensions.dart';
import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';
import '../../../core/ui/widgets/sisteminha_app_button.dart';
import '../../../models/location_model.dart';
import '../producer_management_controller.dart';

class LocationDetailProducerPage extends StatefulWidget {
  const LocationDetailProducerPage({super.key});

  @override
  State<LocationDetailProducerPage> createState() =>
      _LocationDetailProducerPageState();
}

class _LocationDetailProducerPageState extends State<LocationDetailProducerPage>
    with Messages {
  final _locationEC = TextEditingController();
  final _latEC = TextEditingController();
  final _lngEC = TextEditingController();
  final _currentMarker = ValueNotifier<Marker?>(null);
  GoogleMapController? _mapController;
  LocationModel? _newLocation;

  @override
  void initState() {
    super.initState();

    final location = context.read<ProducerManagementController>().location!;

    _locationEC.text = location.address;
    _latEC.text = location.latitude.toString();
    _lngEC.text = location.longitude.toString();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateMarker(LocationModel(
        address: location.address,
        latitude: location.latitude,
        longitude: location.longitude,
      ));
    });
  }

  @override
  void dispose() {
    _locationEC.dispose();
    _latEC.dispose();
    _lngEC.dispose();
    _currentMarker.dispose();
    super.dispose();
  }

  Future<void> _onTap(LatLng position) async {
    final location = await _getAddressFromLatLng(position);

    _updateMarker(location);
  }

  Future<LocationModel> _getAddressFromLatLng(LatLng position) async {
    final placemark = await Geocoding().placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );
    final place = placemark.first;
    final address =
        '${place.thoroughfare ?? ''} ${place.subThoroughfare ?? ''}';

    _newLocation = LocationModel(
      address: address,
      latitude: position.latitude,
      longitude: position.longitude,
    );

    return _newLocation!;
  }

  void _updateMarker(LocationModel location) {
    _currentMarker.value = Marker(
      markerId: MarkerId('${location.latitude},${location.longitude}'),
      position: LatLng(location.latitude, location.longitude),
      infoWindow: InfoWindow(
        title: location.address,
        snippet: '${location.latitude}, ${location.longitude}',
      ),
    );

    _locationEC.text = location.address;
    _latEC.text = location.latitude.toString();
    _lngEC.text = location.longitude.toString();
    _newLocation = location;

    if (_mapController != null) {
      _mapController!.animateCamera(
        CameraUpdate.newLatLngZoom(
            LatLng(location.latitude, location.longitude), 16),
      );
    }
  }

  Future<void> _searchByCoordinates() async {
    final lat = double.tryParse(_latEC.text);
    final lng = double.tryParse(_lngEC.text);

    if (lat == null || lng == null) {
      showError('Latitude ou Longitude inválida');

      return;
    }

    final location = await _getAddressFromLatLng(LatLng(lat, lng));

    _updateMarker(location);
  }

  @override
  Widget build(BuildContext context) {
    final location = context.read<ProducerManagementController>().location!;

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: context.percentHeight(.08),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              'Confirme sua localização',
              style: TextStyles.i.textBold.copyWith(
                color: ColorsApp.i.primary,
                fontSize: 22,
              ),
            ),
          ),
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: _currentMarker,
              builder: (_, markerValue, __) {
                return GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: LatLng(location.latitude, location.longitude),
                    zoom: 16,
                  ),
                  onMapCreated: (controller) => _mapController = controller,
                  markers: markerValue != null
                      ? {
                          markerValue,
                        }
                      : {
                          Marker(
                            markerId: const MarkerId('LocationID'),
                            position:
                                LatLng(location.latitude, location.longitude),
                            infoWindow: InfoWindow(
                              title: location.address,
                              snippet:
                                  '${location.latitude}, ${location.longitude}',
                            ),
                          ),
                        },
                  onTap: _onTap,
                );
              },
            ),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _latEC,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                            decimal: true,
                          ),
                          decoration:
                              const InputDecoration(labelText: 'Latitude'),
                          onTapOutside: (_) => FocusScope.of(context).unfocus(),
                        ),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: TextFormField(
                          controller: _lngEC,
                          keyboardType: const TextInputType.numberWithOptions(
                            signed: true,
                            decimal: true,
                          ),
                          decoration:
                              const InputDecoration(labelText: 'Longitude'),
                          onTapOutside: (_) => FocusScope.of(context).unfocus(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  SisteminhaAppButton(
                    onPressed: _searchByCoordinates,
                    label: 'Buscar',
                    width: context.screenWidth,
                    backgroundColor: ColorsApp.i.secondary,
                    borderSide: BorderSide(
                      color: ColorsApp.i.blue400,
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  TextFormField(
                    controller: _locationEC,
                    readOnly: true,
                    decoration: const InputDecoration(labelText: 'Endereço'),
                    onTapOutside: (_) => FocusScope.of(context).unfocus(),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  SisteminhaAppButton(
                    onPressed: () {
                      if (_newLocation != null) {
                        context.read<ProducerManagementController>().location =
                            _newLocation;
                      }

                      Navigator.of(context).pop(_locationEC.text);
                    },
                    label: 'Salvar',
                    width: context.screenWidth,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
