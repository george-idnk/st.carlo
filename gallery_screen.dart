import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/gallery_photo.dart';
import '../../providers/auth_provider.dart';
import '../../providers/gallery_provider.dart';
import '../../widgets/byzantine_header.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: GalleryCategory.values.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final isAdmin = context.watch<AuthProvider>().isAdminLoggedIn;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      appBar: AppBar(
        title: const Text('معرض الصور'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: Column(
            children: [
              const ByzantineHeader(height: 14),
              TabBar(
                controller: _tabController,
                isScrollable: true,
                tabs: GalleryCategory.values.map((c) => Tab(text: c.labelAr)).toList(),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: isAdmin
          ? FloatingActionButton(
              onPressed: () {
                // في تطبيق حقيقي: استدعاء image_picker ثم gallery_provider.uploadPhoto
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('اختر صورة من المعرض لرفعها (image_picker)')),
                );
              },
              child: const Icon(Icons.add_a_photo_outlined),
            )
          : null,
      body: TabBarView(
        controller: _tabController,
        children: GalleryCategory.values.map((category) {
          return Consumer<GalleryProvider>(
            builder: (context, provider, _) {
              final photos = provider.byCategory(category);
              if (photos.isEmpty) {
                return Center(
                  child: Text('لا توجد صور في هذا القسم بعد',
                      style: AppTextStyles.body(onSurface.withValues(alpha: 0.6))),
                );
              }
              return GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: photos.length,
                itemBuilder: (_, i) {
                  final photo = photos[i];
                  return GestureDetector(
                    onTap: () => _openFullScreen(context, photo),
                    child: Hero(
                      tag: photo.id,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: CachedNetworkImage(
                          imageUrl: photo.imageUrl,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Container(color: onSurface.withValues(alpha: 0.06)),
                          errorWidget: (_, __, ___) => Container(
                            color: onSurface.withValues(alpha: 0.06),
                            child: const Icon(Icons.image_not_supported_outlined),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          );
        }).toList(),
      ),
    );
  }

  void _openFullScreen(BuildContext context, GalleryPhoto photo) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(backgroundColor: Colors.black, foregroundColor: Colors.white),
          body: Center(
            child: Hero(
              tag: photo.id,
              child: InteractiveViewer(
                child: CachedNetworkImage(imageUrl: photo.imageUrl, fit: BoxFit.contain),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
