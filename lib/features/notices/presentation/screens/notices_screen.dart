import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/debug/debug_flags.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/theme_mode_controller.dart';
import '../providers/notices_provider.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filter_chips.dart';
import '../widgets/notices_skeleton.dart';
import '../widgets/notices_status_views.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  Future<void> _showSaveFailedSnackBar(
    BuildContext context,
    WidgetRef ref, {
    String? noticeId,
    bool markAll = false,
  }) async {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text('save_failed'.tr()),
        action: SnackBarAction(
          label: 'retry'.tr().toUpperCase(),
          onPressed: () async {
            final controller = ref.read(noticesControllerProvider.notifier);
            final ok = markAll
                ? await controller.markAllRead()
                : await controller.retryMarkAsRead(noticeId!);
            if (!context.mounted) return;
            if (!ok) {
              await _showSaveFailedSnackBar(
                context,
                ref,
                noticeId: noticeId,
                markAll: markAll,
              );
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncNotices = ref.watch(noticesControllerProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.sm,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'notices_title'.tr(),
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  asyncNotices.maybeWhen(
                    data: (data) {
                      if (data.unreadCount == 0) {
                        return const SizedBox.shrink();
                      }
                      return TextButton(
                        onPressed: data.pendingIds.contains('__all__')
                            ? null
                            : () async {
                                final ok = await ref
                                    .read(noticesControllerProvider.notifier)
                                    .markAllRead();
                                if (!context.mounted) return;
                                if (!ok) {
                                  await _showSaveFailedSnackBar(
                                    context,
                                    ref,
                                    markAll: true,
                                  );
                                }
                              },
                        child: Text(
                          'mark_all_read'.tr(),
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      );
                    },
                    orElse: () => const SizedBox.shrink(),
                  ),
                  PopupMenuButton<_MenuAction>(
                    icon: const Icon(Icons.more_vert),
                    onSelected: (action) => _onMenuAction(context, ref, action),
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: _MenuAction.languageEn,
                        child: Text('language_en'.tr()),
                      ),
                      PopupMenuItem(
                        value: _MenuAction.languageBn,
                        child: Text('language_bn'.tr()),
                      ),
                      const PopupMenuDivider(),
                      PopupMenuItem(
                        value: _MenuAction.themeSystem,
                        child: Text('theme_system'.tr()),
                      ),
                      PopupMenuItem(
                        value: _MenuAction.themeLight,
                        child: Text('theme_light'.tr()),
                      ),
                      PopupMenuItem(
                        value: _MenuAction.themeDark,
                        child: Text('theme_dark'.tr()),
                      ),
                      const PopupMenuDivider(),
                      PopupMenuItem(
                        value: _MenuAction.failLoad,
                        child: Text('debug_fail_load'.tr()),
                      ),
                      PopupMenuItem(
                        value: _MenuAction.failSave,
                        child: Text('debug_fail_save'.tr()),
                      ),
                      PopupMenuItem(
                        value: _MenuAction.forceEmpty,
                        child: Text('debug_force_empty'.tr()),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(child: _buildBody(context, ref, asyncNotices)),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<NoticesViewState> asyncNotices,
  ) {
    return asyncNotices.when(
      loading: () => const NoticesSkeleton(),
      error: (_, _) => NoticesErrorView(
        onRetry: () => ref.invalidate(noticesControllerProvider),
      ),
      data: (data) {
        return Column(
          children: [
            NoticeFilterChips(
              selected: data.filter,
              unreadCount: data.unreadCount,
              onSelected: (filter) {
                ref.read(noticesControllerProvider.notifier).setFilter(filter);
              },
            ),
            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: RefreshIndicator(
                color: AppColors.primary,
                onRefresh: () =>
                    ref.read(noticesControllerProvider.notifier).refresh(),
                child: _buildList(context, ref, data),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildList(
    BuildContext context,
    WidgetRef ref,
    NoticesViewState data,
  ) {
    final visible = data.visibleNotices;

    if (data.notices.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [SizedBox(height: 120), NoticesEmptyView()],
      );
    }

    if (visible.isEmpty && data.filter == NoticeFilter.unread) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [
          SizedBox(height: 120),
          NoticesEmptyView(
            titleKey: 'caught_up_title',
            subtitleKey: 'caught_up_subtitle',
            icon: Icons.check_circle_outline_rounded,
          ),
        ],
      );
    }

    if (visible.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [SizedBox(height: 120), NoticesEmptyView()],
      );
    }

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      itemCount: visible.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) {
        final notice = visible[index];
        return NoticeCard(
          notice: notice,
          expanded: data.expandedId == notice.id,
          onTap: () async {
            final ok = await ref
                .read(noticesControllerProvider.notifier)
                .onNoticeTap(notice.id);
            if (!context.mounted) return;
            if (!ok) {
              await _showSaveFailedSnackBar(context, ref, noticeId: notice.id);
            }
          },
        );
      },
    );
  }

  Future<void> _onMenuAction(
    BuildContext context,
    WidgetRef ref,
    _MenuAction action,
  ) async {
    final debug = ref.read(debugFlagsStoreProvider);
    final theme = ref.read(themeModeControllerProvider.notifier);

    switch (action) {
      case _MenuAction.languageEn:
        await context.setLocale(const Locale('en'));
      case _MenuAction.languageBn:
        await context.setLocale(const Locale('bn'));
      case _MenuAction.themeSystem:
        theme.setMode(ThemeMode.system);
      case _MenuAction.themeLight:
        theme.setMode(ThemeMode.light);
      case _MenuAction.themeDark:
        theme.setMode(ThemeMode.dark);
      case _MenuAction.failLoad:
        debug.armFailNextLoad();
        ref.invalidate(noticesControllerProvider);
      case _MenuAction.failSave:
        debug.armFailNextSave();
      case _MenuAction.forceEmpty:
        debug.toggleForceEmpty();
        ref.invalidate(noticesControllerProvider);
    }
  }
}

enum _MenuAction {
  languageEn,
  languageBn,
  themeSystem,
  themeLight,
  themeDark,
  failLoad,
  failSave,
  forceEmpty,
}
