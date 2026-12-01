/* wyrd_web
 * Copyright (c) 2026 YWT (Empathetech LLC). All rights reserved.
 * See LICENSE for distribution and usage details.
 */

import 'dart:math';
import './export.dart';
import 'package:ywt_private/ywt_private.dart' as ywt;

import 'package:open_ui/open_ui.dart';
import 'package:material_ui/material_ui.dart';

class WyrdWebScaffold extends StatelessWidget {
  final EzProvider config;
  final Widget body;
  final List<EzHybridAction> actions;
  final List<Widget>? settingsFABs;
  final bool isHome;
  final bool settingsA11;

  const WyrdWebScaffold(
    this.config, {
    super.key,
    required this.body,
    required this.actions,
    this.settingsFABs,
    this.isHome = false,
    this.settingsA11 = false,
  });

  @override
  Widget build(BuildContext context) {
    // Define the build data //

    final double toolbarHeight = max(
            config.iconSize,
            ezTextSize(
              config,
              text: config.ezL10n.gSettings,
              style: config.bodyStyle,
              textScaler: MediaQuery.textScalerOf(context),
            ).height) +
        config.padding;

    // Return the build //

    return EzAdaptiveParent(
      small: EzScaffold(
        config,
        body: body,
        footer: footer(config, settingsA11),
        fabs: <Widget>[
          updater(config),
          ...EzHybridAction.toFABs(config, actions),
          if (settingsFABs != null) ...settingsFABs!,
          ...config.backFABs(isHome: isHome, override: (!isHome && !isMobile())),
        ],
      ),
      medium: EzScaffold(
        config,
        appBar: PreferredSize(
          preferredSize: Size(double.infinity, toolbarHeight),
          child: EzAppBar(
            config,
            height: toolbarHeight,
            title: EzScrollView(
              config,
              reverseHands: true,
              showScrollHint: true,
              thumbVisibility: false,
              scrollDirection: Axis.horizontal,
              mainAxisAlignment: MainAxisAlignment.center,
              children: EzHybridAction.toAppBar(config, actions).toList(),
            ),
          ),
        ),
        body: body,
        footer: footer(config, settingsA11),
        fabs: <Widget>[
          updater(config),
          if (settingsFABs != null) ...settingsFABs!,
          ...config.backFABs(isHome: isHome),
        ],
      ),
    );
  }
}

EzFooter footer(EzProvider config, bool settingsA11) => EzFooter(
      config,
      a11howPath: settingsA11 ? ywt.openUIContributeA11 : ywt.wwContributeA11,
    );
