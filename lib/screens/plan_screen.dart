import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';

import '../l10n/l10n.dart';
import '../logic/downloader.dart';
import '../logic/ics_service.dart';
import '../logic/plan_service.dart';
import '../logic/stats_service.dart';
import '../models/exam.dart';
import '../models/planned_block.dart';
import '../models/study_style.dart';
import '../state/tracker_provider.dart';
import '../theme/silk.dart';
import '../widgets/plan_block_tile.dart';

String _fmt(int minutes) {
  final h = minutes ~/ 60;
  final m = minutes % 60;
  if (h > 0 && m > 0) return '${h}h ${m}m';
  if (h > 0) return '${h}h';
  return '${m}m';
}

class PlanView extends ConsumerStatefulWidget {
  const PlanView({super.key});
  @override
  ConsumerState<PlanView> createState() => _PlanViewState();
}

class _PlanViewState extends ConsumerState<PlanView> {
  DateTime _selectedDay = StatsService.dayOnly(DateTime.now());
  DateTime _focusedMonth = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(trackerControllerProvider);
    final ctrl = ref.read(trackerControllerProvider.notifier);
    final now = DateTime.now();

    final dayBlocks = PlanService.blocksForDay(state.blocks, _selectedDay);

    return ListView(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 24),
      children: [
        Text(context.l10n.navPlan,
            style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: Silk.onSurface)),
        const SizedBox(height: 4),
        Text(context.l10n.planSubtitle,
            style: TextStyle(color: Silk.onSurfaceVar)),
        const SizedBox(height: 20),

