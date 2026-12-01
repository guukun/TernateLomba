import 'package:flutter/material.dart';

import '../../config/appTheme.dart';
import '../../design_system/tl_playful.dart';
import '../../services/api_service.dart';
import '../../widgets/competition_poster_card.dart';

class AdminLombaPage extends StatefulWidget {
  final String token;

  const AdminLombaPage({super.key, required this.token});

  @override
  State<AdminLombaPage> createState() => _AdminLombaPageState();
}

class _AdminLombaPageState extends State<AdminLombaPage> {
  final TextEditingController _search = TextEditingController();

  bool _loading = true;
  String? _error;
  List<Map<String, dynamic>> _items = [];

  @override
  void initState() {
    super.initState();
    _search.addListener(_onSearchChanged);
    _load();
  }

  void _onSearchChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _search.removeListener(_onSearchChanged);
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      // Endpoint khusus Admin mengembalikan data lomba beserta status lifecycle.
      final items = await ApiService.getAdminLomba(token: widget.token);

      // Halaman ini hanya menampilkan lomba yang benar-benar sedang Aktif.
      final activeItems = items.where((item) {
        final status = (item['status_lomba'] ?? '').toString().trim();
        return status.toLowerCase() == 'aktif';
      }).toList();

      if (!mounted) return;
      setState(() {
        _items = activeItems;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = ApiService.readableError(e);
        _loading = false;
      });
    }
  }

  List<Map<String, dynamic>> get _filtered {
    final query = _search.text.trim().toLowerCase();
    if (query.isEmpty) return _items;

    return _items.where((item) {
      final category = item['kategori'] is Map
          ? (item['kategori']['nama_kategori'] ?? '').toString()
          : '';
      final organizer = (item['penyelenggara'] ?? '').toString();
      final name = (item['nama_lomba'] ?? '').toString();

      return name.toLowerCase().contains(query) ||
          category.toLowerCase().contains(query) ||
          organizer.toLowerCase().contains(query);
    }).toList();
  }

  String _dateText(dynamic value) {
    if (value == null || value.toString().isEmpty) return 'Jadwal belum tersedia';
    try {
      final date = DateTime.parse(value.toString());
      const months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
        'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'
      ];
      return '${date.day} ${months[date.month - 1]} ${date.year}';
    } catch (_) {
      return value.toString();
    }
  }

  void _showDetail(Map<String, dynamic> item) {
    final category = item['kategori'] is Map
        ? (item['kategori']['nama_kategori'] ?? '-').toString()
        : '-';
    final poster = ApiService.publicStorageUrl(item['poster_lomba']?.toString());

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: context.tl.surface,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(13),
                    child: poster == null || poster.isEmpty
                        ? Container(
                            width: 68,
                            height: 82,
                            color: context.tl.fieldBg,
                            child: const Icon(Icons.emoji_events_rounded),
                          )
                        : Image.network(
                            poster,
                            width: 68,
                            height: 82,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 68,
                              height: 82,
                              color: context.tl.fieldBg,
                              child: const Icon(Icons.image_not_supported_outlined),
                            ),
                          ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['nama_lomba']?.toString() ?? 'Detail Lomba',
                          style: TextStyle(
                            color: context.tl.navy,
                            fontSize: 19,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 8),
                        _activeBadge(),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _detailRow('Kategori', category),
              _detailRow('Penyelenggara', item['penyelenggara']?.toString() ?? '-'),
              _detailRow('Tanggal pelaksanaan', _dateText(item['tanggal_pelaksanaan'])),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 145,
            child: Text(label, style: TextStyle(color: context.tl.grey, fontSize: 12)),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: context.tl.navy,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _activeBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFE7F6EE),
        borderRadius: BorderRadius.circular(30),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 7, color: Color(0xFF16845B)),
          SizedBox(width: 6),
          Text(
            'Sedang Aktif',
            style: TextStyle(
              color: Color(0xFF16845B),
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState({
    required IconData icon,
    required String title,
    required String message,
    VoidCallback? onRetry,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 54, 20, 40),
      child: Column(
        children: [
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              color: context.tl.fieldBg,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Icon(icon, size: 34, color: context.tl.grey),
          ),
          const SizedBox(height: 17),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: context.tl.navy,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(color: context.tl.grey, fontSize: 12, height: 1.5),
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 15),
            TextButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Coba lagi'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _competitionCard(Map<String, dynamic> item) {
    final category = item['kategori'] is Map
        ? (item['kategori']['nama_kategori'] ?? 'Tanpa kategori').toString()
        : 'Tanpa kategori';
    final organizer = (item['penyelenggara'] ?? '-').toString();
    final poster = ApiService.publicStorageUrl(
      item['poster_lomba']?.toString(),
    );

    return CompetitionPosterCard(
      compact: true,
      height: 278,
      title: (item['nama_lomba'] ?? 'Lomba tanpa nama').toString(),
      posterUrl: poster,
      category: category,
      organizer: organizer,
      date: _dateText(item['tanggal_pelaksanaan']),
      status: 'Aktif',
      meta: 'Sedang berlangsung',
      onTap: () => _showDetail(item),
    );
  }

  Widget _searchField() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        controller: _search,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: 'Cari nama, kategori, penyelenggara',
          hintStyle: TextStyle(color: context.tl.grey, fontSize: 12),
          prefixIcon: Icon(Icons.search_rounded, color: context.tl.grey),
          suffixIcon: _search.text.isEmpty
              ? null
              : IconButton(
                  onPressed: _search.clear,
                  icon: const Icon(Icons.close_rounded),
                ),
          filled: true,
          fillColor: context.tl.surface,
          contentPadding: const EdgeInsets.symmetric(vertical: 17),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(color: context.tl.fieldBorder),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(color: context.tl.navy, width: 1.2),
          ),
        ),
      ),
    );
  }

  Widget _listHeader(int total) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 25, 20, 13),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Daftar Lomba',
              style: TextStyle(
                color: context.tl.navy,
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
            decoration: BoxDecoration(
              color: context.tl.cream,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$total lomba',
              style: TextStyle(
                color: context.tl.primary,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;

    return Scaffold(
      backgroundColor: context.tl.background,
      body: SafeArea(
        child: RefreshIndicator(
          color: context.tl.primary,
          backgroundColor: context.tl.creamLight,
          onRefresh: _load,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TLPlayful.decoratedHeading(
                      context,
                      title: 'Active competitions.',
                      subtitle:
                          'Pantau dan temukan kompetisi yang sedang berlangsung.',
                      icon: Icons.emoji_events_rounded,
                      accent: context.tl.mint,
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(20, 10, 20, 2),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: context.tl.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: .12),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Icon(
                              Icons.emoji_events_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 13),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'COMPETITION MANAGEMENT.',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  _loading
                                      ? 'Memuat kompetisi...'
                                      : '${_items.length} lomba sedang aktif',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                const Text(
                                  'Hanya lomba berstatus aktif yang ditampilkan.',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 10.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    _searchField(),
                    _listHeader(items.length),
                  ],
                ),
              ),

              if (_loading)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: context.tl.primary,
                    ),
                  ),
                )
              else if (_error != null)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: _emptyState(
                    icon: Icons.cloud_off_rounded,
                    title: 'Lomba gagal dimuat',
                    message: _error!,
                    onRetry: _load,
                  ),
                )
              else if (_items.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: _emptyState(
                    icon: Icons.emoji_events_outlined,
                    title: 'Belum ada lomba aktif',
                    message:
                        'Lomba yang sudah selesai atau tidak aktif dapat dilihat melalui menu Pengajuan.',
                  ),
                )
              else if (items.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: _emptyState(
                    icon: Icons.search_off_rounded,
                    title: 'Lomba tidak ditemukan',
                    message:
                        'Coba gunakan kata kunci nama lomba, kategori, atau penyelenggara yang lain.',
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverLayoutBuilder(
                    builder: (context, constraints) {
                      final twoColumns = constraints.crossAxisExtent >= 300;
                      return SliverGrid(
                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: twoColumns ? 2 : 1,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          mainAxisExtent: 278,
                        ),
                        delegate: SliverChildBuilderDelegate(
                          (context, index) =>
                              _competitionCard(items[index]),
                          childCount: items.length,
                        ),
                      );
                    },
                  ),
                ),

              SliverToBoxAdapter(
                child: SizedBox(
                  height: 120 + MediaQuery.paddingOf(context).bottom,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
