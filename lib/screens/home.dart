/* wyrd_web
 * Copyright (c) 2026 YWT (Empathetech LLC). All rights reserved.
 * See LICENSE for distribution and usage details.
 */

import '../screens/export.dart';
import '../utils/export.dart';
import '../widgets/export.dart';

import 'package:open_ui/open_ui.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Define the build data //

  ValueNotifier<String> readout = ValueNotifier<String>('');
  bool showReadout = true;

  // Set the page title //

  @override
  void initState() {
    super.initState();
    ezWindowNamer(appName);
  }

  // Return the build //

  @override
  Widget build(BuildContext context) {
    return Consumer<EzProvider>(
      builder: (_, EzProvider config, __) => WyrdWebScaffold(
        config,
        body: EzScreen(
          config,
          alignment: Alignment.center,
          child: EzScrollView(
            config,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Options
              EzWrap(
                children: Services.values
                    .map((Services service) => EzElevatedIconButton(
                          config,
                          label: service.name,
                          icon: service.icon(config),
                          onPressed: () => context.goNamed(launchScreenName, extra: service),
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
        isHome: true,
        actions: <EzHybridAction>[
          EzHybridAction(
            label: config.ezL10n.gSettings,
            icon: EzIcon(config, Icons.settings),
            onPressed: () => context.goNamed(settingsScreenName),
          ),
        ],
      ),
    );
  }
}
