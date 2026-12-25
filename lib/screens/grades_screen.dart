import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/l10n.dart';
import '../logic/grades_service.dart';
import '../models/exam.dart';
import '../models/subject_grade.dart';
import '../state/tracker_provider.dart';
import '../theme/silk.dart';

class GradesView extends ConsumerStatefulWidget {
  const GradesView({super.key});
  @override
  ConsumerState<GradesView> createState() => _GradesViewState();
}

class _GradesViewState extends ConsumerState<GradesView> {
  (int, int)? _period; // null = toate

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(trackerControllerProvider);
    final all = state.grades;
    final ctrl = ref.read(trackerControllerProvider.notifier);
    final _uni = state.settings.universityGrades;
    final periods = GradesService.periods(all);

    final filtered = _period == null
        ? all
        : all
            .where((g) => g.year == _period!.$1 && g.semester == _period!.$2)
            .toList();

    final arithmetic = GradesService.arithmetic(filtered);
    final weighted = GradesService.creditWeighted(filtered);
    final credits = GradesService.totalCredits(filtered);

    return ListView(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(context.l10n.gradesTitle,
                style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Silk.onSurface)),
            GestureDetector(
              onTap: () => _openSheet(ctrl),
              child: Row(children: [
                Icon(Icons.add_circle, color: Silk.primary, size: 22),
                SizedBox(width: 4),
                Text(context.l10n.manualGrade,
                    style: TextStyle(
                        color: Silk.primary, fontWeight: FontWeight.w700)),
              ]),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(context.l10n.gradesMode(
                _uni ? context.l10n.university : context.l10n.highSchool),
            style: TextStyle(fontSize: 12, color: Silk.onSurfaceVar)),
        const SizedBox(height: 4),
        Text(
            context.l10n.gradesLegend,
            style: TextStyle(fontSize: 11, color: Silk.onSurfaceVar)),
        const SizedBox(height: 16),

        // selector an/semestru
        if (periods.isNotEmpty) ...[
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _periodPill(context.l10n.all, _period == null,
                    () => setState(() => _period = null)),
                ...periods.map((p) => _periodPill(
                    context.l10n.yearSemester(p.$1, p.$2),
                    _period == p,
                    () => setState(() => _period = p))),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],

        // card medie
        Neu(
          child: _uni
              ? _MediaBox(
                  label: context.l10n.weightedAverage,
                  value: weighted,
                  color: Silk.violet)
              : _MediaBox(
                  label: context.l10n.overallAverage,
                  value: arithmetic,
                  color: Silk.primary),
        ),
        if (_uni && credits > 0) ...[
          const SizedBox(height: 8),
          Center(
            child: Text(context.l10n.creditCount(credits),
                style:
                    TextStyle(fontSize: 12, color: Silk.onSurfaceVar)),
          ),
        ],
        const SizedBox(height: 20),

        if (filtered.isEmpty)
          Neu(
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(context.l10n.addFirstGrade,
                    style: TextStyle(color: Silk.onSurfaceVar)),
              ),
            ),
          )
        else
          ...filtered.map((g) {
            final fromExam = g.id.startsWith('exam_');
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Dismissible(
                key: ValueKey('grade_${g.id}'),
                direction: fromExam
                    ? DismissDirection.none
                    : DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 24),
                  decoration: BoxDecoration(
                      color: const Color(0xFFE5484D),
                      borderRadius: BorderRadius.circular(20)),
                  child: Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (_) => ctrl.deleteGrade(g),
                child: Neu(
                  small: true,
                  onTap: () => fromExam
                      ? _editExamGrades(ctrl, g)
                      : _openSheet(ctrl, edit: g),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(children: [
                              Flexible(
                                child: Text(g.subject,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: Silk.onSurface)),
                              ),
                              if (fromExam) ...[
                                const SizedBox(width: 6),
                                Icon(Icons.link,
                                    size: 13, color: Silk.onSurfaceVar),
                              ],
                            ]),
                            Text(
                                fromExam
                                    ? context.l10n.fromPlan(_subtitle(g))
                                    : _subtitle(g),
                                style: TextStyle(
                                    fontSize: 12,
                                    color: Silk.onSurfaceVar)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        g.finalGrade == null
                            ? '—'
                            : g.finalGrade!.toStringAsFixed(2),
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Silk.primary),
                      ),
                      GestureDetector(
                        onTap: () => fromExam
                            ? _deleteExamGroup(ctrl, g)
                            : ctrl.deleteGrade(g),
                        behavior: HitTestBehavior.opaque,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Icon(Icons.delete_outline,
                              size: 20, color: Silk.onSurfaceVar),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
      ],
    );
  }

  String _subtitle(SubjectGrade g) {
    final parts = <String>[context.l10n.yearSemester(g.year, g.semester)];
    if (g.credits > 0) parts.add('${g.credits} cr');
    if (g.simpleGrades.isNotEmpty) {
      parts.add(g.simpleGrades.map((e) => e.toStringAsFixed(
          e == e.roundToDouble() ? 0 : 2)).join(', '));
    } else if (g.components.isNotEmpty) {
      parts.add(context.l10n.componentCount(g.components.length));
    }
    return parts.join(' · ');
  }

  Widget _periodPill(String label, bool selected, VoidCallback onTap) =>
      Padding(
        padding: const EdgeInsets.only(right: 8),
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? Silk.primary : Silk.bg,
              borderRadius: BorderRadius.circular(14),
              boxShadow: selected ? null : Silk.raisedSoft(),
            ),
            child: Text(label,
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: selected ? Colors.white : Silk.onSurfaceVar)),
          ),
        ),
      );

  /// Grupul de examene din spatele unei note derivate (acelasi calcul de
  /// cheie ca in TrackerController._rebuildExamGrades).
  List<Exam> _examsFor(SubjectGrade g) {
    final key = g.id.replaceFirst('exam_', '');
    final exams = ref.read(trackerControllerProvider).exams;
    return exams
        .where((e) =>
            (e.subject.trim().isNotEmpty ? e.subject.trim() : e.name)
                .toLowerCase() ==
            key)
        .toList();
  }

  /// Sterge toate examenele din spatele unei note grupate (cu confirmare,
  /// fiindca dispare si din Plan, nu doar din Note).
  Future<void> _deleteExamGroup(TrackerController ctrl, SubjectGrade g) async {
    final exams = _examsFor(g);
    if (exams.isEmpty) return;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Silk.bg,
        title: Text(context.l10n.deleteQuestion(g.subject)),
        content: Text(context.l10n.deleteExamGroup(exams.length)),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(context.l10n.cancel)),
          TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(context.l10n.delete,
                  style: TextStyle(color: const Color(0xFFE5484D)))),
        ],
      ),
    );
    if (confirm != true) return;
    for (final e in exams) {
      await ctrl.deleteExam(e);
    }
  }

  Future<void> _editExamGrades(TrackerController ctrl, SubjectGrade g) async {
    final exams = _examsFor(g);
    if (exams.isEmpty) return;
    await showModalBottomSheet(
      context: context,
      backgroundColor: Silk.bg,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (_) => _ExamGradesSheet(
          subject: g.subject,
          exams: exams,
          university:
              ref.read(trackerControllerProvider).settings.universityGrades),
    );
  }

  Future<void> _openSheet(TrackerController ctrl, {SubjectGrade? edit}) async {
    final g = await showModalBottomSheet<SubjectGrade>(
      context: context,
      backgroundColor: Silk.bg,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (_) => _GradeSheet(
          existing: edit,
          university:
              ref.read(trackerControllerProvider).settings.universityGrades),
    );
    if (g == null) return;

    // la adaugare (nu editare), combina automat cu o nota manuala existenta
    // la aceeasi materie + an + semestru, in loc sa creeze un card nou.
    if (edit == null) {
      final all = ref.read(trackerControllerProvider).grades;
      final match = all.where((x) =>
          !x.id.startsWith('exam_') &&
          x.subject.trim().toLowerCase() == g.subject.trim().toLowerCase() &&
          x.year == g.year &&
          x.semester == g.semester);
      if (match.isNotEmpty) {
        final existing = match.first;
        final merged = existing.copyWith(
          credits: g.credits > 0 ? g.credits : existing.credits,
          components: [...existing.components, ...g.components],
          simpleGrades: [...existing.simpleGrades, ...g.simpleGrades],
          directGrade: g.components.isEmpty && g.simpleGrades.isEmpty
              ? g.directGrade
              : existing.directGrade,
        );
        await ctrl.saveGrade(merged);
        return;
      }
    }
    await ctrl.saveGrade(g);
  }
}