        // --- calendar lunar ---
        Neu(
          padding: const EdgeInsets.all(8),
          child: TableCalendar(
            locale: context.l10n.localeName,
            firstDay: DateTime.now().subtract(const Duration(days: 365)),
            lastDay: DateTime.now().add(const Duration(days: 365)),
            focusedDay: _focusedMonth,
            currentDay: StatsService.dayOnly(now),
            selectedDayPredicate: (d) => StatsService.dayOnly(d) == _selectedDay,
            startingDayOfWeek: StartingDayOfWeek.monday,
            availableCalendarFormats: const {CalendarFormat.month: 'Lună'},
            onDaySelected: (sel, foc) => setState(() {
              _selectedDay = StatsService.dayOnly(sel);
              _focusedMonth = foc;
            }),
            onPageChanged: (foc) => _focusedMonth = foc,
            calendarStyle: const CalendarStyle(
              outsideDaysVisible: false,
              todayDecoration: BoxDecoration(
                  color: Color(0x335B8DEF), shape: BoxShape.circle),
              todayTextStyle: TextStyle(color: Silk.primary),
              selectedDecoration:
                  BoxDecoration(color: Silk.primary, shape: BoxShape.circle),
            ),
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
              titleTextStyle: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w800, color: Silk.onSurface),
            ),
            eventLoader: (day) {
              final d = StatsService.dayOnly(day);
              // doar examenele -> culoarea fiecaruia (fara punctele de plan)
              return [
                for (final e in state.exams)
                  if (StatsService.dayOnly(e.dateTime) == d) Color(e.colorValue),
              ];
            },
            calendarBuilders: CalendarBuilders(
              markerBuilder: (_, day, events) {
                if (events.isEmpty) return null;
                return Positioned(
                  bottom: 4,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: events.take(4).map((e) {
                      return Container(
                        width: 6,
                        height: 6,
                        margin: const EdgeInsets.symmetric(horizontal: 1),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle, color: e as Color),
                      );
                    }).toList(),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(context.l10n.calendarLegend,
            style: TextStyle(fontSize: 12, color: Silk.onSurfaceVar)),
        const SizedBox(height: 20),

        // --- examene apropiate ---
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(context.l10n.exams,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            Flexible(
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                if (state.exams.isNotEmpty)
                  GestureDetector(
                    onTap: () => _exportAllToCalendar(),
                    child: const Icon(Icons.calendar_month_rounded,
                        color: Silk.primary, size: 22),
                  ),
                const SizedBox(width: 10),
                Flexible(
                  child: GestureDetector(
                    onTap: () => _addExamSheet(ctrl),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.add_circle,
                          color: Silk.primary, size: 20),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(context.l10n.addExam,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                color: Silk.primary,
                                fontWeight: FontWeight.w700)),
                      ),
                    ]),
                  ),
                ),
              ]),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (state.exams.isEmpty)
          Neu(
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text(context.l10n.noExams,
                    style: TextStyle(color: Silk.onSurfaceVar)),
              ),
            ),
          )
        else
          ...(([...state.exams]..sort((a, b) => a.dateTime.compareTo(b.dateTime)))
              .map((e) {
            final days = e.daysUntil(now);
            final past = days < 0;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Dismissible(
                key: ValueKey('exam_${e.id}'),
                direction: DismissDirection.endToStart,
                background: _delBg(),
                onDismissed: (_) => ctrl.deleteExam(e),
                child: Neu(
                  small: true,
                  onTap: () => _addExamSheet(ctrl, edit: e),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: past ? Silk.onSurfaceVar : Color(e.colorValue),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: Icon(Icons.school_rounded,
                            color: Colors.white, size: 22),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(e.name,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: Silk.onSurface)),
                            Text(
                                '${e.kindLabel(context.l10n)}${e.format != ExamFormat.none ? " • ${e.format.label(context.l10n)}" : ""}',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontSize: 12, color: Silk.onSurfaceVar)),
                            // pe rand separat, ca sa nu se taie pe ecrane inguste
                            Text('${_fmtDate(e.dateTime)}, ${_fmtTime(e.dateTime)}',
                                style: TextStyle(
                                    fontSize: 12, color: Silk.onSurfaceVar)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        past
                            ? context.l10n.past
                            : days == 0
                                ? context.l10n.todayCaps
                                : context.l10n.inDays(days),
                        style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: past
                                ? Silk.onSurfaceVar
                                : days == 0
                                    ? const Color(0xFFE5484D)
                                    : Silk.primary),
                      ),
                    ],
                  ),
                ),
              ),
            );
          })),
        const SizedBox(height: 24),

        // --- planul zilei selectate ---
        Text(_dayLabel(_selectedDay),
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        if (dayBlocks.isEmpty)
          Neu(
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text(context.l10n.noBlocks,
                    style: TextStyle(color: Silk.onSurfaceVar)),
              ),
            ),
          )
        else
          ...dayBlocks.map((b) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Dismissible(
                key: ValueKey(b.id),
                direction: DismissDirection.endToStart,
                background: _delBg(),
                onDismissed: (_) => ctrl.deleteBlock(b),
                child: Neu(
                  small: true,
                  child: PlanBlockTile(
                    block: b,
                    studiedMinutes: PlanService.minutesForSubjectOnDay(
                        state.sessions, b.subject, b.date),
                    onToggleDone: () => ctrl.toggleBlockDone(b),
                    onUnitDelta: (d) => ctrl.changeBlockUnits(b, d),
                    onDelete: () => ctrl.deleteBlock(b),
                    categoryLabel: _categoryFor(b, state.exams),
                  ),
                ),
              ),
            );
          }),

      ],
    );
  }

  /// Eticheta "Examen · Scris" pentru task-urile generate dintr-un examen.
  String? _categoryFor(PlannedBlock b, List<Exam> exams) {
    if (b.examId == null) return null;
    final matches = exams.where((x) => x.id == b.examId);
    if (matches.isEmpty) return null;
    final e = matches.first;
    return e.format == ExamFormat.none
        ? e.kindLabel(context.l10n)
        : '${e.kindLabel(context.l10n)} · ${e.format.label(context.l10n)}';
  }

  Widget _delBg() => Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        decoration: BoxDecoration(
            color: const Color(0xFFE5484D),
            borderRadius: BorderRadius.circular(20)),
        child: Icon(Icons.delete, color: Colors.white),
      );

  // ---------- bottom sheets ----------

  /// Exporta TOATE examenele + planurile lor intr-un fisier .ics (Calendar).
  Future<void> _exportAllToCalendar() async {
    final state = ref.read(trackerControllerProvider);
    final ics = IcsService.allExamsCalendar(
      exams: state.exams,
      blocks: state.blocks,
      stamp: DateTime.now(),
      reminderHour: state.settings.primaryHour,
      l10n: context.l10n,
    );
    // iPad-ul are nevoie de un punct de ancorare pentru fereastra de share
    final box = context.findRenderObject() as RenderBox?;
    final origin = box == null || !box.hasSize
        ? null
        : Rect.fromCenter(
            center: box.localToGlobal(box.size.center(Offset.zero)),
            width: 1,
            height: 1);
    final result = await downloadText(
        'stressy_examene.ics', ics, 'text/calendar',
        origin: origin);
    // pe telefon, fereastra de share e deja feedback
    if (mounted && result != ExportResult.shared) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(result == ExportResult.downloaded
            ? context.l10n.calendarDownloaded
            : context.l10n.calendarExportFailed),
      ));
    }
  }

  /// Adauga sau (daca [edit] != null) editeaza un examen.
  Future<void> _addExamSheet(TrackerController ctrl, {Exam? edit}) async {
    final exam = await showModalBottomSheet<Exam>(
      context: context,
      backgroundColor: Silk.bg,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (_) => _ExamSheet(
          initialDay: _selectedDay,
          initialStyle:
              ref.read(trackerControllerProvider).settings.studyStyle,
          existing: edit,
          onDelete: edit == null ? null : () => ctrl.deleteExam(edit),
          university:
              ref.read(trackerControllerProvider).settings.universityGrades),
    );
    if (exam == null) return;
    if (edit != null) {
      ctrl.updateExam(exam);
    } else {
      ctrl.addExam(exam);
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(edit != null ? context.l10n.examUpdated : context.l10n.examAdded),
      ));
    }
  }

  String _fmtDate(DateTime d) => formatDate(context.l10n, d);
  String _fmtTime(DateTime d) =>
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

  String _dayLabel(DateTime d) {
    final now = StatsService.dayOnly(DateTime.now());
    final diff = d.difference(now).inDays;
    if (diff == 0) return context.l10n.today;
    if (diff == 1) return context.l10n.tomorrow;
    if (diff == -1) return context.l10n.yesterday;
    return formatWeekday(context.l10n, d);
  }
}


