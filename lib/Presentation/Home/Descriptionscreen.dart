import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:marriagehallbooking/Presentation/Bookingscreen/calenderbookingscreen.dart';
import 'package:marriagehallbooking/Presentation/Home/Homescreen.dart';
import 'package:marriagehallbooking/Presentation/Payment/paymentscreen.dart';
import 'package:marriagehallbooking/Utils/CustomButton.dart';
import 'package:marriagehallbooking/Utils/app_text_style.dart';

class ItemDetailScreen extends StatefulWidget {
  final Item item;

  ItemDetailScreen({required this.item, Key? key}) : super(key: key);

  @override
  State<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen> {
  final List<String> imagePaths = [
    'assets/MarriageHall_1.jpg',
    'assets/MH2.jpg',
    'assets/MH3.jpg',
    'assets/MH4.jpg',
  ];

  bool isExpanded = false;
  bool isFavorite = false;

  final int trimLines = 3;

  // Position? _currentPosition;

  // String _locationMessage = 'Fetching location...';
  // @override
  // void initState() {
  //   super.initState();
  //   _determinePosition();
  // }

  // Future<void> _determinePosition() async {
  //   bool serviceEnabled;
  //   LocationPermission permission;

  //   // Check if location services are enabled
  //   serviceEnabled = await Geolocator.isLocationServiceEnabled();
  //   if (!serviceEnabled) {
  //     setState(() {
  //       _locationMessage = 'Location services are disabled.';
  //     });
  //     return;
  //   }

  //   permission = await Geolocator.checkPermission();
  //   if (permission == LocationPermission.denied) {
  //     permission = await Geolocator.requestPermission();
  //     if (permission == LocationPermission.denied) {
  //       setState(() {
  //         _locationMessage = 'Location permissions are denied';
  //       });
  //       return;
  //     }
  //   }

  //   if (permission == LocationPermission.deniedForever) {
  //     setState(() {
  //       _locationMessage = 'Location permissions are permanently denied.';
  //     });
  //     return;
  //   }

  //   Position position = await Geolocator.getCurrentPosition(
  //     desiredAccuracy: LocationAccuracy.high,
  //   );
  //   setState(() {
  //     _currentPosition = position;
  //     _locationMessage =
  //         'Lat: ${position.latitude.toStringAsFixed(5)}, Lng: ${position.longitude.toStringAsFixed(5)}';
  //   });
  // }

  //GoogleMapController? _mapController;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    // LatLng initialPosition = _currentPosition != null
    //     ? LatLng(_currentPosition!.latitude, _currentPosition!.longitude)
    //     : LatLng(20.5937, 78.9629);

    return Scaffold(
      body: SingleChildScrollView(
        //padding: EdgeInsets.all(size.height * 0.02),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CarouselSlider(
              options: CarouselOptions(
                height: size.height * 0.3,
                enlargeCenterPage: true,
                enableInfiniteScroll: false,
                viewportFraction: 1,
                autoPlay: false,
              ),
              items: imagePaths.map((imagePath) {
                return Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        imagePath,
                        width: double.infinity,
                        height: size.height * 0.3,
                        fit: BoxFit.cover,
                      ),
                    ),

                    // Overlay for Favorite & Rating
                    Positioned(
                      top: size.width * 0.02,
                      right: size.width * 0.02,
                      bottom: size.width * 0.2,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // Favorite Icon
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: IconButton(
                              icon: Icon(
                                 isFavorite ? Icons.favorite : Icons.favorite_border,
                                color: Colors.white,
                                size: 24,
                              ),
                              onPressed: () {
                                setState(() => isFavorite = !isFavorite);

                          if (isFavorite) {
                            FavoriteData.favoriteItems.add(widget.item);
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text(
                                  '${widget.item.title} added to favorites'),
                              backgroundColor: Colors.green,
                            ));
                          } else {
                            FavoriteData.favoriteItems.remove(widget.item);
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text(
                                  '${widget.item.title} removed from favorites'),
                              backgroundColor: Colors.red,
                            ));
                          }
                              },
                            ),
                          ),
                          SizedBox(width: size.width * 0.02),

                          // Rating Container
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.02,
                              vertical: size.width * 0.01,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.star, color: Colors.amber, size: 16),
                                SizedBox(width: size.width * 0.02),
                                Text(
                                  "4.5", // dynamic rating value
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),

            SizedBox(height: size.height * 0.02),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.height * 0.02),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.item.title,
                    style: AppTextStyles.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: size.height * 0.01),
                  Row(
                    children: [
                      Icon(Icons.location_on_rounded, color: Colors.green),
                      Text(
                        widget.item.address,
                        softWrap: true,
                        maxLines: null,
                        overflow: TextOverflow.visible,
                        style: AppTextStyles.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: size.height * 0.01),
                  Row(
                    children: [
                      Headingtext('Gallery Photos'),
                      Spacer(),
                      GestureDetector(
                        onTap: () {},
                        child: Text(
                          'See All',
                          style: AppTextStyles.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: size.height * 0.01),
                  buildImageList(size),
                  SizedBox(height: size.height * 0.01),
                  Headingtext('Details'),
                  SizedBox(height: size.height * 0.01),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.05,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        imgtext(size, 'Hall', 'assets/love.png'),

                        imgtext(size, ' 6 Rooms', 'assets/bed.png'),

                        imgtext(size, ' 4 Bathrooms', 'assets/bath.png'),

                        imgtext(size, 'Square', 'assets/square.png'),
                      ],
                    ),
                  ),
                  SizedBox(height: size.height * 0.01),
                  Headingtext('Decription'),

                  SizedBox(height: size.height * 0.01),
                  Text(
                    widget.item.desc,
                    style: AppTextStyles.poppins(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),

                  SizedBox(height: size.height * 0.01),
                  Headingtext('Facilities'),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.05,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        imgtext(size, 'Wifi', 'assets/wifi.png'),

                        imgtext(size, ' Gardern', 'assets/garderner.png'),

                        imgtext(size, ' Parking', 'assets/parking.png'),

                        imgtext(size, 'Restaurant', 'assets/Restaurant.png'),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.05,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        imgtext(size, 'Branding', 'assets/brand.png'),

                        imgtext(size, ' Security', 'assets/security.png'),

                        imgtext(size, 'Safety', 'assets/safety.png'),

                        imgtext(size, 'Guest Area', 'assets/guestarea.png'),
                      ],
                    ),
                  ),
                  SizedBox(height: size.height * 0.01),
                  Headingtext('Location'),
                  // Padding(
                  //   padding: EdgeInsets.symmetric(
                  //     horizontal: size.height * 0.02,
                  //   ),
                  //   child: Row(
                  //     children: [
                  //       Icon(Icons.location_on_rounded, color: Colors.green),
                  //       SizedBox(width: 6),
                  //       Expanded(
                  //         child: Text(
                  //           _locationMessage,
                  //           style: AppTextStyles.poppins(
                  //             fontSize: 10,
                  //             fontWeight: FontWeight.w500,
                  //             color: Colors.grey,
                  //           ),
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  //google
                  // Container(
                  //   height: size.height * 0.3,
                  //   margin: EdgeInsets.symmetric(
                  //     horizontal: size.height * 0.02,
                  //   ),
                  //   decoration: BoxDecoration(
                  //     borderRadius: BorderRadius.circular(12),
                  //     border: Border.all(color: Colors.grey.shade300),
                  //   ),
                  //   child: GoogleMap(
                  //     onMapCreated: (controller) {
                  //       _mapController = controller;
                  //     },
                  //     initialCameraPosition: CameraPosition(
                  //       target: initialPosition,
                  //       zoom: 14,
                  //     ),
                  //     markers: _currentPosition != null
                  //         ? {
                  //             Marker(
                  //               markerId: MarkerId('current_location'),
                  //               position: initialPosition,
                  //               infoWindow: InfoWindow(
                  //                 title: 'Current Location',
                  //               ),
                  //             ),
                  //           }
                  //         : {},
                  //     myLocationEnabled: true,
                  //     myLocationButtonEnabled: true,
                  //   ),
                  // ),
                   Custombutton(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>BookingScreen (),
                      ),
                    );
                  },
                  text: 'Book now',
                  color: Colors.green,
                  height: size.height * 0.06,
                  fontsize: 14,
                  textclr: Colors.white,
                  fontweight: FontWeight.w600,
                ),
                ],
              ),
            ),
            // Add any other details/widgets here
          ],
        ),
      ),
    );
  }

  Headingtext(String title) {
    return Text(
      title,
      style: AppTextStyles.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
    );
  }

  imgtext(Size size, String text1, String img) {
    return Column(
      children: [
        Image.asset(
          img,
          //'assets/square.png',
          height: size.height * 0.08,
          width: size.width * 0.12,
          color: Colors.green,
        ),
        Text(
          text1,
          style: AppTextStyles.poppins(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  buildImageList(Size size) {
    return SizedBox(
      height: size.height * 0.15, 
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: imagePaths.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: size.height * 0.01),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                imagePaths[index],
                fit: BoxFit.cover,
                width: size.width * 0.3,
                height: size.height * 0.15,
              ),
            ),
          );
        },
      ),
    );
  }
}
