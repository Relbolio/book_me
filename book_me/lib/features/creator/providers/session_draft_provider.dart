import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../data/Datamodel/enums/enums.dart';
import '../../../data/Datamodel/sector_config/sector_config.dart';
import '../../../data/Datamodel/sector_config/sector_config_registry.dart';
import '../../../features/creator/providers/creator_profile_provider.dart';

/// Donnees d'un service en brouillon (mutable)
class DraftService {
  String name;
  String description;
  Map<String, dynamic> sectorData;

  DraftService({
    this.name = '',
    this.description = '',
    Map<String, dynamic>? sectorData,
  }) : sectorData = sectorData ?? {};

  Map<String, dynamic> toJson() => {
    'name': name,
    'description': description,
    'sectorData': sectorData,
  };

  factory DraftService.fromJson(Map<String, dynamic> json) {
    return DraftService(
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      sectorData: (json['sectorData'] as Map<String, dynamic>?) ?? {},
    );
  }
}

/// Donnees d'un horaire hebdomadaire en brouillon
class DraftWeeklySchedule {
  DayOfWeek dayOfWeek;
  String startTime; // "HH:mm"
  String endTime; // "HH:mm"
  bool isOpen;

  DraftWeeklySchedule({
    required this.dayOfWeek,
    this.startTime = '09:00',
    this.endTime = '17:00',
    this.isOpen = true,
  });

  Map<String, dynamic> toJson() => {
    'dayOfWeek': dayOfWeek.value,
    'startTime': startTime,
    'endTime': endTime,
    'isOpen': isOpen,
  };

  factory DraftWeeklySchedule.fromJson(Map<String, dynamic> json) {
    return DraftWeeklySchedule(
      dayOfWeek: DayOfWeek.values.firstWhere(
        (d) => d.value == json['dayOfWeek'],
      ),
      startTime: json['startTime'] as String? ?? '09:00',
      endTime: json['endTime'] as String? ?? '17:00',
      isOpen: json['isOpen'] as bool? ?? true,
    );
  }
}

/// Etat complet du brouillon de session
class SessionDraftState {
  // Etape 1
  final String sessionName;
  final String sessionDescription;
  final String? coverImagePath;
  final Sector sector;

  // Etape 2
  final List<DraftService> services;

  // Etape 3
  final List<DraftWeeklySchedule> weeklySchedules;
  final DateTime? dateRangeStart;
  final DateTime? dateRangeEnd;
  final List<DateTime> specificDates;
  final String? largePlageType;
  final int? pauseBetweenMinutes;
  final bool isRecurrent;
  final int recurrenceWeeks;

  // Etape 4
  final int capacityPerSlot;
  final ReservationType reservationType;
  final String? visioLink;
  final int cancellationPolicyHours;
  final ConfirmationMode confirmationMode;
  final SessionVisibility visibility;

  // Navigation
  final int currentStep;

  const SessionDraftState({
    this.sessionName = '',
    this.sessionDescription = '',
    this.coverImagePath,
    required this.sector,
    this.services = const [],
    this.weeklySchedules = const [],
    this.dateRangeStart,
    this.dateRangeEnd,
    this.specificDates = const [],
    this.largePlageType,
    this.pauseBetweenMinutes,
    this.isRecurrent = false,
    this.recurrenceWeeks = 4,
    this.capacityPerSlot = 1,
    this.reservationType = ReservationType.presentiel,
    this.visioLink,
    this.cancellationPolicyHours = 24,
    this.confirmationMode = ConfirmationMode.instant,
    this.visibility = SessionVisibility.public_,
    this.currentStep = 0,
  });

  SessionDraftState copyWith({
    String? sessionName,
    String? sessionDescription,
    String? coverImagePath,
    Sector? sector,
    List<DraftService>? services,
    List<DraftWeeklySchedule>? weeklySchedules,
    DateTime? dateRangeStart,
    DateTime? dateRangeEnd,
    List<DateTime>? specificDates,
    String? largePlageType,
    int? pauseBetweenMinutes,
    bool? isRecurrent,
    int? recurrenceWeeks,
    int? capacityPerSlot,
    ReservationType? reservationType,
    String? visioLink,
    int? cancellationPolicyHours,
    ConfirmationMode? confirmationMode,
    SessionVisibility? visibility,
    int? currentStep,
  }) {
    return SessionDraftState(
      sessionName: sessionName ?? this.sessionName,
      sessionDescription: sessionDescription ?? this.sessionDescription,
      coverImagePath: coverImagePath ?? this.coverImagePath,
      sector: sector ?? this.sector,
      services: services ?? this.services,
      weeklySchedules: weeklySchedules ?? this.weeklySchedules,
      dateRangeStart: dateRangeStart ?? this.dateRangeStart,
      dateRangeEnd: dateRangeEnd ?? this.dateRangeEnd,
      specificDates: specificDates ?? this.specificDates,
      largePlageType: largePlageType ?? this.largePlageType,
      pauseBetweenMinutes: pauseBetweenMinutes ?? this.pauseBetweenMinutes,
      isRecurrent: isRecurrent ?? this.isRecurrent,
      recurrenceWeeks: recurrenceWeeks ?? this.recurrenceWeeks,
      capacityPerSlot: capacityPerSlot ?? this.capacityPerSlot,
      reservationType: reservationType ?? this.reservationType,
      visioLink: visioLink ?? this.visioLink,
      cancellationPolicyHours:
          cancellationPolicyHours ?? this.cancellationPolicyHours,
      confirmationMode: confirmationMode ?? this.confirmationMode,
      visibility: visibility ?? this.visibility,
      currentStep: currentStep ?? this.currentStep,
    );
  }

