import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'data/movie.dart';
import 'data/mock_movies.dart';

void main() {
  runApp(const MovieApp());
}

class MovieApp extends StatelessWidget {
  const MovieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CinemaX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F1115),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const _RootShell(),
    );
  }
}

class _RootShell extends StatefulWidget {
  const _RootShell();

  @override
  State<_RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<_RootShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      const Center(child: Text('Favorites (placeholder)')),
      const Center(child: Text('Profile (placeholder)')),
    ];

    return Scaffold(
      body: SafeArea(child: pages[_index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Favorites'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: SizedBox(height: 8)),
        SliverToBoxAdapter(
          child: _Section(
            title: 'Now Playing',
            child: _NowPlayingCarousel(items: moviesNowPlaying),
          ),
        ),
        SliverToBoxAdapter(
          child: _Section(
            title: 'Trending',
            actionText: 'More',
            child: _TrendingSwiper(items: moviesTrending),
          ),
        ),
        SliverToBoxAdapter(
          child: _Section(
            title: 'Popular',
            actionText: 'More',
            child: _HorizontalPosters(items: moviesPopular),
          ),
        ),
        SliverToBoxAdapter(
          child: _Section(
            title: 'Top Rated',
            actionText: 'More',
            child: _HorizontalPosters(items: moviesTopRated),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 16)),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final String? actionText;
  final Widget child;

  const _Section({
    required this.title,
    required this.child,
    this.actionText,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                const Spacer(),
                if (actionText != null)
                  Text(actionText!, style: theme.textTheme.labelLarge?.copyWith(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _NowPlayingCarousel extends StatelessWidget {
  final List<Movie> items;
  const _NowPlayingCarousel({required this.items});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      options: CarouselOptions(
        height: 240,
        viewportFraction: 0.88,
        enlargeCenterPage: true,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 5),
      ),
      itemCount: items.length,
      itemBuilder: (context, i, _) => _HeroCard(movie: items[i]),
    );
  }
}

class _HeroCard extends StatelessWidget {
  final Movie movie;
  const _HeroCard({required this.movie});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(movie.imageUrl, fit: BoxFit.cover),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.75)],
                ),
              ),
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: _MovieCaption(movie: movie),
                ),
                const SizedBox(width: 10),
                CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  child: const Icon(Icons.arrow_forward, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MovieCaption extends StatelessWidget {
  final Movie movie;
  const _MovieCaption({required this.movie});

  @override
  Widget build(BuildContext context) {
    final styleTitle = Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800);
    final styleSub = Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white70, height: 1.2);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(movie.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: styleTitle),
        const SizedBox(height: 2),
        Text('${movie.genre} • ⭐ ${movie.rating.toStringAsFixed(1)}', style: styleSub),
        const SizedBox(height: 4),
        Text(movie.overview, maxLines: 2, overflow: TextOverflow.ellipsis, style: styleSub),
      ],
    );
  }
}

class _TrendingSwiper extends StatelessWidget {
  final List<Movie> items;
  const _TrendingSwiper({required this.items});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 480,
      child: CardSwiper(
        numberOfCardsDisplayed: 3,
        isLoop: true,
        backCardOffset: const Offset(0, 30),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        cardsCount: items.length,
        cardBuilder: (context, index, percentThresholdX, percentThresholdY) {
          final movie = items[index];
          return _PosterTile(movie: movie, width: double.infinity);
        },
      ),
    );
  }
}

class _HorizontalPosters extends StatelessWidget {
  final List<Movie> items;
  const _HorizontalPosters({required this.items});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 224,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, i) => _PosterTile(movie: items[i]),
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemCount: items.length,
      ),
    );
  }
}

class _PosterTile extends StatelessWidget {
  final Movie movie;
  final double width;
  final VoidCallback? onTap;

  const _PosterTile({
    required this.movie,
    this.width = 120,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(12);

    return SizedBox(
      width: width,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: AspectRatio(
          aspectRatio: 2 / 3,
          child: ClipRRect(
            borderRadius: radius,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(movie.imageUrl, fit: BoxFit.cover),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.85),
                        ],
                        stops: const [0.55, 1.0],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.55),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star, size: 14, color: Colors.amber),
                        const SizedBox(width: 3),
                        Text(
                          movie.rating.toStringAsFixed(1),
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 10,
                  right: 10,
                  bottom: 10,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        movie.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        movie.genre,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall
                            ?.copyWith(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

