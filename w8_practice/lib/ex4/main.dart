import 'package:flutter/material.dart';
import '../ex4/data/jokes_data.dart';

Color appColor = Colors.green[300] as Color;

void main() => runApp(MaterialApp(
      home: Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: appColor,
        title: const Text("Favorite Jokes"),
      ),
      body: FavoriteJokesApp(),
    )
  )
);

class FavoriteJokesApp extends StatefulWidget {
  const FavoriteJokesApp({
    super.key,
  });

  @override
  State<FavoriteJokesApp> createState() => _FavoriteJokesAppState();
}

class _FavoriteJokesAppState extends State<FavoriteJokesApp> {
  Joke ? favoriteJoke;
  void onFavoriteClick(Joke joke) {
    setState(() {
      if (favoriteJoke == joke) {
        favoriteJoke = null;
      } else {
        favoriteJoke = joke;
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return 
       ListView.builder(
        itemCount:  jokes.length,
        itemBuilder: (context, index){
          final joke = jokes[index];
    
          return FavoriteCard(
            joke: joke, 
            isFavorite: favoriteJoke == joke, 
            onFavoriteClick: () {
              onFavoriteClick(joke);
            },
            );
        },
      );
  }
}

class FavoriteCard extends StatelessWidget {
  const FavoriteCard({
    super.key,
    required this.joke,
    required this.isFavorite,
    required this.onFavoriteClick,
  });
 
  final bool isFavorite;
  final VoidCallback onFavoriteClick;
  final Joke joke;
 
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(width: .5, color: Colors.grey),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
           Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  joke.title,
                  style: TextStyle(
                      color: appColor, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10.0),
                 Text(joke.description)
              ],
            ),
          ),
          IconButton(
              onPressed: onFavoriteClick,
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red : Colors.grey,
              ))
        ],
      ),
    );
  }
}
