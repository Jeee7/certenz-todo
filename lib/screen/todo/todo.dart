import 'package:certenz/screen/todo/bloc/todo_bloc.dart';
import 'package:certenz/screen/todo/bloc/todo_event.dart';
import 'package:certenz/screen/todo/bloc/todo_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: 
      BlocBuilder<TodoBloc, TodoEvent> (
        listener: (context, state) {
          if(state is TodoInitial) {
            return Center(child: CircularProgressIndicator());

          }
        }
      )
      // Container(
      //   child: SizedBox(),
      // ),
    );
  }
}
