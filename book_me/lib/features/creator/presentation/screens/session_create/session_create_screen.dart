import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ecran — Creation de session (Stepper parent)
/// Gere la navigation entre les 4 etapes :
/// - Etape 1 : Infos generales (StepInfoScreen)
/// - Etape 2 : Services (StepServicesScreen)
/// - Etape 3 : Creneaux & horaires (StepScheduleScreen)
/// - Etape 4 : Configuration avancee (StepConfigScreen)
/// Indicateur de progression 1/4, 2/4, etc.
class SessionCreateScreen extends ConsumerStatefulWidget {
  const SessionCreateScreen({super.key});

  @override
  ConsumerState<SessionCreateScreen> createState() => _SessionCreateScreenState();
}

class _SessionCreateScreenState extends ConsumerState<SessionCreateScreen> {
  int _currentStep = 0;

  @override
  Widget build(BuildContext context) {
    // TODO: Implementer avec Stepper ou PageView
    return const Scaffold(
      body: Center(child: Text('Creation de session')),
    );
  }
}
