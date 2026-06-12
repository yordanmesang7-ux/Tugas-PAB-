import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<Map<String, String>> _photos = [
    {
      'url': 'https://images.unsplash.com/photo-1618588507085-c79565432917?w=800&q=80',
      'title': 'Padang Hijau',
      'caption': 'Hamparan hijau bawah langit merah muda yang memukau',
      'location': 'Indonesia',
    },
    {
      'url': 'https://images.unsplash.com/photo-1621879377242-bbffbcf901e4?w=800&q=80',
      'title': 'Air Terjun Hutan',
      'caption': 'Keindahan air terjun di tengah lebatnya hutan tropis',
      'location': 'Alam Terbuka',
    },
    {
      'url': 'https://images.unsplash.com/photo-1645439270568-0868c97b9d87?w=800&q=80',
      'title': 'Danau Pegunungan',
      'caption': 'Danau tenang dengan latar pegunungan yang megah',
      'location': 'Pegunungan',
    },
    {
      'url': 'https://images.unsplash.com/photo-1498404781417-2b02e42ecd0d?w=800&q=80',
      'title': 'Sunset Dramatis',
      'caption': 'Saat matahari terbenam di balik batu karang',
      'location': 'Pantai',
    },
    {
      'url': 'https://images.unsplash.com/photo-1597081750158-8c2ff2b5a2f7?w=800&q=80',
      'title': 'Hutan Tropis',
      'caption': 'Pohon-pohon hijau di lereng gunung yang sejuk',
      'location': 'Gunung',
    },
    {
      'url': 'https://images.unsplash.com/photo-1656741349193-4d040898a822?w=800&q=80',
      'title': 'Hutan Berlumut',
      'caption': 'Pepohonan tua yang diselimuti lumut hijau alami',
      'location': 'Hutan Purba',
    },
    {
      'url': 'https://images.unsplash.com/photo-1656741346975-96861a727b60?w=800&q=80',
      'title': 'Bebatuan Alam',
      'caption': 'Formasi batu alam yang terbentuk selama ribuan tahun',
      'location': 'Alam Bebas',
    },
    {
      'url': 'https://images.unsplash.com/photo-1656740978495-fbefa5f8f33c?w=800&q=80',
      'title': 'Kolam Hutan',
      'caption': 'Kolam kecil tersembunyi di dalam hutan yang rindang',
      'location': 'Hutan',
    },
    {
      'url': 'https://images.unsplash.com/photo-1708037429826-de89ac0dd6c7?w=800&q=80',
      'title': 'Kota Tepi Laut',
      'caption': 'Pemandangan kota dengan hamparan laut yang luas',
      'location': 'Tepi Pantai',
    },
    {
      'url': 'https://images.unsplash.com/photo-1708037429871-a99c1fca2ad3?w=800&q=80',
      'title': 'Panorama Samudra',
      'caption': 'Lautan biru tak terbatas dari ketinggian',
      'location': 'Lautan',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          _buildIntroCard(),
          _buildPhotoHeader(),
          _buildPhotoList(),
          const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      stretch: true,
      backgroundColor: const Color(0xFF1A237E),
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground],
        background: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF0D1257),
                    Color(0xFF1A237E),
                    Color(0xFF283593),
                    Color(0xFF42A5F5),
                  ],
                  stops: [0.0, 0.4, 0.7, 1.0],
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.wb_sunny_outlined, color: Colors.amber, size: 14),
                          SizedBox(width: 4),
                          Text('Selamat Datang!',
                              style: TextStyle(color: Colors.white70, fontSize: 12)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Yordan Mesang',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'NBI · 1462300062',
                      style: TextStyle(color: Colors.white60, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIntroCard() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF1A237E).withOpacity(0.08),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1A237E), Color(0xFF42A5F5)],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.person_rounded, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Yordan Mesang',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A237E))),
                    SizedBox(height: 2),
                    Text('Mahasiswa · PAB · NBI 1462300062',
                        style: TextStyle(fontSize: 11, color: Colors.grey)),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        Icon(Icons.camera_alt_outlined,
                            size: 13, color: Color(0xFFE91E8C)),
                        SizedBox(width: 4),
                        Text('@yordanmesang',
                            style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFFE91E8C),
                                fontWeight: FontWeight.w500)),
                      ],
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

  Widget _buildPhotoHeader() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Foto Pilihan',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A237E))),
                Text('10 foto keindahan alam',
                    style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF1A237E).withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text('10 Foto',
                  style: TextStyle(
                      color: Color(0xFF1A237E),
                      fontSize: 12,
                      fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoList() {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) => _PhotoCard(photo: _photos[index], index: index),
          childCount: _photos.length,
        ),
      ),
    );
  }
}

class _PhotoCard extends StatelessWidget {
  final Map<String, String> photo;
  final int index;

  const _PhotoCard({required this.photo, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: CachedNetworkImage(
              imageUrl: photo['url']!,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                height: 220,
                color: const Color(0xFFF0F4FF),
                child: const Center(
                  child: CircularProgressIndicator(
                      color: Color(0xFF1A237E), strokeWidth: 2),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                height: 220,
                color: const Color(0xFFF0F4FF),
                child: const Icon(Icons.image_not_supported_outlined,
                    size: 48, color: Colors.grey),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                        colors: [Color(0xFF1A237E), Color(0xFF42A5F5)]),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text('${index + 1}',
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(photo['title']!,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Color(0xFF1A237E))),
                      Text(photo['caption']!,
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        size: 13, color: Colors.grey),
                    const SizedBox(width: 2),
                    Text(photo['location']!,
                        style: const TextStyle(fontSize: 11, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}