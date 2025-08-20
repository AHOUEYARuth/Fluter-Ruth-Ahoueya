//import 'package:fitness_app/botnavigation.dart';
import 'package:fitness_app/home_scroll.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fitness App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomeScroll(),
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
    );
  }
}


/* 
Your project is configured with Android NDK 26.3.11579264, but the following plugin(s) depend on a different Android NDK version:
- location requires Android NDK 27.0.12077973
- path_provider_android requires Android NDK 27.0.12077973
- sqflite_android requires Android NDK 27.0.12077973
- video_player_android requires Android NDK 27.0.12077973
Fix this issue by using the highest Android NDK version (they are backward compatible).
Add the following to /home/xcodia/projet_flutter/fitness_app/android/app/build.gradle.kts:

    android {
        ndkVersion = "27.0.12077973"
        ...
    }

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':app:compileDebugKotlin'.
> Error while evaluating property 'friendPathsSet$kotlin_gradle_plugin_common' of task ':app:compileDebugKotlin'.
   > A build operation failed.
         Could not read workspace metadata from /home/xcodia/.gradle/caches/8.12/transforms/91b2a4674ab2222dea3f22bcbde13b20/metadata.bin
      > Could not read workspace metadata from /home/xcodia/.gradle/caches/8.12/transforms/91b2a4674ab2222dea3f22bcbde13b20/metadata.bin

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 20s
Error: Gradle task assembleDebug failed with exit code 1

Exited (1).
 */