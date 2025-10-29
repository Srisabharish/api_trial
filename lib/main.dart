// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       home: UserListScreen(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// class UserListScreen extends StatefulWidget {
//   const UserListScreen({super.key});

//   @override
//   State<UserListScreen> createState() => _UserListScreenState();
// }

// class _UserListScreenState extends State<UserListScreen> {
//   List users = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchUsers();
//   }

//   Future<void> fetchUsers() async {
//     setState(() {
//       isLoading = true;
//     });

//     try {
//       final response =
//           await http.get(Uri.parse('https://gorest.co.in/public/v2/users'));

//       if (response.statusCode == 200) {
//         setState(() {
//           users = json.decode(response.body);
//           isLoading = false;
//         });
//       } else {
//         throw Exception('Failed to load users');
//       }
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error: ${e.toString()}')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('User List with Cards')),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : ListView.builder(
//               padding: const EdgeInsets.all(8.0),
//               itemCount: users.length,
//               itemBuilder: (context, index) {
//                 final user = users[index];
//                 return Card(
//                   margin: const EdgeInsets.symmetric(vertical: 8.0),
//                   elevation: 4,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: ListTile(
//                     contentPadding: const EdgeInsets.all(16.0),
//                     title: Text(user['name'] ?? 'No Name'),
//                     subtitle: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const SizedBox(height: 4),
//                         Text('Email: ${user['email'] ?? 'N/A'}'),
//                         Text('Gender: ${user['gender'] ?? 'N/A'}'),
//                         Text('Status: ${user['status'] ?? 'N/A'}'),
//                       ],
//                     ),
//                     trailing: CircleAvatar(
//                       child: Text(user['id'].toString()),
//                       radius: 35,
//                     ),
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }



void sayname(){
  print("My name is Mani");
}

void main(){
  sayname();
}