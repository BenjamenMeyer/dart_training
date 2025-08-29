import 'package:flutter/material.dart';
import 'package:gomoon/widgets/custom_dropdown_button.dart';

class HomePage extends StatelessWidget {
  late double _deviceWidth;
  late double _deviceHeight;
  HomePage({Key? key}): super(key: key);

  @override
  Widget build(BuildContext context) {
    var mediaSize = MediaQuery.of(context).size;
    _deviceHeight = mediaSize.height;
    _deviceWidth = mediaSize.width;
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            _lowerLayer(),
            Align(
              alignment: Alignment.centerRight,
              child: _astroImageWidget(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _lowerLayer() {
    return Container(
      height: _deviceHeight,
      width: _deviceWidth,
      padding: EdgeInsets.symmetric(
        horizontal: _deviceWidth * 0.05,
        // vertical: _deviceHeight * 0.05,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageTitle(),
          _bookRideWidget(),
        ],
      ),
    );
  }

  Widget _pageTitle() {
    return Container(
      child: Text(
          "#GoMoon",
          style: TextStyle(
            color: Colors.white,
            fontSize: 70,
            fontWeight: FontWeight.w800,
          ),
      ),
    );
  }

  Widget _astroImageWidget() {
    return Container(
      height: _deviceHeight * 0.50,
      width: _deviceWidth * 0.65,
      decoration: const BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.contain,
            image: AssetImage(
              "assets/images/astro_moon.png",
            ),
          )
      ),
    );
  }

  Widget _bookRideWidget() {
    return Container(
      height: _deviceHeight * 0.25,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _destinationDropDowWidget(),
          _travellersInformationWidget(),
          _rideButton(),
        ],
      ),
    );
  }

  Widget _destinationDropDowWidget() {
    const List<String> _items = [
      'James Webb Station',
      'Hubble Telescope',
      'International Space Station',
    ];
    return CustomDropdownButtonClass(values: _items, width: _deviceWidth);
  }

  Widget _travellersInformationWidget() {
    const items = [
      '1',
      '2',
      '3',
      '4',
    ];
    const classes = [
      'Economy',
      'Business',
      'First Class',
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CustomDropdownButtonClass(values: items, width: _deviceWidth * 0.4),
        CustomDropdownButtonClass(values: classes, width: _deviceWidth *.45),
      ],
    );
  }

  Widget _rideButton() {
    return Container(
      margin: EdgeInsets.only(
        bottom: _deviceHeight * 0.001,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),

      ),
      width: _deviceWidth,
      child: MaterialButton(
        onPressed: () {},
        child: const Text(
          "Book Ride",
          style: TextStyle(
            color: Colors.black,
          ),
        ),
      ),
    );
  }
}