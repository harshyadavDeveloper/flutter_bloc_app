import 'package:bloc_app_flutter/bloc/switch_bloc/switch_bloc.dart';
import 'package:bloc_app_flutter/bloc/switch_bloc/switch_event.dart';
import 'package:bloc_app_flutter/bloc/switch_bloc/switch_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SwitchStates extends StatefulWidget {
  const SwitchStates({super.key});

  @override
  State<SwitchStates> createState() => _SwitchStatesState();
}

class _SwitchStatesState extends State<SwitchStates> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Switch States Example'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Notification"),
                BlocBuilder<SwitchBloc, SwitchState>(
                  builder: (context, state) {
                    return Switch(
                      value: state.isSwitched,
                      onChanged: (newValue) {
                        context
                            .read<SwitchBloc>()
                            .add(EnableOrDisableNotification());
                      },
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 30),
            Container(
              height: 300,
              color: Colors.red.withOpacity(.2),
            ),
            const SizedBox(height: 50),
            Slider(
              value: .4,
              onChanged: (value) {},
            )
          ],
        ),
      ),
    );
  }
}
