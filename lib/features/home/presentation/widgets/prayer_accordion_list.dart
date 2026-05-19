import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/features/home/domain/entities/prayer_notif_settings_entity.dart';
import 'package:sakeena_app/features/home/domain/entities/prayer_times_entity.dart';

import 'prayer_accordion_item.dart';

class PrayerAccordionList extends StatefulWidget {
  final PrayerTimesEntity today;
  final Map<PrayerName, PrayerNotifSettingsEntity> settings;
  final Function(PrayerNotifSettingsEntity) onSettingsChanged;

  const PrayerAccordionList({
    super.key,
    required this.today,
    required this.settings,
    required this.onSettingsChanged,
  });

  @override
  State<PrayerAccordionList> createState() => _PrayerAccordionListState();
}

class _PrayerAccordionListState extends State<PrayerAccordionList> {
  // Only one prayer expanded at a time as requested
  PrayerName? _expandedPrayer;

  @override
  Widget build(BuildContext context) {
    final prayers = PrayerName.values;
    final displayInfo = widget.today.getDisplayInfo();
    // Active prayer is current or if in sunrise window, then sunrise is active
    final activePrayer = displayInfo.prayer;

    return Padding(
      padding: EdgeInsets.only(bottom: 32.h),
      child: Column(
        children: prayers.map((p) {
          return PrayerAccordionItem(
            prayerName: p,
            prayerTime: widget.today.getPrayerTime(p),
            isActive: p == activePrayer,
            isExpanded: _expandedPrayer == p,
            onTap: () {
              setState(() {
                _expandedPrayer = (_expandedPrayer == p) ? null : p;
              });
            },
            settings:
                widget.settings[p] ?? PrayerNotifSettingsEntity.defaultFor(p),
            onSettingsChanged: widget.onSettingsChanged,
          );
        }).toList(),
      ),
    );
  }
}
