import 'package:flutter/material.dart';
import 'package:navigate_route_provider/providers/counter_provider.dart';
import 'package:provider/provider.dart';

class DetailScreen extends StatelessWidget {
  static String routeName = '/detail';
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String new_message = context.watch<CounterProvider>().message;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$new_message'),
            SizedBox(height: 6.0),
            ElevatedButton(
              onPressed: () {
                context.read<CounterProvider>().textdetail(
                  'This is data from detail page',
                );
                Navigator.pop(context, context.read<CounterProvider>().message);
              },
              child: Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}