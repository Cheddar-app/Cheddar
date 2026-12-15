import 'package:material_ui/material_ui.dart';

import '../../../utils/extensions/custom_extensions.dart';
import '../../../widgets/app_bottom_sheet.dart';
import '../../settings/widgets/settings_group_card/settings_group_card.dart';

class AppIconSettingsTile extends StatelessWidget {
  const AppIconSettingsTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      identifier: 'cheddar.app-icon.settings',
      child: SettingsGroupRow(
        icon: Icons.apps_rounded,
        title: context.l10n.appIconTitle,
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () => showAppBottomSheet<void>(
          context: context,
          constraints: const BoxConstraints(maxWidth: 520),
          builder: (_) => const _AppIconSheet(),
        ),
      ),
    );
  }
}

class _AppIconSheet extends StatelessWidget {
  const _AppIconSheet();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppSheetHeader(title: context.l10n.appIconTitle),
        const Padding(
          padding: EdgeInsets.fromLTRB(24, 32, 24, 40),
          child: Center(
            child: Text(
              'Coming Soon!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }
}
