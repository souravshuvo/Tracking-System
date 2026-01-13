import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tracking_system/helper/toaster.dart';
import 'package:tracking_system/provider/user_provider.dart';
import 'package:tracking_system/widgets/fft_widget.dart';
import '../constants.dart';
import '../helper/UserData.dart';
import '../widgets/developer_info.dart';
import '../widgets/squre_round_widget.dart';
import 'package:device_info_plus/device_info_plus.dart';

class Login extends StatefulWidget {
  static const String routeName = '/';

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> with TickerProviderStateMixin {
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  String errMsg = '';
  AnimationController animationController;
  Animation<AlignmentGeometry> _align;
  Animation<double> _opacity;
  bool isLoad = false;
  String device_info = '';
  String device_id = '';
  DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

  getDataFromServer() async {
    context.read<UserProvider>();
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      device_id = androidInfo.id;
      device_info =
          "Brand: ${androidInfo.brand},Model: ${androidInfo.model},OS build: ${androidInfo.version.release}";

      //print(device_info);
    }
    // else if (Platform.isIOS) {
    //   IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
    // }
  }

  @override
  initState() {
    UserData.init();
    getDataFromServer();
    // nameController.text = "shuvo@dxsoft.com.bd";
    // passwordController.text = "12345678";

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _align = AlignmentGeometryTween(
            begin: Alignment.bottomCenter, end: Alignment.center)
        .animate(animationController);
    _opacity = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.5, 1),
        reverseCurve: const Interval(0.5, 1.0)));

    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        //if login then go for home
        if (UserData.isLogin == true) {
          Navigator.pushReplacementNamed(context, '/bottom_nav_bar');
        } else {
          isLoad = true;
          animationController.forward();
        }
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onWillPop,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: FFT(
          child: Container(
            decoration: !isLoad
                ? const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/image/background.png"),
                      fit: BoxFit.cover,
                    ),
                  )
                : const BoxDecoration(),
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  flex: 1,
                  child: AnimatedBuilder(
                      animation: _align,
                      builder: (context, child) {
                        return Align(
                            alignment: _align.value, //use the align value
                            child: child);
                      },
                      child: const SqureRoundLogo()),
                ),
                Expanded(
                  child: FadeTransition(
                    opacity: _opacity,
                    child: LoginForm(
                      nameController: nameController,
                      passwordController: passwordController,
                      userProvider: context.read<UserProvider>(),
                      device_id: device_id,
                      device_info: device_info,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        persistentFooterButtons: const [
          DeveloperInfo(),
        ],
      ),
    );
  }

  Future<bool> onWillPop() async {
    return (await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Are you sure?'),
            content: const Text('Do you want to exit an App'),
            actions: <Widget>[
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('No'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Yes'),
              ),
            ],
          ),
        )) ??
        false;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    //  nameController.dispose();
    //  passwordController.dispose();
     animationController.dispose();
    super.dispose();
  }
}

class LoginForm extends StatefulWidget {
  const LoginForm({
    Key key,
    @required this.nameController,
    @required this.passwordController,
    @required UserProvider userProvider,
    this.device_id,
    this.device_info,
  })  : _userProvider = userProvider,
        super(key: key);

  final TextEditingController nameController;
  final TextEditingController passwordController;
  final UserProvider _userProvider;
  final String device_id, device_info;


  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  //final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _passwordVisible = false;

  // @override
  // void dispose() {
  //   // TODO: implement dispose
  //   widget.nameController.dispose();
  //   widget.passwordController.dispose();
  //   super.dispose();
  // }


  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ListTile(
            title: Center(
                child: Text(
              'Welcome to DX FFT',
              style: txtHeadlineStyle,
            )),
            subtitle: Center(
                child: Text(
              'Field force solution',
              style: txtHeadline2Style,
            )),
          ),
          Form(
            key: _formKey,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(30, 10, 30, 10),
                  child: TextFormField(
                    controller: widget.nameController,
                    validator: (value) =>
                        value.isEmpty ? 'User id cannot be blank' : null,
                    decoration: InputDecoration(
                      labelText: "User Id",
                      suffixIcon: const Icon(Icons.account_circle),
                      fillColor: Theme.of(context).primaryColor,
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Theme.of(context).primaryColor, width: 2.0),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Theme.of(context).primaryColor, width: 2.0),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(30, 10, 30, 10),
                  child: TextFormField(
                    obscureText: !_passwordVisible,
                    controller: widget.passwordController,
                    validator: (value) =>
                        value.isEmpty ? 'Password cannot be blank' : null,
                    decoration: InputDecoration(
                      labelText: "Password",
                      suffixIcon: IconButton(
                        icon: Icon(
                          // Based on passwordVisible state choose the icon
                          _passwordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Theme.of(context).primaryColorDark,
                        ),
                        onPressed: () {
                          // Update the state i.e. toogle the state of passwordVisible variable
                          setState(() {
                            _passwordVisible = !_passwordVisible;
                          });
                        },
                      ),
                      fillColor: Theme.of(context).primaryColor,
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Theme.of(context).primaryColor, width: 2.0),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Theme.of(context).primaryColor, width: 2.0),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(30, 10, 30, 10),
            height: 70,
            child: ElevatedButton(
              child: const Text(
                'Login',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              onPressed: () async {
                final FormState form = _formKey.currentState;

                if (form.validate()) {
                  var email = widget.nameController.text;
                  var password = widget.passwordController.text;

                  final user = await widget._userProvider.attemptLogIn(context,
                      email, password, widget.device_id, widget.device_info);
                  //print(user.name);

                  if (user != null && user.activeStatus == "Active") {
                    Navigator.of(context).pushNamed('/bottom_nav_bar');
                  }
                } else {
                  Toaster.error("Enter your user id and password");
                }
              },
              style: ElevatedButton.styleFrom(
                primary: Theme.of(context).primaryColor, // Background color
              ),
            ),
          ),
          // const SizedBox(
          //   height: 10,
          // ),
          // TextButton(
          //   onPressed: () {
          //     //forgot password screen
          //   },
          //   child: const Text(
          //     'Forget Password/Id?',
          //     style: TextStyle(
          //         fontSize: 18,
          //         fontWeight: FontWeight.bold,
          //         letterSpacing: 1.5,
          //         color: Colors.black87),
          //   ),
          // ),
          // const Align(
          //     alignment: Alignment.bottomCenter,
          //     child: Text(
          //       "Powered By DX Soft",
          //       style: TextStyle(fontSize: 18),
          //     ))
        ],
      ),
    );
  }
}
