import 'dart:async';

import 'package:flutter/material.dart';

class StreamPracticeScreen extends StatelessWidget {
  const StreamPracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController _controller = TextEditingController();
    List<String> words = [];
    final StreamController _streamController = StreamController();
    // final StreamController<List<String>> _streamController = StreamController<List<String>>();
    // final StreamController _streamController = StreamController.broadcast();
    return Scaffold(
      appBar: AppBar(title: Text("Words")),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          children: [
            TextFormField(
              controller: _controller,
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
            SizedBox(
              width: 350,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                onPressed: () {
                  final input = _controller.text;
                  words.add(input);
                  _streamController.sink.add(words);
                  _controller.clear();
                },
                child: Text("ADD"),
              ),
            ),

            Expanded(
              child: StreamBuilder(
                stream: _streamController.stream,
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return ListView.builder(
                        itemCount: words.length,
                        itemBuilder: (context, index) {
                          return Card(
                            child: ListTile(
                              title: Text(snapshot.data[index]),
                            ),
                          );
                        }
                    );
                  }else{
                    return Container();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
