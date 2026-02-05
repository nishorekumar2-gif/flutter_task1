import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_task1/login/login_notifier.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});
  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loginNotifierProvider);
    final notifier = ref.read(loginNotifierProvider.notifier);

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10.0,
            children: [
              //              NetworkImage('https://img.freepik.com/premium-vector/human-face-gear-project-logo-template-design-brand-
              // company-other_565941-1071.jpg'),
              Image.network(
                width: 50,
                height: 50,
                errorBuilder: (context, builder, stackTrace) {
                  return Icon(Icons.broken_image);
                },
                'https://img.freepik.com/premium-vector/human-face-gear-project-logo-template-design-brand-company-other_565941-1071.jpg',
              ),
              // SizedBox(height: 10),
              TextField(
                onChanged: notifier.updateUsername,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                  prefixIcon: Icon(Icons.verified_user),
                  hintText: 'Username',
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                ),
              ),
              // SizedBox(height: 10),
              TextField(
                onChanged: notifier.updatePassword,
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                  prefixIcon: Icon(Icons.key_rounded),
                  hintText: 'Password',

                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                ),
              ),
              Row(
                children: [
                  Checkbox(
                    value: state.isAgreed ?? false,
                    onChanged: (val) => notifier.updateTC(val!),
                  ),
                  Text('I understand and agree'),
                ],
              ),
              // SizedBox(height: 10),
              ElevatedButton(
                onPressed: () => notifier.login(),
                child: Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
