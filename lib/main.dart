// // import 'package:flutter/material.dart';

// // void main() {
// //   runApp(const MyApp());
// // }

// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});

// //   // This widget is the root of your application.
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       title: 'Flutter Demo',
// //       theme: ThemeData(
// //         // This is the theme of your application.

// //         colorScheme: .fromSeed(seedColor: Colors.deepPurple),
// //       ),
// //       home: const MyHomePage(title: 'Flutter Demo Home Page'),
// //     );
// //   }
// // }

// // class MyHomePage extends StatefulWidget {
// //   const MyHomePage({super.key, required this.title});

// //   // This widget is the home page of your application. It is stateful, meaning
// //   // that it has a State object (defined below) that contains fields that affect
// //   // how it looks.

// //   // This class is the configuration for the state. It holds the values (in this
// //   // case the title) provided by the parent (in this case the App widget) and
// //   // used by the build method of the State. Fields in a Widget subclass are
// //   // always marked "final".

// //   final String title;

// //   @override
// //   State<MyHomePage> createState() => _MyHomePageState();
// // }

// // class _MyHomePageState extends State<MyHomePage> {
// //   int _counter = 0;

// //   void _incrementCounter() {
// //     setState(() {

// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     // This method is rerun every time setState is called, for instance as done
// //     // by the _incrementCounter method above.
// //     //
// //     // The Flutter framework has been optimized to make rerunning build methods
// //     // fast, so that you can just rebuild anything that needs updating rather
// //     // than having to individually change instances of widgets.
// //     return Scaffold(
// //       appBar: AppBar(
// //         // TRY THIS: Try changing the color here to a specific color (to
// //         // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
// //         // change color while the other colors stay the same.
// //         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
// //         // Here we take the value from the MyHomePage object that was created by
// //         // the App.build method, and use it to set our appbar title.
// //         title: Text(widget.title),
// //       ),
// //       body: Center(
// //         // Center is a layout widget. It takes a single child and positions it
// //         // in the middle of the parent.
// //         child: Column(
// //           // Column is also a layout widget. It takes a list of children and
// //           // arranges them vertically. By default, it sizes itself to fit its
// //           // children horizontally, and tries to be as tall as its parent.
// //           //
// //           // Column has various properties to control how it sizes itself and
// //           // how it positions its children. Here we use mainAxisAlignment to
// //           // center the children vertically; the main axis here is the vertical
// //           // axis because Columns are vertical (the cross axis would be
// //           // horizontal).
// //           //
// //           // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
// //           // action in the IDE, or press "p" in the console), to see the
// //           // wireframe for each widget.
// //           mainAxisAlignment: .center,
// //           children: [
// //             const Text('You have pushed the button this many time:'),
// //             Text(
// //               '$_counter',
// //               style: Theme.of(context).textTheme.headlineMedium,
// //             ),
// //           ],
// //         ),
// //       ),
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: _incrementCounter,
// //         tooltip: 'Increment',
// //         child: const Icon(Icons.add),
// //       ),
// //     );
// //   }
// // }

// // import 'package:flutter/material.dart';

// // void main() {
// //   runApp(MyApp());
// // }

// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       title: 'Flutter App',
// // // home: HomeScreen(),

// //     )
// //     ;
// //   }
// // }

// //section b
// import 'dart:io';

// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     // TODO: implement build
//     // throw UnimplementedError();
//     return MaterialApp(home: HomeScreen());
//   }
// }

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   TextEditingController nameController = TextEditingController();
//   final passwordKey = GlobalKey<FormState>();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           // textAlign: TextAlign.center,
//           'Todo App',
//           style: TextStyle(color: Colors.amber),
//         ),
//       ),

//       body: Column(
//         children: [
//           SizedBox(height: 20),
//           TextField(
//             onChanged: (value) {
//               print('value is $value');
//             },
//             controller: nameController,
//             decoration: InputDecoration(
//               hintText: 'Enter name',
//               labelText: 'Your Name',
//               border: OutlineInputBorder(),
//             ),
//           ),

