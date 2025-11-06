import 'package:bloc_app_flutter/bloc/counter/counter_bloc.dart';
import 'package:bloc_app_flutter/bloc/image_picker_bloc/bloc/image_picker_bloc.dart';
import 'package:bloc_app_flutter/bloc/switch_bloc/switch_bloc.dart';
import 'package:bloc_app_flutter/bloc/todo_bloc/todo_bloc.dart';
import 'package:bloc_app_flutter/ui/image_picker_screen.dart';
import 'package:bloc_app_flutter/ui/todo_list_screen.dart';
import 'package:bloc_app_flutter/utils/image_picker.dart';
// import 'package:bloc_app_flutter/ui/switch_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CounterBloc()),
        BlocProvider(create: (context) => SwitchBloc()),
        BlocProvider(
            create: (context) => ImagePickerBloc(ImagePickerService())),
        BlocProvider(create: (context) => TodoBloc()),
      ],
      child: MaterialApp(
        title: 'Second App Demo',
        theme: ThemeData(
          brightness: Brightness.dark,
          // colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const TodoListScreen(),
      ),
    );
  }
}
