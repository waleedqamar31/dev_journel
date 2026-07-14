import 'package:firebase_auth/firebase_auth.dart';
import 'package:dev_journel/user/viewmodels/user_viewmodel.dart';
import 'package:dev_journel/core/states/ui_states.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/user_model.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_loaded) {
      return;
    }

    _loaded = true;
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid != null) {
      context.read<UserViewmodel>().loadUser(uid);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UserViewmodel>(
      builder: (_, vm, _) {
        if (vm.state is Loading<UserModel?>) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (vm.user == null) {
          return const Scaffold(body: Center(child: Text("No User")));
        }

        return Scaffold(
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(vm.user!.name),

                Text(vm.user!.email),

                Text(vm.user!.bio),

                ElevatedButton(
                  onPressed: () {
                    // vm.updateUser(, "Flutter Developer");
                  },

                  child: const Text("Update Bio"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