//           Form(
//             key: passwordKey,
//             child: Column(
//               children: [
//                 TextFormField(
//                   decoration: InputDecoration(
//                     hintText: 'Enter password',
//                     labelText: 'Your Password',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Password cant be empty';
//                     }
//                     if (value.length < 4) {
//                       return 'Password should be atleast 4 characters';
//                     }
//                     return null;
//                   },
//                 ),
//               ElevatedButton(
//                   onPressed: () {
//                     if (passwordKey.currentState!.validate()) {
//                       print('Form is correct ');
//                     }
//                   },
//                   child: Text('SUbmit'),

//                 ),

//                 //  GestureDetector(child: Text('data'),onTap: () => ,)
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // class Ascreen extends StatefulWidget {
// //   const Ascreen({super.key});

// //   @override
// //   State<Ascreen> createState() => _AscreenState();
// // }

// // class _AscreenState extends State<Ascreen> {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Text('data');
// //   }
// // }

// // class Bscreen extends StatefulWidget {
// //   @override
// //   State<StatefulWidget> createState() {
// //     return _BscreenState();
// //   }
// // }

// // class _BscreenState extends State<Bscreen> {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Text('data');
// //   }
// // }

// //MaterialApp, Scaffold, Text, sizedbox, row, column, stack, postitioned, singlechildscrollview

// //ncmt section a
// // import 'dart:io';

// // import 'package:flutter/material.dart';
// // import 'package:flutter/cupertino.dart';

// // void main() {
// //   runApp(MyApp());
// // }

// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     // TODO: implement build
// //     // throw UnimplementedError();
// //     return MaterialApp(home: HomeScreen());
// //   }
// // }

// // class HomeScreen extends StatefulWidget {
// //   const HomeScreen({super.key});

// //   @override
// //   State<HomeScreen> createState() => _HomeScreenState();
// // }

// // class _HomeScreenState extends State<HomeScreen> {
// //   final TextEditingController controller = TextEditingController();

// //   void showCustomDialog() {
// //     final value = controller.text.trim().toLowerCase();

