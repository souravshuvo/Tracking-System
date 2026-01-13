import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tracking_system/provider/user_provider.dart';

class PasswordChange extends StatefulWidget {
  const PasswordChange({Key key}) : super(key: key);

  @override
  State<PasswordChange> createState() => _PasswordChangeState();
}

class _PasswordChangeState extends State<PasswordChange> {
  String oldPassword;
  String newPassword;

  bool _oldPasswordVisible = false;
  bool _newPasswordVisible = false;

  final _keyForm = GlobalKey<FormState>();
  final _oldPassword = TextEditingController();
  final _newPassword = TextEditingController();

  void _saveForm() {
    if (_keyForm.currentState.validate()) {
      _keyForm.currentState.save();

      //print({_newPassword.text, _oldPassword.text});

      context
          .read<UserProvider>()
          .attemptPasswordChange(context, _newPassword.text, _oldPassword.text);
    }
  }

  Future<void> getDataFromServer(BuildContext context) async {
    context.read<UserProvider>();
  }

  @override
  void initState() {
    // TODO: implement initState
    getDataFromServer(context);
    super.initState();
  }

  @override
  void dispose() {
    _oldPassword.dispose();
    _newPassword.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Change Password'),
      ),
      body: Form(
        key: _keyForm,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            children: [
              Container(
                // padding: const EdgeInsets.symmetric(vertical: 20),
                alignment: Alignment.center,
                child: const Text(
                  'Change Your Password',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              Column(
                children: [
                  Card(
                    elevation: 2,
                    child: TextFormField(
                      controller: _oldPassword,
                      obscureText: !_oldPasswordVisible,
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        hintText: 'Old password',
                        suffixIcon: IconButton(
                          icon: Icon(
                            // Based on passwordVisible state choose the icon
                            _oldPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Theme.of(context).primaryColorDark,
                          ),
                          onPressed: () {
                            // Update the state i.e. toogle the state of passwordVisible variable
                            setState(() {
                              _oldPasswordVisible = !_oldPasswordVisible;
                            });
                          },
                        ),
                      ),
                      validator: (value) {
                        if (value.isEmpty) {
                          return 'You have to insert your old password';
                        }

                        return null;
                      },
                      onSaved: (newValue) => oldPassword = newValue,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Card(
                    elevation: 2,
                    child: TextFormField(
                      controller: _newPassword,
                      obscureText: !_newPasswordVisible,
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        hintText: 'New password',
                        suffixIcon: IconButton(
                          icon: Icon(
                            // Based on passwordVisible state choose the icon
                            _newPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Theme.of(context).primaryColorDark,
                          ),
                          onPressed: () {
                            // Update the state i.e. toogle the state of passwordVisible variable
                            setState(() {
                              _newPasswordVisible = !_newPasswordVisible;
                            });
                          },
                        ),
                      ),
                      validator: (value) {
                        if (value.isEmpty) {
                          return 'You have to insert your new password';
                        }

                        return null;
                      },
                      onSaved: (newValue) => newPassword = newValue,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 2,
              ),
              const Text(
                ' *Password should be at least 8 characters in length and should include at least one upper case and lower case letter, one number, and one special character',
                maxLines: 3,
                style: TextStyle(
                    fontSize: 12,
                    overflow: TextOverflow.visible,
                    color: Colors.red),
              ),
              ElevatedButton(
                child: const Text('Change'),
                onPressed: () {
                  _saveForm();
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
