import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/profile_form_provider.dart';
import '../../../../config/routes/route_names.dart';
import '../../../../config/theme/app_dimensions.dart';
import '../../../../core/extensions/context_ext.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../widgets/creator_profile_form_body.dart';

/// Ecran #15 — Création du profil business créateur.
/// Formulaire scrollable avec logo, champs requis, grille de secteurs,
/// et champs optionnels (adresse + lien visio). CTA collé en bas.
class CreatorProfileScreen extends ConsumerStatefulWidget {
  const CreatorProfileScreen({super.key});

  @override
  ConsumerState<CreatorProfileScreen> createState() => _CreatorProfileScreenState();
}

class _CreatorProfileScreenState extends ConsumerState<CreatorProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _visioCtrl = TextEditingController();
  int _descCount = 0;

  @override
  void initState() {
    super.initState();
    _descCtrl.addListener(() {
      setState(() => _descCount = _descCtrl.text.length);
    });
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _addressCtrl.dispose();
    _visioCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    final formState = ref.read(profileFormProvider);

    // Validation du secteur
    if (formState.selectedSector == null) {
      context.showBmSnackBar(l10n.fieldRequired, variant: BmSnackBarVariant.error);
      return;
    }

    // Validation de l'adresse ou du lien visio (CA6)
    final address = _addressCtrl.text.trim();
    final visio = _visioCtrl.text.trim();
    if (address.isEmpty && visio.isEmpty) {
      context.showBmSnackBar(l10n.addressOrVisioRequired, variant: BmSnackBarVariant.error);
      return;
    }

    if (!(_formKey.currentState?.validate() ?? false)) return;

    final success = await ref.read(profileFormProvider.notifier).submit(
          businessName: _nameCtrl.text.trim(),
          businessDescription: _descCtrl.text.trim(),
          physicalAddress: address.isEmpty ? null : address,
          defaultVisioLink: visio.isEmpty ? null : visio,
        );

    if (!mounted) return;
    if (success) {
      context.go(RouteNames.creatorHome);
    } else {
      context.showBmSnackBar(l10n.error, variant: BmSnackBarVariant.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSubmitting = ref.watch(profileFormProvider).isSubmitting;
    final l10n = context.l10n;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.screenPadding,
                ),
                child: CreatorProfileFormBody(
                  nameController: _nameCtrl,
                  descController: _descCtrl,
                  addressController: _addressCtrl,
                  visioController: _visioCtrl,
                  descCount: _descCount,
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BmStickyCta(
                child: BmPrimaryButton(
                  label: l10n.createMyProfile,
                  isLoading: isSubmitting,
                  onPressed: isSubmitting ? null : _submit,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
