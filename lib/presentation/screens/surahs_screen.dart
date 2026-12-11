import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../main.dart';

import '../../core/theme/app_colors.dart';
import '../../data/repositories/quran_repository.dart';
import '../../logic/surahs_bloc/surahs_bloc.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import '../widgets/surah_tile.dart';
import 'reader_screen.dart';

class SurahsScreen extends StatelessWidget {
  const SurahsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Create the Bloc and immediately ask it to load the surahs.
    return BlocProvider(
      create: (context) => SurahsBloc(
        repository: context.read<QuranRepository>(),
      )..add(const LoadSurahs()),
      child: const _SurahsView(),
    );
  }
}

class _SurahsView extends StatelessWidget {
  const _SurahsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'القرآن الكريم',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(tooltip: 'الإشعارات', icon: const Icon(Icons.notifications_none_rounded), onPressed: () => showDialog(context: context, builder: (_) => const AlertDialog(title: Text('الإشعارات'), content: Text('لا توجد إشعارات حالياً.')))),
          IconButton(tooltip: 'الوضع الليلي', icon: Icon(quranDarkMode.value ? Icons.light_mode_rounded : Icons.dark_mode_rounded), onPressed: () async { quranDarkMode.value = !quranDarkMode.value; final p = await SharedPreferences.getInstance(); await p.setBool('dark_mode', quranDarkMode.value); }),
        ],
      ),
      bottomNavigationBar: NavigationBar(selectedIndex: 0, onDestinationSelected: (i) { if (i == 3) showModalBottomSheet(context: context, builder: (_) => SafeArea(child: ListTile(leading: const Icon(Icons.dark_mode), title: const Text('الوضع الليلي'), trailing: Switch(value: quranDarkMode.value, onChanged: (v) async { quranDarkMode.value = v; final p = await SharedPreferences.getInstance(); await p.setBool('dark_mode', v); } )))); else if (i != 0) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('القسم قيد التجهيز'))); }, destinations: const [NavigationDestination(icon: Icon(Icons.menu_book_rounded), label: 'القرآن'), NavigationDestination(icon: Icon(Icons.favorite_border_rounded), label: 'الأذكار'), NavigationDestination(icon: Icon(Icons.explore_outlined), label: 'القبلة'), NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'الإعدادات')]),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
            child: TextField(
              onChanged: (value) =>
                  context.read<SurahsBloc>().add(SearchSurahs(value)),
              decoration: InputDecoration(
                hintText: 'ابحث عن سورة...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.pageBackground,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<SurahsBloc, SurahsState>(
              builder: (context, state) {
                if (state is SurahsLoaded) {
                  if (state.visibleSurahs.isEmpty) {
                    return const Center(
                      child: Text(
                        'لا توجد نتائج',
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColors.textLight,
                        ),
                      ),
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: state.visibleSurahs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final surah = state.visibleSurahs[index];
                      return SurahTile(
                        surah: surah,
                        onTap: () {
                          SharedPreferences.getInstance().then((p) { p.setInt('last_surah', surah.number); p.setString('last_surah_name', surah.name); });
                          Navigator.of(context).push(MaterialPageRoute(builder: (_) => ReaderScreen(surah: surah))); 
                        },
                      );
                    },
                  );
                }

                if (state is SurahsError) {
                  return ErrorView(
                    message: state.message,
                    onRetry: () =>
                        context.read<SurahsBloc>().add(const LoadSurahs()),
                  );
                }

                // SurahsInitial / SurahsLoading
                return const LoadingView();
              },
            ),
          ),
        ],
      ),
    );
  }
}
