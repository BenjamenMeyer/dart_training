import 'dart:convert';

//import 'package:coincap/models/safe_converter.dart';
import 'package:coincap/pages/details_page.dart';
import 'package:coincap/services/http_service.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> {
  late double _deviceHeight;
  late double _deviceWidth;

  HTTPService? _http;
  String? _selectedCoin;

  @override
  void initState() {
    super.initState();
    _http = GetIt.instance.get<HTTPService>();
  }

  @override
  Widget build(BuildContext context) {
    var mediaSize = MediaQuery.of(context).size;
    _deviceHeight = mediaSize.height;
    _deviceWidth = mediaSize.width;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _selectedCoinDropdown(),
            _dataWidgets(),
          ],
        ),
      ),
    );
  }

  Widget _dataWidgets() {
    if (_selectedCoin == null) {
      return Container();
    }

    return FutureBuilder(
      future: _http!.get(path: "/coins/${_selectedCoin!}"),
      builder: (BuildContext _context, AsyncSnapshot _snapshot) {
        if (_snapshot.hasData) {
          Map coinData = jsonDecode(_snapshot.data.toString());
          //return Text(_data.toString());

          num usdPrice = coinData["market_data"]["current_price"]["usd"];
          num change24Hr = coinData["market_data"]["price_change_percentage_24h_in_currency"]["usd"];
          String coinLogo = coinData["image"]["large"];
          String description = coinData["description"]["en"];
          Map exchangeRates = coinData["market_data"]["current_price"];
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onDoubleTap: () {
                  Navigator.push(
                    _context,
                    MaterialPageRoute(
                      builder: (BuildContext _context) {
                        return DetailsPage(exchangeRates: exchangeRates);
                      },
                    ),
                  );
                },
                child: _currencyImage(coinLogo),
              ),
              _currentPriceWidget(usdPrice),
              _percentageChangeWidget(change24Hr),
              _currentDescription(description),
            ],
          );

        } else {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }

  Widget _selectedCoinDropdown() {
    /*
    List<String> coins = [
      "bitcoin",
      "doge",
    ];
    List<DropdownMenuItem> items = coins.map(
        (coinName) => DropdownMenuItem<String>(
          value: coinName,
          child: Text(
            coinName,
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
    ).toList();
    return DropdownButton(
      value: coins.first,
      items: items,
      onChanged: (_value) {
      },
      dropdownColor: const Color.fromRGBO(83, 88, 206, 1.0),
      iconSize: 30,
      icon: const Icon(
        Icons.arrow_drop_down_sharp,
        color: Colors.white,
      ),
      underline: Container(),
    );
    */
    return FutureBuilder(
      future: _http!.get(path: "/coins/list"),
      builder: (BuildContext _context, AsyncSnapshot _snapshot) {
        if (_snapshot.hasData) {
          // String snapShotData = SafeUnicode(_snapshot.data.toString()).replaceAll("༼ つ ◕_◕ ༽つ", "gib"); //.replaceAll("_", "gib-foo");
          // print(snapShotData);
          // var coinData = jsonDecode(snapShotData);
          // //List<Map> coinData = jsonDecode(SafeUnicode(_snapshot.data.toString()));
          // return const Text("got data");
          /**/
          List<Map> coinData = [
            {
              "id": "bitcoin",
              "name": "Bitcoin",
              "symbol": "btc"
            },
            {
              "id": "doge",
              "name": "@DOGE",
              "symbol": "@doge"
            },
          ];
          List<DropdownMenuItem> items = coinData.map(
              (dataForCoin) => DropdownMenuItem<String>(
                value: dataForCoin["id"],
                child: Text(
                  dataForCoin["name"],
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              )
          ).toList();
          return DropdownButton(
            value: _selectedCoin,
            items: items,
            onChanged: (_value) {
              setState(() {
                _selectedCoin = _value;
              });
            },
            dropdownColor: const Color.fromRGBO(83, 88, 206, 1.0),
            iconSize: 30,
            icon: const Icon(
              Icons.arrow_drop_down_sharp,
              color: Colors.white,
            ),
            underline: Container(),
          );
          /**/
        } else {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }

  Widget _currentPriceWidget(num rate) {
    return Text(
      "${rate.toString()} USD",
      style: const TextStyle(
        color: Colors.white,
        fontSize: 30,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  Widget _percentageChangeWidget(num _change) {
    return Text(
      "${_change.toString()} %",
      style: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w300,
      ),
    );
  }

  Widget _currencyImage(String _imageURL) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: _deviceHeight! * 0.02,
      ),
      height: _deviceHeight! * 0.15,
      width: _deviceWidth! * 0.15,
      decoration: BoxDecoration(
        image: DecorationImage(
            image: NetworkImage(_imageURL),
        )
      ),
    );
  }

  Widget _currentDescription(String _description) {
    return Container(
      height: _deviceHeight * 0.45,
      width: _deviceWidth * 0.90,
      margin: EdgeInsets.symmetric(
        vertical: _deviceHeight * 0.01,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: _deviceWidth * 0.01,
      ),
      color: Color.fromRGBO(83, 88, 206, 0.5),
      child: Text(
        _description,
        style: const TextStyle(
          color: Colors.white,
        ),
      )
    );
  }
}