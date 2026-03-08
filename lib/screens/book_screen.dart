import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:month6/models/book/book_model.dart';

class BookScreen extends StatefulWidget {
  const BookScreen({super.key});

  @override
  State<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends State<BookScreen> {
  final bookNotifier = ValueNotifier<List<BookModel>>([]);

  @override
  void initState() {
    super.initState();
    getBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: bookNotifier,
          builder: (_, books, __) => ListView.builder(
            itemCount: books.length,
            itemBuilder: (context, index) {
              final item = books[index];
              return Card(child: Container(
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
                child: Row(children: [
                  SizedBox(width: 100, child: Image.network(item.cover)),
                  SizedBox(width: 10),
                  Expanded(
                    // width: 100,
                    child: Column(children: [
                      Text(item.title)
                    ],),
                  ),
                  Spacer()
                ]),
              ));
            },
          ),
        ),
      ),
    );
  }

  // Card(
  //   child: Column(
  //     children: [
  //       Text(item.title, style: const TextStyle(fontSize: 24)),
  //       Image.network(item.cover),
  //       Text("Pages: ${item.pages}"),
  //       Text(item.releaseDate),
  //       Padding(
  //         padding: const EdgeInsets.all(8),
  //         child: Text(item.description),
  //       )
  //     ],
  //   ),
  // )

  Future<void> getBooks() async {
    final dio = Dio();
    final response =
        await dio.get('https://potterapi-fedeperin.vercel.app/en/books');

    List data = response.data;

    bookNotifier.value = data.map((e) => BookModel.fromJson(e)).toList();
  }
}
