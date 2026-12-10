import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/notice.dart';

String noticeTitle(BuildContext context, Notice notice) {
  return context.locale.languageCode == 'bn' ? notice.titleBn : notice.titleEn;
}

String noticeBody(BuildContext context, Notice notice) {
  return context.locale.languageCode == 'bn' ? notice.bodyBn : notice.bodyEn;
}

String categoryLabel(NoticeCategory category) {
  return switch (category) {
    NoticeCategory.classes => 'category_classes'.tr(),
    NoticeCategory.exams => 'category_exams'.tr(),
    NoticeCategory.general => 'category_general'.tr(),
  };
}

String relativeTimeLabel(String publishedAt) {
  final parts = publishedAt.split(':');
  if (parts.length < 2) return publishedAt;

  final now = DateTime.now();
  final published = DateTime(
    now.year,
    now.month,
    now.day,
    int.tryParse(parts[0]) ?? 0,
    int.tryParse(parts[1]) ?? 0,
    parts.length > 2 ? int.tryParse(parts[2]) ?? 0 : 0,
  );

  var diff = now.difference(published);
  if (diff.isNegative) {
    diff = published.difference(now);
  }

  if (diff.inMinutes < 1) return 'time_just_now'.tr();
  if (diff.inHours < 1) {
    return 'time_minutes_ago'.tr(namedArgs: {'count': '${diff.inMinutes}'});
  }
  return 'time_hours_ago'.tr(
    namedArgs: {'count': '${diff.inHours == 0 ? 1 : diff.inHours}'},
  );
}

IconData categoryIcon(NoticeCategory category) {
  return switch (category) {
    NoticeCategory.classes => Icons.videocam_rounded,
    NoticeCategory.exams => Icons.campaign_rounded,
    NoticeCategory.general => Icons.notifications_rounded,
  };
}
