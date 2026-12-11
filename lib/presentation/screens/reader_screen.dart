import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/surah_model.dart';
import '../../data/repositories/quran_repository.dart';
import '../../logic/reader_cubit/reader_cubit.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import '../widgets/page_footer.dart';
import '../widgets/quran_page_view.dart';

class ReaderScreen extends StatelessWidget {
  final SurahModel surah;

  const ReaderScreen({super.key, required this.surah});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReaderCubit(
        repository: context.read<QuranRepository>(),
      )..loadSurah(surah.number),
      child: _ReaderView(surah: surah),
    );
  }
}

class _ReaderView extends StatefulWidget {
  final SurahModel surah;

  const _ReaderView({required this.surah});

  @override
  State<_ReaderView> createState() => _ReaderViewState();
}

class _ReaderViewState extends State<_ReaderView> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          widget.surah.name,
          style: const TextStyle(fontFamily: AppTheme.quranFont, fontSize: 26),
        ),
        actions: [
          IconButton(
            tooltip: 'تصغير الخط',
            icon: const Icon(Icons.zoom_out),
            onPressed: () => context.read<ReaderCubit>().decreaseFont(),
          ),
          IconButton(
            tooltip: 'تكبير الخط',
            icon: const Icon(Icons.zoom_in),
            onPressed: () => context.read<ReaderCubit>().increaseFont(),
          ),
        ],
      ),
      body: BlocBuilder<ReaderCubit, ReaderState>(
        builder: (context, state) {
          if (state is ReaderLoaded) {
            return _buildReader(state);
          }

          if (state is ReaderError) {
            return ErrorView(
              message: state.message,
              onRetry: () =>
                  context.read<ReaderCubit>().loadSurah(widget.surah.number),
            );
          }

          // ReaderInitial / ReaderLoading
          return const LoadingView();
        },
      ),
    );
  }

  Widget _buildReader(ReaderLoaded state) {
    final pages = state.surah.pages;
    final currentPage = pages[_currentPage];

    return Column(
      children: [
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            itemCount: pages.length,
            onPageChanged: (index) { setState(() => _currentPage = index); SharedPreferences.getInstance().then((p) { p.setInt('last_page_index', index); p.setInt('last_surah', widget.surah.number); }); },
            itemBuilder: (context, index) {
              return QuranPageView(
                page: pages[index],
                surah: widget.surah,
                fontSize: state.fontSize,
                isFirstPage: index == 0,
              );
            },
          ),
        ),
        PageFooter(
          mushafPage: currentPage.number,
          juz: currentPage.juz,
          currentIndex: _currentPage,
          totalPages: pages.length,
          onPrevious:
              _currentPage > 0 ? () => _goToPage(_currentPage - 1) : null,
          onNext: _currentPage < pages.length - 1
              ? () => _goToPage(_currentPage + 1)
              : null,
        ),
      ],
    );
  }
}
