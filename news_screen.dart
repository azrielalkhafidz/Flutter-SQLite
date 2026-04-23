import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  static const _newsItems = [
    {
      'title': 'Workshop Modern UI/UX Design 2026',
      'summary': 'Ikuti workshop intensif selama 2 hari bersama desainer profesional dari industri terkemuka.',
      'date': '25 Mei 2026',
      'category': 'Workshop',
      'categoryColor': 'blue',
    },
    {
      'title': 'Lomba Coding Nasional 2026',
      'summary': 'Kompetisi coding bergengsi tingkat nasional terbuka untuk mahasiswa aktif semester 3 ke atas.',
      'date': '2 Juni 2026',
      'category': 'Kompetisi',
      'categoryColor': 'green',
    },
    {
      'title': 'Seminar Cyber Security & Ethical Hacking',
      'summary': 'Pelajari teknik keamanan jaringan terbaru dari pakar cyber security berpengalaman.',
      'date': '10 Juni 2026',
      'category': 'Seminar',
      'categoryColor': 'orange',
    },
    {
      'title': 'Penerimaan Mahasiswa Baru Jalur Prestasi',
      'summary': 'Kampus membuka jalur penerimaan khusus bagi calon mahasiswa berprestasi di bidang akademik dan non-akademik.',
      'date': '15 Juni 2026',
      'category': 'Pengumuman',
      'categoryColor': 'purple',
    },
    {
      'title': 'Beasiswa Unggulan Semester Genap 2026',
      'summary': 'Daftarkan diri Anda untuk beasiswa unggulan yang mencakup biaya kuliah penuh dan tunjangan bulanan.',
      'date': '20 Juni 2026',
      'category': 'Beasiswa',
      'categoryColor': 'red',
    },
  ];

  Color _categoryColor(String color) {
    switch (color) {
      case 'blue': return const Color(0xFF2563EB);
      case 'green': return const Color(0xFF16A34A);
      case 'orange': return const Color(0xFFEA580C);
      case 'purple': return const Color(0xFF7C3AED);
      case 'red': return const Color(0xFFDC2626);
      default: return AppColors.primary;
    }
  }

  Color _categoryBg(String color) {
    switch (color) {
      case 'blue': return const Color(0xFFEFF6FF);
      case 'green': return const Color(0xFFF0FFF4);
      case 'orange': return const Color(0xFFFFF7ED);
      case 'purple': return const Color(0xFFF5F3FF);
      case 'red': return const Color(0xFFFFF5F5);
      default: return AppColors.primaryFixed;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Berita Kampus',
          style: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w700,
            color: AppColors.onBackground,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search_rounded, color: AppColors.primary),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        itemCount: _newsItems.length,
        itemBuilder: (context, index) {
          final item = _newsItems[index];
          final catColor = item['categoryColor'] as String;
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _buildNewsCard(item, catColor),
          );
        },
      ),
    );
  }

  Widget _buildNewsCard(Map<String, String> item, String catColor) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category badge + Date row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _categoryBg(catColor),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Text(
                        item['category']!,
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: _categoryColor(catColor),
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    Text(
                      item['date']!,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: AppColors.outline,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Title
                Text(
                  item['title']!,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.onSurface,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),

                // Summary
                Text(
                  item['summary']!,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppColors.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),

                // Read more
                Row(
                  children: [
                    Text(
                      'Selengkapnya',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      size: 14,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