  Map<String, dynamic> toJson() => {
    'sessionName': sessionName,
    'sessionDescription': sessionDescription,
    'coverImagePath': coverImagePath,
    'sector': sector.value,
    'services': services.map((s) => s.toJson()).toList(),
    'weeklySchedules': weeklySchedules.map((w) => w.toJson()).toList(),
    'dateRangeStart': dateRangeStart?.toIso8601String(),
    'dateRangeEnd': dateRangeEnd?.toIso8601String(),
    'specificDates':
        specificDates.map((d) => d.toIso8601String()).toList(),
    'largePlageType': largePlageType,
    'pauseBetweenMinutes': pauseBetweenMinutes,
    'isRecurrent': isRecurrent,
    'recurrenceWeeks': recurrenceWeeks,
    'capacityPerSlot': capacityPerSlot,
    'reservationType': reservationType.value,
    'visioLink': visioLink,
    'cancellationPolicyHours': cancellationPolicyHours,
    'confirmationMode': confirmationMode.value,
    'visibility': visibility.value,
    'currentStep': currentStep,
  };

  factory SessionDraftState.fromJson(Map<String, dynamic> json) {
    return SessionDraftState(
      sessionName: json['sessionName'] as String? ?? '',
      sessionDescription: json['sessionDescription'] as String? ?? '',
      coverImagePath: json['coverImagePath'] as String?,
      sector: Sector.values.firstWhere(
        (s) => s.value == json['sector'],
        orElse: () => Sector.beaute,
      ),
      services: (json['services'] as List<dynamic>?)
              ?.map(
                (s) => DraftService.fromJson(s as Map<String, dynamic>),
              )
              .toList() ??
          [],
      weeklySchedules: (json['weeklySchedules'] as List<dynamic>?)
              ?.map(
                (w) =>
                    DraftWeeklySchedule.fromJson(w as Map<String, dynamic>),
              )
              .toList() ??
          [],
      dateRangeStart: json['dateRangeStart'] != null
          ? DateTime.parse(json['dateRangeStart'] as String)
          : null,
      dateRangeEnd: json['dateRangeEnd'] != null
          ? DateTime.parse(json['dateRangeEnd'] as String)
          : null,
      specificDates: (json['specificDates'] as List<dynamic>?)
              ?.map((d) => DateTime.parse(d as String))
              .toList() ??
          [],
      largePlageType: json['largePlageType'] as String?,
      pauseBetweenMinutes: json['pauseBetweenMinutes'] as int?,
      isRecurrent: json['isRecurrent'] as bool? ?? false,
      recurrenceWeeks: json['recurrenceWeeks'] as int? ?? 4,
      capacityPerSlot: json['capacityPerSlot'] as int? ?? 1,
      reservationType: ReservationType.values.firstWhere(
        (r) => r.value == json['reservationType'],
        orElse: () => ReservationType.presentiel,
      ),
      visioLink: json['visioLink'] as String?,
      cancellationPolicyHours:
          json['cancellationPolicyHours'] as int? ?? 24,
      confirmationMode: ConfirmationMode.values.firstWhere(
        (c) => c.value == json['confirmationMode'],
        orElse: () => ConfirmationMode.instant,
      ),
      visibility: SessionVisibility.values.firstWhere(
        (v) => v.value == json['visibility'],
        orElse: () => SessionVisibility.public_,
      ),
      currentStep: json['currentStep'] as int? ?? 0,
    );
  }
}

const _draftKey = 'session_draft';

/// Controller pour le brouillon de session (Notifier pattern — riverpod 3.x)
class SessionDraftController extends Notifier<SessionDraftState> {
  @override
  SessionDraftState build() {
    // Secteur par defaut = celui du profil createur, sinon beaute
    final profile = ref.read(creatorProfileProvider).value;
    final defaultSector = profile?.sector ?? Sector.beaute;
    return SessionDraftState(sector: defaultSector);
  }

  // -- Etape 1 --
  void updateSessionName(String name) {
    state = state.copyWith(sessionName: name);
  }

  void updateSessionDescription(String description) {
    state = state.copyWith(sessionDescription: description);
  }

