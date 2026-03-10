import 'package:flutter/material.dart';
import 'package:latihan_kuis_a/models/movie_model.dart';

class DetailMoviePage extends StatelessWidget {
  final int movieIndex;
  const DetailMoviePage({super.key, required this.movieIndex});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Movie Details"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Image.network(
                movieList[movieIndex].imgUrl,
                width: double.infinity,
                height: 300,
              ),
              SizedBox(height: 24,),
              Container(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${movieList[movieIndex].title} (${movieList[movieIndex].year})', style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      ),
                      ),
                    SizedBox(height: 8,),
                    Text('Directed by ${movieList[movieIndex].director}', style: TextStyle(color: Colors.grey),),
                    SizedBox(height: 8,),
                    Text(movieList[movieIndex].synopsis),
                    SizedBox(height: 8,),
                    Text('Genre : ${movieList[movieIndex].genre}', style: TextStyle(fontWeight: FontWeight.bold),),
                    SizedBox(height: 8,),
                    Text('Cast : ${movieList[movieIndex].casts.join(', ')}', style: TextStyle(fontWeight: FontWeight.bold),),
                    SizedBox(height: 8,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.star, size: 24, color: Colors.amber,),
                        SizedBox(width: 4,),
                        Text('Rated ${movieList[movieIndex].rating}/10', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
                      ],
                    ),
                    SizedBox(height: 8,),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 48),
                        backgroundColor: Colors.white38,
                        foregroundColor: Colors.black,
                        shape: LinearBorder(),
                      ),
                      child: Text("Go to wikipedia", style: TextStyle(fontSize: 16)),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}