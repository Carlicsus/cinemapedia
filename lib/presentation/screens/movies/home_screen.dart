import 'package:cinemapedia_220526/presentation/providers/providers.dart';
import 'package:cinemapedia_220526/presentation/widgets/shared/full_screen_loader.dart';
import 'package:cinemapedia_220526/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends StatelessWidget {

  static const name = 'home-screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: _HomeView(),
      bottomNavigationBar: CustomBottomNavigationbar(),
    );
  }
}

class _HomeView extends ConsumerStatefulWidget {
  const _HomeView();

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<_HomeView> {

  @override
  void initState() {
    super.initState();
    
    ref.read( nowPlayingMoviesProvider.notifier ).loadNextPage();
    ref.read( popularMoviesProvider.notifier ).loadNextPage();
    ref.read( mexicansProvider.notifier ).loadNextPage();
    ref.read( upcomingProvider.notifier ).loadNextPage();
    ref.read( topRatedProvider.notifier ).loadNextPage();
  }


  @override
  Widget build(BuildContext context) {
    final initialLoaging = ref.watch(initialLoadingProvider);
    if(initialLoaging) return FullscreenLoader();

    final nowPlaying = ref.watch(nowPlayingMoviesProvider);
    final popularMovies = ref.watch( popularMoviesProvider );
    final topRatedMovies = ref.watch(topRatedProvider);
    final upcomingMovies = ref.watch(upcomingProvider);
    final mexicanMovies = ref.watch(mexicansProvider);
    final slideShowMovies = ref.watch( movieSlideShowProvider );

    return SingleChildScrollView(
      child: Column(
          children: [
            CustomAppBar(),
            MoviesSlideshow(movies: slideShowMovies),
            MovieHorizontalListview(
              movies: nowPlaying,
            title: 'En cines',
            subtitle: '22 de Oct',
            loadNextPage: () {
              ref.read(nowPlayingMoviesProvider.notifier).loadNextPage();
            }
            ),
            MovieHorizontalListview(
              movies: upcomingMovies,
            title: 'Proximamente',
            subtitle: '22 de Oct',
            loadNextPage: () {
              ref.read(upcomingProvider.notifier).loadNextPage();
            }
            ),
            MovieHorizontalListview(
              movies: popularMovies,
              title: 'Populares',
              subtitle: '22 de Oct',
              loadNextPage: () {
                ref.read(popularMoviesProvider.notifier).loadNextPage();
              }
            ),
            MovieHorizontalListview(
              movies: mexicanMovies,
              title: 'Mexicanas',
              subtitle: '22 de Oct',
              loadNextPage: () {
                ref.read(mexicansProvider.notifier).loadNextPage();
              }
            ),
            MovieHorizontalListview(
              movies: topRatedMovies,
            title: 'Mejor calificadas',
            subtitle: '22 de Oct',
            loadNextPage: () {
              ref.read(topRatedProvider.notifier).loadNextPage();
            }
            ),
            const SizedBox(height: 10,),
          ],
        ),
    );
  }
}