// //     if (value == 'material') {
// //       showDialog(
// //         context: context,
// //         builder: (context) {
// //           return AlertDialog(
// //             title: const Text('Material Dialog'),
// //             content: const Text('This is a Material styled dialog'),
// //             actions: [
// //               TextButton(
// //                 onPressed: () => Navigator.pop(context),
// //                 child: const Text('Cancel'),
// //               ),
// //               ElevatedButton(
// //                 onPressed: () => Navigator.pop(context),
// //                 child: const Text('OK'),
// //               ),
// //             ],
// //           );
// //         },
// //       );
// //     } else if (value == 'cupertino') {
// //       showCupertinoDialog(
// //         context: context,
// //         builder: (context) {
// //           return CupertinoAlertDialog(
// //             title: const Text('Cupertino Dialog'),
// //             content: const Text('This is an iOS styled dialog'),
// //             actions: [
// //               CupertinoDialogAction(
// //                 onPressed: () => Navigator.pop(context),
// //                 child: const Text('Cancel'),
// //               ),
// //               CupertinoDialogAction(
// //                 isDefaultAction: true,
// //                 onPressed: () => Navigator.pop(context),
// //                 child: const Text('OK'),
// //               ),
// //             ],
// //           );
// //         },
// //       );
// //     } else {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text('Enter either "material" or "cupertino"')),
// //       );
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text('Dialog Demo')),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           children: [
// //             TextFormField(
// //               controller: controller,
// //               decoration: const InputDecoration(
// //                 labelText: 'Enter material or cupertino',
// //                 border: OutlineInputBorder(),
// //               ),
// //             ),
// //             const SizedBox(height: 20),
// //             ElevatedButton(
// //               onPressed: showCustomDialog,
// //               child: const Text('Show Dialog'),
// //             ),

// //             if (Platform.isAndroid)
// //               Text('this is Android')
// //             else
// //               Text('THis is ios'),

// //             Text("Tap me"),

// //             InkWell(splashColor: Colors.amber,
// //               child: Text('Tap me'),
// //               onTap: () {
// //                 print('tapped');
// //               },
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class HomeScreen extends StatefulWidget {
// //   const HomeScreen({super.key});

// //   @override
// //   State<HomeScreen> createState() => _HomeScreenState();
// // }

// // class _HomeScreenState extends State<HomeScreen> {
// //   TextEditingController nameController = TextEditingController();
// //   TextEditingController emailController = TextEditingController();
// //   final formKey = GlobalKey<FormState>();
// //   String emailValue = '';
// //   @override
// //   Widget build(Object context) {
// //     // TODO: implement build
// //     // throw UnimplementedError();
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text('Tasko', style: TextStyle(color: Colors.white)),
// //         backgroundColor: Colors.black,
// //       ),

// //       // body: Padding(
// //       //   padding: const EdgeInsets.all(14.0),
// //       //   child: Column(
// //       //     children: [
// //       //       SizedBox(height: 30),
// //       //       TextField(
// //       //         controller: nameController,
// //       //         decoration: InputDecoration(
// //       //           hintText: 'Enter your name',
// //       //           border: OutlineInputBorder(
// //       //             borderRadius: BorderRadius.circular(12),
// //       //           ),
// //       //           labelText: 'Your Name',
// //       //         ),
// //       //         onChanged: (value) {
// //       //           print('user typed $value');
// //       //         },
// //       //       ),
// //       //       TextButton(
// //       //         // style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.amber)),
// //       //         onPressed: () {
// //       //           print('typed ${nameController.text}');
// //       //         },
// //       //         child: Text('Submit Name'),
// //       //         // child: Text('Submit',
// //       //         // ),
// //       //       ),

// //       //       Form(
// //       //         key: formKey,
// //       //         child: Column(
// //       //           children: [
// //       //             TextFormField(
// //       //               controller: emailController,
// //       //               // keyboardType: TextInputType.,
// //       //               decoration: InputDecoration(
// //       //                 hintText: 'Enter your name',
// //       //                 border: OutlineInputBorder(
// //       //                   borderRadius: BorderRadius.circular(12),
// //       //                 ),
// //       //                 labelText: 'Your Email',
// //       //               ),
// //       //               validator: (value) {
// //       //                 if (value == null || value.isEmpty) {
// //       //                   return 'Value cant be empty';
// //       //                 }
// //       //                 if (value.length < 3) {
// //       //                   return 'value cant  be less than 5';
// //       //                 }
// //       //                 final emailRegex = RegExp(
// //       //                   r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
// //       //                 );
// //       //                 if (!emailRegex.hasMatch(value.trim())) {
// //       //                   return 'Please enter a valid email address';
// //       //                 }

// //       //                 return null;
// //       //               },
// //       //             ),
// //       //             TextButton(
// //       //               // style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.amber)),
// //       //               onPressed: () {
// //       //                 print('typed ${emailController.text}');
// //       //                 if (formKey.currentState!.validate()) {
// //       //                   print('form is valid');

// //       //                   setState(() {
// //       //                      emailValue = emailController.text;

// //       //                   });
// //       //                 }
// //       //               },
// //       //               child: Text('Submit Email '),
// //       //               // child: Text('Submit',
// //       //               // ),
// //       //             ),
// //       //           ],
// //       //         ),
// //       //       ),

// //       //       Text('email entered is $emailValue'),
// //       //     ],
// //       //   ),
// //       // ),
// //       body: Column(
// //         children: [

// //         ],
// //       ),
// //     );
// //   }
// // }

// // //stateless widget
// // class A extends StatelessWidget {
// //   const A({super.key});
// //   @override
// //   Widget build(BuildContext context) {
// //     return Text('data');
// //   }
// // }

// // //stateful widget
// // class BScreen extends StatefulWidget {
// //   @override
// //   State<StatefulWidget> createState() {
// //     return _BScreenState();
// //   }
// // }

// // class _BScreenState extends State<BScreen> {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Text('hello');
// //   }
// // }

// // // MaterialApp, Scaffold, TExt, Sizedbox, container , row , column, stack, singlechildscrollview, Listview,

import 'package:flutter/material.dart';
import 'package:ncmt_college/screens/login_screen.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginScreen(),
    );
  }
}
