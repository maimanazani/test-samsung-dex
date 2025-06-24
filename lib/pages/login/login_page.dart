import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boilerplate/blocs/auth/auth_cubit.dart';
import 'package:flutter_boilerplate/services/alert_service/alert_service.dart';

@RoutePage()
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            state.maybeWhen(
              loading: () {
                print(state);
              },
              orElse: () {
                print(state);
              },
            );
          },
          child: InkWell(
            onTap: () {
              context.read<AuthCubit>().login(
                username: "jihan.market2023@gmail.com",
                password: "abcd1234",
              );
              // Grock.snackBar(
              //   title: "Snackbar",

              //   description: "Snackbar content",
              //   leading: Icon(Icons.error),
              //   curve: Curves.bounceIn,
              // );
              AlertService.showToast(
                message: "Hello, this is a toast message!",
              );
            },
            child: Container(child: Text("22222222222222222222221")),
          ),
        ),
      ),
    );
  }
}
