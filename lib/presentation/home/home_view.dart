
import 'package:flutter/material.dart';

import 'home_view_model.dart';

final class HomeView extends StatelessWidget{
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = HomeViewModel();
    return Scaffold(
      body: Center(
        child: TextButton(onPressed: (){
           vm.play( 'test.mp3');
        }, child: Text('test.mp3'),),
      ),
    );
  }
}