/// Selector pentru stilul de invatare (Distribuit / Intensiv).
class StyleSelector extends StatelessWidget {
  final StudyStyle value;
  final ValueChanged<StudyStyle> onChanged;
  const StyleSelector({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: StudyStyle.values.map((s) {
        final selected = s == value;
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: GestureDetector(
            onTap: () => onChanged(s),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: selected ? Silk.primary.withValues(alpha: 0.12) : Silk.bg,
                borderRadius: BorderRadius.circular(14),
                boxShadow: selected ? null : Silk.raisedSoft(),
                border: selected
                    ? Border.all(color: Silk.primary, width: 1.5)
                    : null,
              ),
              child: Row(
                children: [
                  Text(s.emoji, style: TextStyle(fontSize: 22)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.label(context.l10n),
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: selected
                                    ? Silk.primary
                                    : Silk.onSurface)),
                        Text(s.description(context.l10n),
                            style: TextStyle(
                                fontSize: 11, color: Silk.onSurfaceVar)),
                      ],
                    ),
                  ),
                  if (selected)
                    Icon(Icons.check_circle,
                        color: Silk.primary, size: 20),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// Sheet pentru adaugarea unui examen pe calendar.
class _ExamSheet extends StatefulWidget {
  final DateTime initialDay;
  final StudyStyle initialStyle;
  final Exam? existing; // != null => editare
  final VoidCallback? onDelete;
  final bool university;
  const _ExamSheet(
      {required this.initialDay,
      required this.initialStyle,
      this.existing,
      this.onDelete,
      required this.university});
  @override
  State<_ExamSheet> createState() => _ExamSheetState();
}

class _ExamSheetState extends State<_ExamSheet> {
  late final _ctrl = TextEditingController(text: widget.existing?.name ?? '');
  late final _customCtrl =
      TextEditingController(text: widget.existing?.customLabel ?? '');
  late DateTime _date =
      widget.existing?.dateTime ?? widget.initialDay;
  late TimeOfDay _time = widget.existing != null
      ? TimeOfDay(
          hour: widget.existing!.dateTime.hour,
          minute: widget.existing!.dateTime.minute)
      : const TimeOfDay(hour: 9, minute: 0);

  late ExamKind _kind = widget.existing?.kind ?? ExamKind.examen;
  late ExamFormat _format = widget.existing?.format ?? ExamFormat.scris;
  late int _color = widget.existing?.colorValue ??
      kExamColors[math.Random().nextInt(kExamColors.length)];

  late bool _autoPlan = widget.existing?.hoursPerDay != null;
  late int _hoursPerDay = widget.existing?.hoursPerDay ?? 2;
  late DateTime _notifyFrom = widget.existing?.notifyFrom ??
      StatsService.dayOnly(DateTime.now());
  late final _planNoteCtrl =
      TextEditingController(text: widget.existing?.planNote ?? '');

  // pentru sincronizarea cu Note
  late int _year = widget.existing?.year ?? 1;
  late int _semester = widget.existing?.semester ?? 1;
  late int _credits = widget.existing?.credits ?? 0;
  late final _gradeCtrl = TextEditingController(
      text: widget.existing?.grade?.toString() ?? '');
  late int _weight = widget.existing?.weightPercent ?? 100;

  @override
  void dispose() {
    _ctrl.dispose();
    _customCtrl.dispose();
    _gradeCtrl.dispose();
    _planNoteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.existing != null;
    return Padding(
      padding: EdgeInsets.fromLTRB(
          24, 24, 24, MediaQuery.of(context).viewInsets.bottom + 28),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SheetHeader(editing ? context.l10n.editExam : context.l10n.addExam),
            const SizedBox(height: 22),
            _lbl(context.l10n.subjectOrName),
            const SizedBox(height: 8),
            NeuInset(
              radius: 16,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: TextField(
                controller: _ctrl,
                decoration: InputDecoration(
                    border: InputBorder.none, hintText: context.l10n.examNameHint),
              ),
            ),
            const SizedBox(height: 18),
            // tip
            _lbl(context.l10n.typeCaps),
            const SizedBox(height: 8),
            Row(
              children: ExamKind.values
                  .map((k) => Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: _pill(k.label(context.l10n), _kind == k,
                              () => setState(() => _kind = k)),
                        ),
                      ))
                  .toList(),
            ),
            if (_kind == ExamKind.altele) ...[
              const SizedBox(height: 8),
              NeuInset(
                radius: 14,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                child: TextField(
                  controller: _customCtrl,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: context.l10n.customKindHint),
                ),
              ),
            ],
            const SizedBox(height: 14),
            // forma
            _lbl(context.l10n.formatCaps),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                    child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _pill(context.l10n.formatWritten, _format == ExamFormat.scris,
                      () => setState(() => _format = ExamFormat.scris)),
                )),
                Expanded(
                    child: _pill(context.l10n.formatOral, _format == ExamFormat.oral,
                        () => setState(() => _format = ExamFormat.oral))),
              ],
            ),
            const SizedBox(height: 14),
            // culoare
            Row(
              children: [
                _lbl(context.l10n.colorCaps),
                const Spacer(),
                GestureDetector(
                  onTap: () => setState(() => _color = kExamColors[
                      math.Random().nextInt(kExamColors.length)]),
                  child: Row(children: [
                    const Icon(Icons.shuffle_rounded,
                        size: 16, color: Silk.primary),
                    const SizedBox(width: 4),
                    Text(context.l10n.random,
                        style: TextStyle(
                            fontSize: 12,
                            color: Silk.primary,
                            fontWeight: FontWeight.w700)),
                  ]),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: kExamColors.map((c) {
                final sel = _color == c;
                return GestureDetector(
                  onTap: () => setState(() => _color = c),
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: Color(c),
                      shape: BoxShape.circle,
                      border: sel
                          ? Border.all(color: Silk.onSurface, width: 3)
                          : null,
                    ),
                    child: sel
                        ? const Icon(Icons.check,
                            color: Colors.white, size: 18)
                        : null,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),
            // data + ora
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () async {
                      final p = await showDatePicker(
                        context: context,
                        initialDate: _date,
                        firstDate:
                            DateTime.now().subtract(const Duration(days: 1)),
                        lastDate: DateTime.now().add(const Duration(days: 730)),
                      );
                      if (p != null) {
                        setState(() {
                          _date = p;
                          // planul trebuie sa se termine inainte de examen
                          if (!_notifyFrom.isBefore(
                              StatsService.dayOnly(p))) {
                            _notifyFrom = StatsService.dayOnly(
                                p.subtract(const Duration(days: 1)));
                          }
                        });
                      }
                    },
                    child: _field(context.l10n.dateCaps,
                        formatDate(context.l10n, _date)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () async {
                      final p = await showTimePicker(
                          context: context, initialTime: _time);
                      if (p != null) setState(() => _time = p);
                    },
                    child: _field(context.l10n.timeCaps,
                        '${_time.hour.toString().padLeft(2, '0')}:${_time.minute.toString().padLeft(2, '0')}'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            // plan de invatat (ore/zi)
            Neu(
              small: true,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(context.l10n.makePlan,
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Silk.onSurface)),
                      ),
                      Switch(
                        value: _autoPlan,
                        activeThumbColor: Colors.white,
                        activeTrackColor: Silk.primary,
                        onChanged: (v) => setState(() => _autoPlan = v),
                      ),
                    ],
                  ),
                  if (_autoPlan) ...[
                    Divider(color: Silk.divider),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Text(context.l10n.hoursPerDay,
                            style: TextStyle(color: Silk.onSurfaceVar)),
                        const Spacer(),
                        NeuButton(
                          padding: const EdgeInsets.all(8),
                          radius: 10,
                          onTap: () => setState(() =>
                              _hoursPerDay = (_hoursPerDay - 1).clamp(1, 16)),
                          child: Icon(Icons.remove,
                              color: Silk.primary, size: 16),
                        ),
                        SizedBox(
                            width: 48,
                            child: Text('${_hoursPerDay}h',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontWeight: FontWeight.w800))),
                        NeuButton(
                          padding: const EdgeInsets.all(8),
                          radius: 10,
                          onTap: () => setState(() =>
                              _hoursPerDay = (_hoursPerDay + 1).clamp(1, 16)),
                          child: Icon(Icons.add,
                              color: Silk.primary, size: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () async {
                        final p = await showDatePicker(
                          context: context,
                          initialDate: _notifyFrom,
                          firstDate:
                              DateTime.now().subtract(const Duration(days: 1)),
                          lastDate: _date,
                        );
                        if (p != null) {
                          setState(
                              () => _notifyFrom = StatsService.dayOnly(p));
                        }
                      },
                      child: _field(context.l10n.startStudyFrom,
                          formatDate(context.l10n, _notifyFrom)),
                    ),
                    const SizedBox(height: 10),
                    _lbl(context.l10n.dailyTask),
                    const SizedBox(height: 6),
                    NeuInset(
                      radius: 12,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      child: TextField(
                        controller: _planNoteCtrl,
                        maxLines: 2,
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: context.l10n.dailyTaskHint),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 18),
            // --- pentru sectiunea Note ---
            _lbl(context.l10n.showsInGrades),
            const SizedBox(height: 8),
            Neu(
              small: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      context.l10n.groupingInfo,
                      style:
                          TextStyle(fontSize: 11, color: Silk.onSurfaceVar)),
                  const SizedBox(height: 14),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _labeledStepper(context.l10n.yearCaps, _year,
                            (d) => setState(() => _year = (_year + d).clamp(1, 6))),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _lbl(context.l10n.semesterCaps),
                            const SizedBox(height: 8),
                            Row(children: [
                              Expanded(child: _semMini(1)),
                              const SizedBox(width: 8),
                              Expanded(child: _semMini(2)),
                            ]),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (widget.university) ...[
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: _labeledStepper(context.l10n.creditsCaps, _credits,
                              (d) => setState(
                                  () => _credits = (_credits + d).clamp(0, 60))),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _labeledStepper(context.l10n.weightCaps,
                              _weight,
                              (d) => setState(() =>
                                  _weight = (_weight + d * 5).clamp(5, 100)),
                              suffix: '%'),
                        ),
                      ],
                    ),
                  ] else ...[
                    const SizedBox(height: 10),
                    Text(context.l10n.averageInfo,
                        style: TextStyle(fontSize: 11, color: Silk.onSurfaceVar)),
                  ],
                  const SizedBox(height: 14),
                  Divider(color: Silk.divider),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Flexible(
                        child: Text(context.l10n.gradeIfAny,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: Silk.onSurfaceVar)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: NeuInset(
                          radius: 12,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 2),
                          child: TextField(
                            controller: _gradeCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true),
                            decoration: InputDecoration(
                                border: InputBorder.none, hintText: context.l10n.gradeExample),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            NeuButton(
              filled: true,
              onTap: () {
                final name = _ctrl.text.trim();
                if (name.isEmpty) return;
                final dt = DateTime(_date.year, _date.month, _date.day,
                    _time.hour, _time.minute);
                final custom = _customCtrl.text.trim();
                Navigator.of(context).pop(Exam(
                  id: widget.existing?.id ??
                      DateTime.now().microsecondsSinceEpoch.toString(),
                  name: name,
                  dateTime: dt,
                  kind: _kind,
                  format: _format,
                  customLabel: custom.isEmpty ? null : custom,
                  notifyFrom: _notifyFrom,
                  hoursPerDay: _autoPlan ? _hoursPerDay : null,
                  studyStyle: widget.initialStyle,
                  result: widget.existing?.result ?? ExamResult.pending,
                  colorValue: _color,
                  year: _year,
                  semester: _semester,
                  credits: _credits,
                  grade: double.tryParse(
                      _gradeCtrl.text.trim().replaceAll(',', '.')),
                  subject: widget.existing?.subject ?? '',
                  weightPercent: _weight,
                  planNote: _autoPlan && _planNoteCtrl.text.trim().isNotEmpty
                      ? _planNoteCtrl.text.trim()
                      : null,
                ));
              },
              child: Text(editing ? context.l10n.saveChanges : context.l10n.saveExam,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
            ),
            if (editing && widget.onDelete != null) ...[
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                  widget.onDelete!();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  alignment: Alignment.center,
                  child: Text(context.l10n.deleteExamButton,
                      style: TextStyle(
                          color: Color(0xFFE5484D),
                          fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _lbl(String t) => Text(t,
      style: TextStyle(
          fontSize: 11,
          letterSpacing: 1,
          fontWeight: FontWeight.w800,
          color: Silk.onSurfaceVar));

  Widget _semMini(int s) {
    final sel = _semester == s;
    return GestureDetector(
      onTap: () => setState(() => _semester = s),
      child: Container(
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: sel ? Silk.primary : Silk.bg,
          borderRadius: BorderRadius.circular(10),
          boxShadow: sel ? null : Silk.raisedSoft(),
        ),
        child: Text('$s',
            style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 14,
                color: sel ? Colors.white : Silk.onSurfaceVar)),
      ),
    );
  }

  /// Stepper cu eticheta deasupra, pe toata latimea disponibila.
  Widget _labeledStepper(String label, int value, ValueChanged<int> onDelta,
      {String suffix = ''}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _lbl(label),
        const SizedBox(height: 8),
        Row(
          children: [
            NeuButton(
              padding: const EdgeInsets.all(9),
              radius: 10,
              onTap: () => onDelta(-1),
              child: Icon(Icons.remove, color: Silk.primary, size: 16),
            ),
            Expanded(
              child: Text('$value$suffix',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w800)),
            ),
            NeuButton(
              padding: const EdgeInsets.all(9),
              radius: 10,
              onTap: () => onDelta(1),
              child: Icon(Icons.add, color: Silk.primary, size: 16),
            ),
          ],
        ),
      ],
    );
  }

  Widget _pill(String label, bool selected, VoidCallback onTap) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? Silk.primary : Silk.bg,
            borderRadius: BorderRadius.circular(12),
            boxShadow: selected ? null : Silk.raisedSoft(),
          ),
          child: Text(label,
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: selected ? Colors.white : Silk.onSurfaceVar)),
        ),
      );

  Widget _field(String label, String value) => Neu(
        small: true,
        radius: 14,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style:
                    TextStyle(fontSize: 11, color: Silk.onSurfaceVar)),
            const SizedBox(height: 2),
            Text(value,
                style: TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
      );
}


