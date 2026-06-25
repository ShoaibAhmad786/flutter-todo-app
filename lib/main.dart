import 'package:flutter/material.dart';
import 'package:new1/responsive/responsivelayouts.dart';
import 'package:new1/responsive/todoapp.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: todoapp()
        // const MyHomePage(title: 'Flutter Demo Home Page'),
        );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Image image = Image.network(
      "https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg");
  @override
  Widget build(BuildContext context) {
    double widthsize = MediaQuery.of(context).size.width;
    double heightsize = MediaQuery.of(context).size.height;

    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: Center(
          child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              mainAxisSize: MainAxisSize.max,
              children: [
                // SizedBox(
                //   width: 100,
                //   height: 100,
                //   child: Container(
                //     child: image,
                //   ),
                // ),
                // Spacer(
                //   flex: 1,
                // ),
                // SizedBox(
                //   width: 200,
                //   height: 200,
                //   child: Container(
                //     child: image,
                //   ),
                // ),
                // SizedBox(
                //   width: 200,
                //   height: 200,
                //   child: Container(
                //     child: image,
                //   ),
                // ),
                // SizedBox(
                //   width: 200,
                //   height: 200,
                //   child: Container(
                //     child: image,
                //   ),
                // ),
                Expanded(
                    child: Container(
                  width: ResponsiveBreakpoints.maxmobile,
                  height: ResponsiveBreakpoints.maxmobile,
                  child: image,
                )),
                // Spacer(
                //   flex: 1,
                // ),
                // Expanded(
                //     child: Container(
                //   width: widthsize,
                //   height: heightsize,
                //   child: image,
                // )),
                // Spacer(
                //   flex: 1,
                // ),
                // Expanded(
                //     child: Container(
                //   width: widthsize,
                //   height: heightsize,
                //   child: image,
                // )),
                // Spacer(
                //   flex: 1,
                // ),
                // Expanded(
                //     child: Container(
                //   width: widthsize,
                //   height: heightsize,
                //   child: image,
                // )),
                // Spacer(
                //   flex: 1,
                // ),
                // Expanded(
                //     child: Container(
                //   width: widthsize,
                //   height: heightsize,
                //   child: image,
                // )),
                // SizedBox(
                //   width: 200,
                //   height: 200,
                //   child: Container(
                //     child: image,
                //   ),
                // ),
              ]),
        ));
  }
}