class _MediaBox extends StatelessWidget {
  final String label;
  final double? value;
  final Color color;
  const _MediaBox(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value == null ? '—' : value!.toStringAsFixed(2),
            style: TextStyle(
                fontSize: 36, fontWeight: FontWeight.w800, color: color)),
        const SizedBox(height: 2),
        Text(label,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Silk.onSurfaceVar)),
      ],
    );
  }
}

// ------------------ sheet adaugare/editare nota ------------------

class _GradeSheet extends StatefulWidget {
  final SubjectGrade? existing;
  final bool university;
  const _GradeSheet({this.existing, required this.university});
  @override
  State<_GradeSheet> createState() => _GradeSheetState();
}

class _GradeSheetState extends State<_GradeSheet> {
  final _scrollCtrl = ScrollController();
  final _subjectFocus = FocusNode();
  bool _subjectError = false;
  late final _subject =
      TextEditingController(text: widget.existing?.subject ?? '');
  late final _directCtrl = TextEditingController(
      text: widget.existing?.directGrade?.toString() ?? '');
  late int _year = widget.existing?.year ?? 1;
  late int _semester = widget.existing?.semester ?? 1;
  late int _credits = widget.existing?.credits ?? 0;
  // la Facultate, incepe direct cu categorie+procent+nota (nu ascuns dupa switch)
  late bool _useComponents = widget.existing == null
      ? widget.university
      : widget.existing!.components.isNotEmpty;

