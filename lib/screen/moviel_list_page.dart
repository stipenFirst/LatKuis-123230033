import 'package:flutter/material.dart';
import 'package:latihan_kuis_a/models/movie_model.dart';
import 'package:latihan_kuis_a/screen/detail_movie_page.dart';

class MovieListPage extends StatefulWidget {
  final String username;
  const MovieListPage({super.key, required this.username});

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  @override
  Widget build(BuildContext context) {
    /*
      implementasikan widget untuk menampilkan list movie yang sudah diambil dari dummy data
        - gunakan ListView.builder untuk menampilkan list movie
        - setiap item movie ditampilkan menggunakan Card widget yang berisi judul movie dan poster movie
        - ketika item movie ditekan, navigasikan ke halaman MovieDetailPage dengan membawa data movie yang dipilih
        
    
     */
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome, ${widget.username}!', style: TextStyle(fontWeight: FontWeight.bold),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: ListView.builder(
          itemCount: movieList.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => DetailMoviePage(movieIndex: index,) )
                );
              },
              child: Card(
                child: ListTile(
                  title: Text('${movieList[index].title} (${movieList[index].year})', style: TextStyle(fontWeight: FontWeight.bold),),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(movieList[index].genre, style: TextStyle(color: Colors.grey)),
                      Row(
                        children: [
                          Icon(Icons.star, size: 16, color: Colors.amber,),
                          SizedBox(width: 4,),
                          Text('${movieList[index].rating}/10'),
                        ],
                      ),
                    ],
                  ),
                  leading: Image.network(
                    movieList[index].imgUrl,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      IconButton(
                        onPressed: (){
                          setState(() {
                            if(SavedMovieModel.savedMovies.contains(movieList[index])) {
                              SavedMovieModel.savedMovies.remove(movieList[index]);
                            } else {
                              SavedMovieModel.savedMovies.add(movieList[index]);
                            }
                          });
                        }, 
                        icon: Icon(
                          SavedMovieModel.savedMovies.contains(movieList[index]) ? Icons.bookmark : Icons.bookmark_border,
                          color : SavedMovieModel.savedMovies.contains(movieList[index]) ? Colors.blue : Colors.grey,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            );
          }),
      ),
    );
  }
}