  void updateCoverImagePath(String? path) {
    // copyWith ne peut pas mettre null via ??, on reconstruit directement
    state = SessionDraftState(
      sessionName: state.sessionName,
      sessionDescription: state.sessionDescription,
      coverImagePath: path,
      sector: state.sector,
      services: state.services,
      weeklySchedules: state.weeklySchedules,
      dateRangeStart: state.dateRangeStart,
      dateRangeEnd: state.dateRangeEnd,
      specificDates: state.specificDates,
      largePlageType: state.largePlageType,
      pauseBetweenMinutes: state.pauseBetweenMinutes,
      isRecurrent: state.isRecurrent,
      recurrenceWeeks: state.recurrenceWeeks,
      capacityPerSlot: state.capacityPerSlot,
      reservationType: state.reservationType,
      visioLink: state.visioLink,
      cancellationPolicyHours: state.cancellationPolicyHours,
      confirmationMode: state.confirmationMode,
      visibility: state.visibility,
      currentStep: state.currentStep,
    );
  }

  void updateSector(Sector sector, {bool resetServicesAndSchedule = false}) {
    if (resetServicesAndSchedule) {
      state = state.copyWith(
        sector: sector,
        services: [],
        weeklySchedules: [],
        dateRangeStart: null,
        dateRangeEnd: null,
        specificDates: [],
        largePlageType: null,
      );
    } else {
      state = state.copyWith(sector: sector);
    }
  }

  // -- Etape 2 --
  void addService(DraftService service) {
    state = state.copyWith(services: [...state.services, service]);
  }

  void updateService(int index, DraftService service) {
    final list = [...state.services];
    if (index >= 0 && index < list.length) {
      list[index] = service;
      state = state.copyWith(services: list);
    }
  }

  void removeService(int index) {
    final list = [...state.services];
    if (index >= 0 && index < list.length) {
      list.removeAt(index);
      state = state.copyWith(services: list);
    }
  }

  void reorderServices(int oldIndex, int newIndex) {
    final list = [...state.services];
    var idx = newIndex;
    if (idx > oldIndex) idx -= 1;
    final item = list.removeAt(oldIndex);
    list.insert(idx, item);
    state = state.copyWith(services: list);
  }

  // -- Etape 3 --
  void updateWeeklySchedules(List<DraftWeeklySchedule> schedules) {
    state = state.copyWith(weeklySchedules: schedules);
  }

  void updateDateRange(DateTime? start, DateTime? end) {
    state = state.copyWith(dateRangeStart: start, dateRangeEnd: end);
  }

  void updateSpecificDates(List<DateTime> dates) {
    state = state.copyWith(specificDates: dates);
  }

  void updateLargePlageType(String? type) {
    state = state.copyWith(largePlageType: type);
  }

  void updatePauseBetween(int? minutes) {
    state = state.copyWith(pauseBetweenMinutes: minutes);
  }

  void updateRecurrence(bool isRecurrent, {int? weeks}) {
    state = state.copyWith(
      isRecurrent: isRecurrent,
      recurrenceWeeks: weeks ?? state.recurrenceWeeks,
    );
  }

  // -- Etape 4 --
  void updateCapacity(int capacity) {
    state = state.copyWith(capacityPerSlot: capacity);
  }

  void updateReservationType(ReservationType type) {
    state = state.copyWith(reservationType: type);
  }

  void updateVisioLink(String? link) {
    state = state.copyWith(visioLink: link);
  }

  void updateCancellationPolicy(int hours) {
    state = state.copyWith(cancellationPolicyHours: hours);
  }

  void updateConfirmationMode(ConfirmationMode mode) {
    state = state.copyWith(confirmationMode: mode);
  }

  void updateVisibility(SessionVisibility visibility) {
    state = state.copyWith(visibility: visibility);
  }

  // -- Navigation --
  void goToStep(int step) {
    state = state.copyWith(currentStep: step);
  }

  // -- Persistence locale --
  Future<void> saveDraft() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_draftKey, jsonEncode(state.toJson()));
  }

  /// Charge le brouillon depuis SharedPreferences. Retourne true si un draft existait.
  Future<bool> loadDraft() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_draftKey);
    if (json != null) {
      state = SessionDraftState.fromJson(
        jsonDecode(json) as Map<String, dynamic>,
      );
      return true;
    }
    return false;
  }

  Future<void> clearDraft() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_draftKey);
  }

  /// Verifie si un brouillon existe en local (sans le charger)
  static Future<bool> hasSavedDraft() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_draftKey);
  }

  // -- Reset --
  void reset() {
    final profile = ref.read(creatorProfileProvider).value;
    final defaultSector = profile?.sector ?? Sector.beaute;
    state = SessionDraftState(sector: defaultSector);
  }
}

/// Provider du draft controller
final sessionDraftProvider =
    NotifierProvider<SessionDraftController, SessionDraftState>(
  SessionDraftController.new,
);

/// Provider de la config sectorielle derivee du draft
final sectorConfigProvider = Provider<SectorConfig>((ref) {
  final draft = ref.watch(sessionDraftProvider);
  return SectorConfigRegistry.getConfig(draft.sector);
});