  // liceu: mai multe note simple
  late List<TextEditingController> _simple = (widget.existing?.simpleGrades ??
          const <double>[])
      .map((g) => TextEditingController(
          text: g.toStringAsFixed(g == g.roundToDouble() ? 0 : 2)))
      .toList();

  late List<_CompDraft> _comps = widget.existing?.components
          .map((c) => _CompDraft(c.name, c.grade.toString(), c.percent))
          .toList() ??
      [_CompDraft('Scris', '', 60), _CompDraft('Test', '', 40)];

  @override
  void initState() {
    super.initState();
    if (!widget.university && _simple.isEmpty) {
      _simple = [TextEditingController()];
    }
  }

  @override
  void dispose() {
    _scrollCtrl.dispose();
    _subjectFocus.dispose();
    _subject.dispose();
    _directCtrl.dispose();
    for (final c in _simple) {
      c.dispose();
    }
    for (final c in _comps) {
      c.dispose();
    }
    super.dispose();
  }

  double? _parse(String s) => double.tryParse(s.trim().replaceAll(',', '.'));

  void _submit() {
    final subject = _subject.text.trim();
    if (subject.isEmpty) {
      setState(() => _subjectError = true);
      _scrollCtrl.animateTo(0,
          duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      _subjectFocus.requestFocus();
      return;
    }

    if (!widget.university) {
      // liceu: note simple -> medie aritmetica
      final grades =
          _simple.map((c) => _parse(c.text)).whereType<double>().toList();
      Navigator.of(context).pop(SubjectGrade(
        id: widget.existing?.id ??
            DateTime.now().microsecondsSinceEpoch.toString(),
        subject: subject,
        year: _year,
        semester: _semester,
        simpleGrades: grades,
      ));
      return;
    }

    // facultate
    List<GradeComponent> comps = [];
    double? direct;
    if (_useComponents) {
      for (final c in _comps) {
        final g = _parse(c.gradeCtrl.text);
        if (g != null) {
          comps.add(GradeComponent(
              name: c.nameCtrl.text.trim().isEmpty
                  ? context.l10n.component
                  : c.nameCtrl.text.trim(),
              grade: g,
              percent: c.percent));
        }
      }
    } else {
      direct = _parse(_directCtrl.text);
    }
    Navigator.of(context).pop(SubjectGrade(
      id: widget.existing?.id ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      subject: subject,
      year: _year,
      semester: _semester,
      credits: _credits,
      directGrade: _useComponents ? null : direct,
      components: _useComponents ? comps : const [],
    ));
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.existing != null;
    return Padding(
      padding: EdgeInsets.fromLTRB(
          24, 24, 24, MediaQuery.of(context).viewInsets.bottom + 28),
      child: SingleChildScrollView(
        controller: _scrollCtrl,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SheetHeader(editing ? context.l10n.editGrade : context.l10n.addGradeTitle),
            const SizedBox(height: 20),
            _lbl(context.l10n.subjectCaps),
            const SizedBox(height: 8),
            NeuInset(
              radius: 16,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: TextField(
                controller: _subject,
                focusNode: _subjectFocus,
                onChanged: (_) {
                  if (_subjectError) setState(() => _subjectError = false);
                },
                decoration: InputDecoration(
                    border: InputBorder.none, hintText: context.l10n.gradeSubjectHint),
              ),
            ),
            if (_subjectError)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(context.l10n.subjectRequired,
                    style: TextStyle(
                        fontSize: 11, color: const Color(0xFFE5484D))),
              ),
            const SizedBox(height: 16),
            // an + semestru
            Row(
              children: [
                Expanded(
                    child: _stepper(context.l10n.year, _year,
                        (d) => setState(() => _year = (_year + d).clamp(1, 6)))),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _lbl(context.l10n.semesterCaps),
                      const SizedBox(height: 6),
                      Row(children: [
                        Expanded(child: _semPill(1)),
                        const SizedBox(width: 8),
                        Expanded(child: _semPill(2)),
                      ]),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            if (!widget.university)
              _liceuGrades()
            else
              _facultateGrades(),

            const SizedBox(height: 22),
            NeuButton(
              filled: true,
              onTap: _submit,
              child: Text(editing ? context.l10n.save : context.l10n.addGradeButton,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  // --- liceu: lista de note simple ---
  Widget _liceuGrades() {
    return Neu(
      small: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.subjectGrades,
              style: TextStyle(
                  fontWeight: FontWeight.w700, color: Silk.onSurface)),
          const SizedBox(height: 4),
          Text(context.l10n.subjectAverageInfo,
              style: TextStyle(fontSize: 11, color: Silk.onSurfaceVar)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ..._simple.asMap().entries.map((e) => SizedBox(
                    width: 72,
                    child: Row(
                      children: [
                        Expanded(
                          child: NeuInset(
                            radius: 12,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            child: TextField(
                              controller: e.value,
                              textAlign: TextAlign.center,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                      decimal: true),
                              decoration: const InputDecoration(
                                  border: InputBorder.none, hintText: '—'),
                            ),
                          ),
                        ),
                        if (_simple.length > 1)
                          GestureDetector(
                            onTap: () => setState(
                                () => _simple.removeAt(e.key).dispose()),
                            child: Icon(Icons.close,
                                size: 14, color: Color(0xFFE5748A)),
                          ),
                      ],
                    ),
                  )),
              GestureDetector(
                onTap: () =>
                    setState(() => _simple.add(TextEditingController())),
                child: Container(
                  width: 44,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Silk.bg,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: Silk.raisedSoft(),
                  ),
                  child: Icon(Icons.add, color: Silk.primary, size: 20),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- facultate: credite + nota directa / componente ---
  Widget _facultateGrades() {
    final pctSum = _comps.fold(0, (s, c) => s + c.percent);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _stepper(context.l10n.credits, _credits,
            (d) => setState(() => _credits = (_credits + d).clamp(0, 60))),
        const SizedBox(height: 16),
        Neu(
          small: true,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(context.l10n.gradeFromComponents,
                        style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: Silk.onSurface)),
                  ),
                  Switch(
                    value: _useComponents,
                    activeThumbColor: Colors.white,
                    activeTrackColor: Silk.primary,
                    onChanged: (v) => setState(() => _useComponents = v),
                  ),
                ],
              ),
              if (!_useComponents) ...[
                Divider(color: Silk.divider),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(context.l10n.gradeColon,
                        style: TextStyle(color: Silk.onSurfaceVar)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: NeuInset(
                        radius: 12,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 2),
                        child: TextField(
                          controller: _directCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          decoration: InputDecoration(
                              border: InputBorder.none, hintText: context.l10n.gradeExample),
                        ),
                      ),
                    ),
                  ],
                ),
              ] else ...[
                Divider(color: Silk.divider),
                const SizedBox(height: 6),
                ..._comps.asMap().entries.map((e) => _compRow(e.key)),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: () =>
                          setState(() => _comps.add(_CompDraft('', '', 0))),
                      icon: Icon(Icons.add, size: 18),
                      label: Text(context.l10n.component),
                    ),
                    Text(context.l10n.totalPct(pctSum),
                        style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: pctSum == 100
                                ? Silk.success
                                : const Color(0xFFE5748A))),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _lbl(String t) => Text(t,
      style: TextStyle(
          fontSize: 11,
          letterSpacing: 1,
          fontWeight: FontWeight.w800,
          color: Silk.onSurfaceVar));

  Widget _semPill(int s) {
    final sel = _semester == s;
    return GestureDetector(
      onTap: () => setState(() => _semester = s),
      child: Container(
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: sel ? Silk.primary : Silk.bg,
          borderRadius: BorderRadius.circular(12),
          boxShadow: sel ? null : Silk.raisedSoft(),
        ),
        child: Text('$s',
            style: TextStyle(
                fontWeight: FontWeight.w800,
                color: sel ? Colors.white : Silk.onSurfaceVar)),
      ),
    );
  }

  Widget _stepper(String label, int value, ValueChanged<int> onDelta) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _lbl(label.toUpperCase()),
        const SizedBox(height: 6),
        Row(
          children: [
            NeuButton(
              padding: const EdgeInsets.all(10),
              radius: 12,
              onTap: () => onDelta(-1),
              child: Icon(Icons.remove, color: Silk.primary, size: 18),
            ),
            Expanded(
              child: Text('$value',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w800)),
            ),
            NeuButton(
              padding: const EdgeInsets.all(10),
              radius: 12,
              onTap: () => onDelta(1),
              child: Icon(Icons.add, color: Silk.primary, size: 18),
            ),
          ],
        ),
      ],
    );
  }

  Widget _compRow(int i) {
    final c = _comps[i];
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: kCompKinds
                .map((k) => GestureDetector(
                      onTap: () => setState(() {
                        c.kind = k;
                        if (k != 'Altele') {
                          c.nameCtrl.text = k;
                        } else if (kCompKinds.contains(c.nameCtrl.text)) {
                          c.nameCtrl.clear();
                        }
                      }),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: c.kind == k ? Silk.primary : Silk.bg,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: c.kind == k ? null : Silk.raisedSoft(),
                        ),
                        child: Text(compKindLabel(context.l10n, k),
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: c.kind == k
                                    ? Colors.white
                                    : Silk.onSurfaceVar)),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: NeuInset(
                  radius: 12,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                  // tipurile standard se salveaza cu cheia lor si se afiseaza
                  // in limba curenta; doar "Altele" are nume scris de user
                  child: c.kind == 'Altele'
                      ? TextField(
                          controller: c.nameCtrl,
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: context.l10n.name),
                        )
                      : TextField(
                          key: ValueKey(c.kind),
                          enabled: false,
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: compKindLabel(context.l10n, c.kind)),
                        ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                flex: 2,
                child: NeuInset(
                  radius: 12,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  child: TextField(
                    controller: c.gradeCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                        border: InputBorder.none, hintText: context.l10n.grade),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Row(
                children: [
                  GestureDetector(
                    onTap: () => setState(
                        () => c.percent = (c.percent - 5).clamp(0, 100)),
                    child: Icon(Icons.remove, size: 16, color: Silk.primary),
                  ),
                  SizedBox(
                      width: 34,
                      child: Text('${c.percent}%',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w700))),
                  GestureDetector(
                    onTap: () => setState(
                        () => c.percent = (c.percent + 5).clamp(0, 100)),
                    child: Icon(Icons.add, size: 16, color: Silk.primary),
                  ),
                ],
              ),
              if (_comps.length > 1)
                GestureDetector(
                  onTap: () => setState(() {
                    _comps.removeAt(i).dispose();
                  }),
                  child: Padding(
                    padding: EdgeInsets.only(left: 4),
                    child:
                        Icon(Icons.close, size: 16, color: Color(0xFFE5748A)),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Sheet de editare directa a notelor examenelor care compun o materie.
/// Procentul (greutatea) ramane editabil doar din Plan; aici doar nota.
class _ExamGradesSheet extends ConsumerStatefulWidget {
  final String subject;
  final List<Exam> exams;
  final bool university;
  const _ExamGradesSheet(
      {required this.subject, required this.exams, required this.university});
  @override
  ConsumerState<_ExamGradesSheet> createState() => _ExamGradesSheetState();
}

class _ExamGradesSheetState extends ConsumerState<_ExamGradesSheet> {
  late List<Exam> _exams = [...widget.exams];
  late List<bool> _isNew = List.generate(widget.exams.length, (_) => false);
  late List<TextEditingController> _nameCtrls =
      widget.exams.map((e) => TextEditingController(text: e.name)).toList();
  late List<TextEditingController> _gradeCtrls = widget.exams
      .map((e) => TextEditingController(
          text: e.grade == null
              ? ''
              : e.grade!.toStringAsFixed(e.grade! == e.grade!.roundToDouble() ? 0 : 2)))
      .toList();
  late List<int> _percents = widget.exams.map((e) => e.weightPercent).toList();
  late List<String> _kinds = widget.exams.map((e) {
    if (e.kind == ExamKind.test ||
        (e.kind == ExamKind.altele && e.customLabel == 'Test')) {
      return 'Test';
    }
    if (e.format == ExamFormat.scris) return 'Scris';
    return 'Altele';
  }).toList();

  @override
  void dispose() {
    for (final c in _nameCtrls) {
      c.dispose();
    }
    for (final c in _gradeCtrls) {
      c.dispose();
    }
    super.dispose();
  }

  double? _parse(String s) => double.tryParse(s.trim().replaceAll(',', '.'));

  void _addDraft() {
    setState(() {
      _exams.add(Exam(
        id: 'draft_${DateTime.now().microsecondsSinceEpoch}',
        name: '',
        dateTime: DateTime.now(),
        subject: widget.subject,
        weightPercent: 20,
      ));
      _isNew.add(true);
      _nameCtrls.add(
          TextEditingController(text: compKindLabel(context.l10n, 'Scris')));
      _gradeCtrls.add(TextEditingController());
      _percents.add(20);
      _kinds.add('Scris');
    });
  }

  Future<void> _deleteExam(int i) async {
    if (_isNew[i]) {
      // draft nesalvat inca - se sterge direct, fara confirmare
      setState(() {
        _nameCtrls[i].dispose();
        _gradeCtrls[i].dispose();
        _nameCtrls.removeAt(i);
        _gradeCtrls.removeAt(i);
        _exams.removeAt(i);
        _isNew.removeAt(i);
        _percents.removeAt(i);
        _kinds.removeAt(i);
      });
      return;
    }
    final exam = _exams[i];
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Silk.bg,
        title: Text(context.l10n.deleteQuestion(exam.name)),
        content: Text(context.l10n.deleteExamGroup(1)),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(context.l10n.cancel)),
          TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(context.l10n.delete,
                  style: TextStyle(color: const Color(0xFFE5484D)))),
        ],
      ),
    );
    if (confirm != true) return;
    ref.read(trackerControllerProvider.notifier).deleteExam(exam);
    setState(() {
      _nameCtrls[i].dispose();
      _gradeCtrls[i].dispose();
      _nameCtrls.removeAt(i);
      _gradeCtrls.removeAt(i);
      _exams.removeAt(i);
      _isNew.removeAt(i);
      _percents.removeAt(i);
      _kinds.removeAt(i);
    });
    if (_exams.isEmpty && mounted) Navigator.of(context).pop();
  }

  (ExamKind, ExamFormat) _examFor(String kind) => switch (kind) {
        'Test' => (ExamKind.test, ExamFormat.scris),
        'Scris' => (ExamKind.examen, ExamFormat.scris),
        _ => (ExamKind.altele, ExamFormat.none),
      };

  void _save() {
    final ctrl = ref.read(trackerControllerProvider.notifier);
    for (var i = 0; i < _exams.length; i++) {
      final name = _nameCtrls[i].text.trim();
      final (kind, format) = _examFor(_kinds[i]);
      if (_isNew[i]) {
        if (name.isEmpty) continue; // draft neinceput, ignora
        final grade = _parse(_gradeCtrls[i].text);
        ctrl.addExam(_exams[i].copyWith(
          name: name,
          weightPercent: _percents[i],
          grade: grade,
          kind: kind,
          format: format,
          customLabel: _kinds[i] == 'Altele' ? name : null,
        ));
        continue;
      }
      final exam = _exams[i];
      final grade = _parse(_gradeCtrls[i].text);
      if (grade != exam.grade ||
          name != exam.name ||
          _percents[i] != exam.weightPercent ||
          kind != exam.kind ||
          format != exam.format) {
        ctrl.updateExam(exam.copyWith(
          name: name.isEmpty ? exam.name : name,
          weightPercent: _percents[i],
          grade: grade,
          clearGrade: grade == null,
          kind: kind,
          format: format,
        ));
      }
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
          24, 24, 24, MediaQuery.of(context).viewInsets.bottom + 28),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SheetHeader(context.l10n.gradesFor(widget.subject)),
            const SizedBox(height: 4),
            Text(
                widget.university
                    ? context.l10n.examGradesInfo
                    : context.l10n.averageInfo,
                style: TextStyle(fontSize: 12, color: Silk.onSurfaceVar)),
            const SizedBox(height: 18),
            ..._exams.asMap().entries.map((entry) => _examRow(entry.key)),
            GestureDetector(
              onTap: _addDraft,
              child: Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: Row(children: [
                  Icon(Icons.add_circle, color: Silk.primary, size: 20),
                  SizedBox(width: 4),
                  Text(context.l10n.add,
                      style: TextStyle(
                          color: Silk.primary, fontWeight: FontWeight.w700)),
                ]),
              ),
            ),
            NeuButton(
              filled: true,
              onTap: _save,
              child: Text(context.l10n.save,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  /// Rand identic ca structura cu _compRow din nota manuala: pill
  /// Scris/Test/Altele, apoi nume (doar la Altele) + notă + procent + delete.
  Widget _examRow(int i) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: kCompKinds
                .map((k) => GestureDetector(
                      onTap: () => setState(() {
                        _kinds[i] = k;
                        if (k != 'Altele') {
                          _nameCtrls[i].text = compKindLabel(context.l10n, k);
                        }
                      }),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: _kinds[i] == k ? Silk.primary : Silk.bg,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow:
                              _kinds[i] == k ? null : Silk.raisedSoft(),
                        ),
                        child: Text(compKindLabel(context.l10n, k),
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: _kinds[i] == k
                                    ? Colors.white
                                    : Silk.onSurfaceVar)),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: NeuInset(
                  radius: 12,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                  child: TextField(
                    controller: _nameCtrls[i],
                    enabled: _kinds[i] == 'Altele',
                    decoration: InputDecoration(
                        border: InputBorder.none, hintText: context.l10n.name),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                flex: 2,
                child: NeuInset(
                  radius: 12,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  child: TextField(
                    controller: _gradeCtrls[i],
                    textAlign: TextAlign.center,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                        border: InputBorder.none, hintText: context.l10n.grade),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              if (widget.university)
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => setState(() => _percents[i] =
                          (_percents[i] - 5).clamp(0, 100)),
                      child: Icon(Icons.remove, size: 16, color: Silk.primary),
                    ),
                    SizedBox(
                        width: 34,
                        child: Text('${_percents[i]}%',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w700))),
                    GestureDetector(
                      onTap: () => setState(() => _percents[i] =
                          (_percents[i] + 5).clamp(0, 100)),
                      child: Icon(Icons.add, size: 16, color: Silk.primary),
                    ),
                  ],
                ),
              GestureDetector(
                onTap: () => _deleteExam(i),
                child: Padding(
                  padding: EdgeInsets.only(left: 4),
                  child: Icon(Icons.close, size: 16, color: Color(0xFFE5748A)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Tipurile de componente. Sunt chei salvate in date, deci NU se traduc;
/// pentru afisare foloseste [compKindLabel].
const kCompKinds = ['Scris', 'Test', 'Altele'];

String compKindLabel(AppLocalizations l10n, String kind) => switch (kind) {
      'Scris' => l10n.formatWritten,
      'Test' => l10n.kindTest,
      _ => l10n.kindOther,
    };

/// Draft mutabil pentru o componenta in editor.

class _CompDraft {
  final TextEditingController nameCtrl;
  final TextEditingController gradeCtrl;
  int percent;
  late String kind;
  _CompDraft(String name, String grade, this.percent)
      : nameCtrl = TextEditingController(text: name),
        gradeCtrl = TextEditingController(text: grade) {
    kind = kCompKinds.contains(name) ? name : 'Altele';
  }
  void dispose() {
    nameCtrl.dispose();
    gradeCtrl.dispose();
  }
}
