import 'package:cosmic/core/constants/app_assets.dart';
import 'package:flutter/material.dart';


class MyLibraryScreen extends StatefulWidget {
  const MyLibraryScreen({super.key});

  @override
  State<MyLibraryScreen> createState() => _MyLibraryScreenState();
}

class _MyLibraryScreenState extends State<MyLibraryScreen> {
  String _selectedTab = 'saved';

  final List<_TabItem> _tabs = const [
    _TabItem(key: 'saved', label: 'Saved Books', icon: Icons.bookmark_border),
    _TabItem(key: 'progress', label: 'In Progerss', icon: Icons.access_time),
    _TabItem(key: 'complete', label: 'Comlekct', icon: Icons.check_circle_outline),
  ];

  // Har bir kitob faqat bitta holatga tegishli: saved, progress yoki complete.
  final List<_LibraryBook> _books = const [
    _LibraryBook(
      title: 'The good guy',
      author: 'Mark mcallister',
      image:AppAssets.mark2,
      status: 'saved',
    ),
    _LibraryBook(
      title: 'Futurama',
      author: 'Michael Douglas',
      image:AppAssets.royan2,
      status: 'saved',
    ),
    _LibraryBook(
      title: 'Explore your creativity',
      author: 'Royryan Mercado',
      image:AppAssets.mechil2,
      status: 'saved',
    ),
    _LibraryBook(
      title: 'The good guy',
      author: 'Mark mcallister',
      image: AppAssets.mark2,
      status: 'progress',
      progress: 0.44,
    ),
    _LibraryBook(
      title: 'Norse mythology',
      author: 'Neil Gaiman',
      image: AppAssets.royan2,
      status: 'progress',
      progress: 0.72,
    ),
    _LibraryBook(
      title: 'Atomic habits',
      author: 'James Clear',
      image: AppAssets.mechil2,
      status: 'complete',
    ),
  ];

  void _onTabTap(String tabKey) {
    setState(() {
      _selectedTab = tabKey;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredBooks =
        _books.where((b) => b.status == _selectedTab).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'My Library',
                style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              _buildTabsRow(),
              const SizedBox(height: 20),
              Expanded(
                child: filteredBooks.isEmpty
                    ? const Center(
                        child: Text(
                          'Bu bo\'limda hozircha kitob yo\'q',
                          style: TextStyle(color: Colors.grey),
                        ),
                      )
                    : _buildGrid(filteredBooks),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabsRow() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _tabs.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final tab = _tabs[index];
          final isActive = tab.key == _selectedTab;

          return GestureDetector(
            onTap: () => _onTabTap(tab.key),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isActive ? Colors.orange : Colors.grey[850],
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: isActive ? Colors.orange : Colors.grey[700]!,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    tab.icon,
                    size: 16,
                    color: isActive ? Colors.black : Colors.white,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    tab.label,
                    style: TextStyle(
                      color: isActive ? Colors.black : Colors.white,
                      fontSize: 13,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGrid(List<_LibraryBook> books) {
    return GridView.builder(
      itemCount: books.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.62,
      ),
      itemBuilder: (context, index) {
        final book = books[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Container(decoration: BoxDecoration(image: DecorationImage(image: AssetImage(book.image),fit: BoxFit.cover)),)),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
                    ),
                    Text(
                      book.author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: Colors.grey[400], fontSize: 11),
                    ),
                    const SizedBox(height: 6),
                    if (book.status == 'progress' && book.progress != null)
                      _buildProgressBadge(book.progress!)
                    else
                      _buildActionIcons(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProgressBadge(double progress) {
    final percent = (progress * 100).round();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.15),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle, size: 12, color: Colors.green[400]),
          const SizedBox(width: 4),
          Text(
            '$percent% tugallandi',
            style: TextStyle(color: Colors.green[400], fontSize: 10, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildActionIcons() {
    return Row(
      children: [
        Icon(Icons.bookmark_border, size: 16, color: Colors.grey[500]),
        const SizedBox(width: 10),
        Icon(Icons.headphones, size: 16, color: Colors.grey[500]),
      ],
    );
  }
}

class _TabItem {
  final String key;
  final String label;
  final IconData icon;

  const _TabItem({required this.key, required this.label, required this.icon});
}

class _LibraryBook {
  final String title;
  final String author;
final String image;
  final String status; // 'saved' | 'progress' | 'complete'
  final double? progress; // faqat status == 'progress' bo'lganda ishlatiladi

  const _LibraryBook({
    required this.title,
    required this.author,
    required this.image,
    required this.status,
    this.progress,
  });
}