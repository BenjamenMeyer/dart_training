import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../widgets/finstagram_title.dart';

class RegisterPage extends StatefulWidget {

  @override
  State<StatefulWidget> createState() {
    return _registerPageState();
  }
}

class _registerPageState extends State<RegisterPage> {
  late double _deviceHeight;
  late double _deviceWidth;
  bool _hidePassword = true;

  final int _minPasswordLength = 15;
  final GlobalKey<FormState> _registrationFormKey = GlobalKey<FormState>();

  String? _name;
  String? _username;
  String? _password;
  File? _profileImageFile;

  @override
  Widget build(BuildContext context) {
    var mediaSize = MediaQuery.of(context).size;
    _deviceWidth = mediaSize.width;
    _deviceHeight = mediaSize.height;


    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: _deviceWidth * 0.05,
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                FinstagramTitleWidget(),
                _profileImageWidget(),
                _registrationForm(),
                _registerButton(),
                _returnToLogin(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _registerButton() {
    return MaterialButton(
      onPressed: () {
        _registerUser();
      },
      minWidth: _deviceWidth * 0.50,
      height: _deviceHeight * 0.06,
      color: Colors.red,
      child: const Text(
        "Register",
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w400,
        ),
      )
    );
  }

  Widget _registrationForm() {
    return Container(
      height: _deviceHeight * 0.30,
      child: Form(
        key: _registrationFormKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _registerName(),
            _registerUsername(),
            _registerPassword(),
          ],
        )
      ),
    );
  }

  Widget _profileImageWidget() {
    var _imageProvider = _profileImageFile != null ? FileImage(_profileImageFile!) : NetworkImage("https://i.pravatar.cc/300");
    return GestureDetector(
      onTap: () {
        FilePicker.platform.pickFiles(
          type: FileType.image,
        ).then(
            (_value) {
              setState(() {
                _profileImageFile = File(
                    _value!.files.first.path!,
                );
              });
            }
        );
      },
      child: Container(
        height: _deviceHeight * 0.15,
        width: _deviceWidth * 0.15,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: _imageProvider as ImageProvider,
          ),
        ),
      ),
    );
  }

  Widget _registerName() {
    return TextFormField(
      decoration: const InputDecoration(
        hintText: "Name...",
      ),
      validator: (_value)  => _value!.length > 0 ? null : "Please enter your name",
      onSaved: (_value) {
        setState(() {
          _name = _value;
        });
      },
    );
  }

  Widget _registerUsername() {
    return TextFormField(
      decoration: const InputDecoration(
        hintText: "Email or Username...",
      ),
      onSaved: (_value) {
        setState(() {
          _username = _value;
        });
      },
      validator: (_value) {
        //email validation
        bool _result = _value!.contains(
          RegExp(
              r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$"),
        );

        return _result ? null : "Invalid username";
      },
    );
  }

  Widget _registerPassword() {
    return TextFormField(
      obscureText: _hidePassword,
      decoration: InputDecoration(
        hintText: "Password...",
        suffixIcon: IconButton(
          icon: Icon(
            _hidePassword ? Icons.visibility_off : Icons.visibility,
          ),
          onPressed: () {
            setState(() {
              _hidePassword = !_hidePassword;
            });
          },
        ),

      ),
      onSaved: (_value) {
        setState(() {
          _password = _value;
        });
      },
      validator: (_value) => _value!.length >= _minPasswordLength ? null : "Invalid password (less than $_minPasswordLength characters)",
    );
  }

  Widget _returnToLogin() {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child: const Text(
          "Login",
          style: TextStyle(
            color: Colors.blue,
            fontSize: 15,
            fontWeight: FontWeight.w200,
          )
      ),
    );
  }

  void _registerUser() {
    if (_registrationFormKey.currentState!.validate() && _profileImageFile != null) {
      _registrationFormKey.currentState!.save();
    } else if (_profileImageFile == null) {
      // alert user to select a profile image
    }
  }
}