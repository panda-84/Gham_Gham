import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color greenColor = Color(0xFF719900);
  static const Color pageColor = Color(0xFFD6D6D6);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: pageColor,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Logo section
              Container(
                height: 145,
                width: double.infinity,
                color: const Color(0xFFD6D6D6),
                child: Center(
                  child: Image.asset(
                    'assets/images/u (2).png',
                    height: 145,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.landscape,
                        size: 90,
                        color: Colors.black,
                      );
                    },
                  ),
                ),
              ),

              // 2. Welcome and search section
              Container(
                width: double.infinity,
                color: greenColor,
                padding: const EdgeInsets.fromLTRB(
                  12,
                  12,
                  12,
                  20,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.temple_buddhist,
                          color: Colors.white,
                          size: 25,
                        ),
                        const SizedBox(width: 4),
                        const Expanded(
                          child: Text(
                            'Welcome to GhamGham',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.login,
                            size: 21,
                          ),
                          label: const Text('Sign in'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.blueGrey,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // Search bar
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Find your destination',
                        hintStyle: const TextStyle(
                          color: Color(0xFF858B98),
                          fontSize: 17,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Colors.black,
                          size: 32,
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF9F9F5),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 16,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(35),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 3. Mountain banner
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(2),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b'
                        '?auto=format&fit=crop&w=1000&q=85',
                        height: 210,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 210,
                            color: Colors.blueGrey.shade200,
                            child: const Center(
                              child: Icon(
                                Icons.landscape,
                                size: 70,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Positioned(
                      bottom: 10,
                      right: 10,
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 23,
                        child: IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.arrow_forward,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 4. Categories
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 12, 10, 0),
                child: Row(
                  children: [
                    _buildCategory(
                      Icons.landscape,
                      'Mountains',
                      const Color(0xFFB5CEFF),
                    ),
                    _buildCategory(
                      Icons.temple_buddhist,
                      'Culture',
                      const Color(0xFFFFDDBD),
                    ),
                    _buildCategory(
                      Icons.park,
                      'Nature',
                      const Color(0xFFC2D58B),
                    ),
                    _buildCategory(
                      Icons.hiking,
                      'Adventure',
                      const Color(0xFFFFEDB5),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // 5. Popular destinations heading
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Popular Destinations',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'See all',
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 6. Destination cards
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 8, 14, 24),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _buildDestination(
                        name: 'Pokhara',
                        price: 'NPR 5,900',
                        imageUrl:
                            'https://images.unsplash.com/photo-1516690561799-46d8f74f9abf'
                            '?auto=format&fit=crop&w=600&q=80',
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: _buildDestination(
                        name: 'Kathmandu',
                        price: 'NPR 7000',
                        imageUrl:
                            'https://images.unsplash.com/photo-1544735716-392fe2489ffa'
                            '?auto=format&fit=crop&w=600&q=80',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Category widget
  Widget _buildCategory(
    IconData icon,
    String title,
    Color color,
  ) {
    return Expanded(
      child: Column(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: color,
            child: Icon(
              icon,
              size: 42,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  // Destination card widget
  Widget _buildDestination({
    required String name,
    required String price,
    required String imageUrl,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            imageUrl,
            height: 145,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 145,
                color: Colors.blueGrey.shade100,
                width: double.infinity,
                child: const Icon(
                  Icons.landscape,
                  size: 50,
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(9, 8, 5, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'From $price',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
