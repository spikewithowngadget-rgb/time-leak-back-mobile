import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:time_leak_flutter/core/extension/l10n_ext.dart';
import 'package:time_leak_flutter/core/resources/colors.dart';
import 'package:time_leak_flutter/core/resources/style.dart';
import 'package:time_leak_flutter/feature/calendar_page/data/models/calendar_entry_model.dart';
import 'package:time_leak_flutter/feature/calendar_page/presentation/calendar_page.dart';
import 'package:time_leak_flutter/feature/calendar_page/presentation/cubit/calendar_cubit.dart';

/// Заметки выбранного дня поверх календаря. У каждой свой экран со своим меню,
/// между заметками — свайп влево-вправо. Список берётся из [CalendarCubit],
/// поэтому правки, удаление и догрузка файлов с бэка видны сразу.
class DayNotesPopup extends StatefulWidget {
  const DayNotesPopup({super.key, this.initialEntryId});

  /// С какой заметки открыть; null — с первой.
  final int? initialEntryId;

  static Future<void> show(BuildContext context, {Key? key, int? initialEntryId}) {
    final cubit = context.read<CalendarCubit>();
    return showDialog<void>(
      context: context,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: DayNotesPopup(key: key, initialEntryId: initialEntryId),
      ),
    );
  }

  @override
  State<DayNotesPopup> createState() => DayNotesPopupState();
}

class DayNotesPopupState extends State<DayNotesPopup> {
  static const _maxWidth = 560.0;
  static const _maxHeight = 680.0;
  static const _heightFactor = 0.8;
  static const _maxDots = 12;

  late final PageController _controller;
  late int _page;

  @override
  void initState() {
    super.initState();
    _page = _pageOf(widget.initialEntryId);
    _controller = PageController(initialPage: _page);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int _pageOf(int? entryId) {
    final entries = context.read<CalendarCubit>().state.savedData;
    final index = entries.indexWhere((e) => e.id == entryId);
    return index < 0 ? 0 : index;
  }

  /// Окно уже открыто, а пришёл новый запрос — например, нажали уведомление.
  /// День в кубите уже сменился, поэтому ждём кадр с новым списком.
  void showEntry(int? entryId) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _controller.hasClients) _controller.jumpToPage(_pageOf(entryId));
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * _heightFactor;

    return BlocConsumer<CalendarCubit, CalendarState>(
      // Удалили последнюю заметку дня — показывать больше нечего.
      listenWhen: (prev, curr) => prev.savedData.isNotEmpty && curr.savedData.isEmpty,
      listener: (context, state) => Navigator.of(context).pop(),
      buildWhen: (prev, curr) => prev.savedData != curr.savedData || prev.clickedDate != curr.clickedDate,
      builder: (context, state) {
        final entries = state.savedData;
        if (entries.isEmpty) return const SizedBox.shrink();
        final page = _page.clamp(0, entries.length - 1);

        return Dialog(
          backgroundColor: AppColors.backgroundColor,
          insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxWidth),
            child: SizedBox(
              height: height > _maxHeight ? _maxHeight : height,
              child: Column(
                children: [
                  _Header(date: state.clickedDate ?? entries[page].date, page: page, count: entries.length),
                  Expanded(child: _buildPages(entries)),
                  if (entries.length > 1 && entries.length <= _maxDots) _PageDots(page: page, count: entries.length),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPages(List<CalendarEntryModel> entries) {
    return PageView.builder(
      controller: _controller,
      itemCount: entries.length,
      onPageChanged: (index) => setState(() => _page = index),
      itemBuilder: (context, index) {
        return SingleChildScrollView(
          key: ValueKey(entries[index].id),
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: EntryItemWidget(entry: entries[index]),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.date, required this.page, required this.count});

  final DateTime date;
  final int page;
  final int count;

  @override
  Widget build(BuildContext context) {
    final title = DateFormat.yMMMMd(context.l10n.localeName).format(date);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 4, 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppStyle.style(17, fontWeight: FontWeight.w700, color: AppColors.black),
            ),
          ),
          if (count > 1)
            Text(
              '${page + 1} / $count',
              style: AppStyle.style(14, fontWeight: FontWeight.w600, color: AppColors.grey2),
            ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close, color: AppColors.grey2),
            visualDensity: VisualDensity.compact,
          ),
        ],
      ),
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({required this.page, required this.count});

  final int page;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var index = 0; index < count; index++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: index == page ? AppColors.buttonColor : AppColors.grey,
              ),
            ),
        ],
      ),
    );
  }
}
