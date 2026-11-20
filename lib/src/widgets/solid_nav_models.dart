/// Solid Navigation Models - Generic data models for navigation components.
///
// Time-stamp: <Wednesday 2025-08-06 16:30:00 +1000 Tony Chen>
///
/// Copyright (C) 2025, Software Innovation Institute, ANU.
///
/// Licensed under the MIT License (the "License").
///
/// License: https://choosealicense.com/licenses/mit/.
//
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in
// all copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.
///
/// Authors: Tony Chen

library;

import 'package:material_ui/material_ui.dart';

import 'package:solidui/solidui.dart';

/// How a navigation surface (rail, bottom bar, More sheet, drawer) would
/// draw an entry's [SolidNavTab.icon]: given to a [SolidNavIconBuilder] so a
/// custom icon can match it.

class SolidNavIconStyle {
  /// The icon size this surface uses.

  final double size;

  /// The colour this surface gives the icon, which reflects [selected].

  final Color color;

  /// Whether the entry is the selected one.

  final bool selected;

  const SolidNavIconStyle({
    required this.size,
    required this.color,
    required this.selected,
  });
}

/// Draws a navigation entry's icon in place of its [IconData], e.g. an
/// avatar or a badge.

typedef SolidNavIconBuilder = Widget Function(
  BuildContext context,
  SolidNavIconStyle style,
);

/// Configuration for a navigation tab.

class SolidNavTab {
  /// The display title of the tab.

  final String title;

  /// The icon to display for the tab.

  final IconData icon;

  /// Optionally draws the icon instead of [icon], which is then only a
  /// fallback. Use it for icons that aren't glyphs in an icon font.

  final SolidNavIconBuilder? iconBuilder;

  /// Optional custom colour for the icon. If null, uses theme default.

  final Color? color;

  /// The child widget to display when this tab is selected.

  final Widget? child;

  /// Optional tooltip message for the tab (supports Markdown).

  final String? tooltip;

  /// Optional dialogue message to show when tab is selected.

  final String? message;

  /// Optional dialogue title when showing a message.

  final String? dialogTitle;

  /// Optional custom action to execute when tab is selected.

  final void Function(BuildContext)? action;

  /// Whether this tab should be moved into the overflow "More" menu on
  /// the bottom navigation bar, which is used on narrow screens on every
  /// platform.

  final bool showInOverflow;

  const SolidNavTab({
    required this.title,
    required this.icon,
    this.iconBuilder,
    this.color,
    this.child,
    this.tooltip,
    this.message,
    this.dialogTitle,
    this.action,
    this.showInOverflow = false,
  });

  /// This tab's icon as a surface draws it: from [iconBuilder] if given,
  /// else [icon] at [size] in [color].

  Widget buildIcon(
    BuildContext context, {
    required double size,
    required Color color,
    required bool selected,
  }) {
    final builder = iconBuilder;
    if (builder == null) {
      return Icon(icon, size: size, color: color);
    }
    return SizedBox.square(
      dimension: size,
      child: builder(
        context,
        SolidNavIconStyle(size: size, color: color, selected: selected),
      ),
    );
  }
}

/// User information configuration for the navigation drawer.

class SolidNavUserInfo {
  /// The user's display name. If null and webId is provided,
  /// the username will be automatically extracted from the WebID.

  final String? userName;

  /// The user's WebID (optional).

  final String? webId;

  /// Whether to show the WebID in the drawer.

  final bool showWebId;

  /// Custom user avatar widget (optional).

  final Widget? avatar;

  /// Custom user avatar icon (used if avatar widget is null).

  final IconData? avatarIcon;

  /// Custom avatar size.

  final double? avatarSize;

  /// Version configuration for displaying version information in the drawer.

  final SolidVersionConfig? versionConfig;

  /// Whether to enable the Pod-backed profile feature (avatar + display name).
  /// When true, the nav drawer header and app bar will show the profile
  /// avatar from the Pod and allow editing via the profile editor.

  final bool enableProfile;

  const SolidNavUserInfo({
    this.userName,
    this.webId,
    this.showWebId = false,
    this.avatar,
    this.avatarIcon,
    this.avatarSize,
    this.versionConfig,
    this.enableProfile = false,
  });

  /// Gets the effective display name, extracting from WebID if necessary.

  String get effectiveUserName {
    if (userName != null && userName!.isNotEmpty) {
      return userName!;
    }

    final extracted = WebIdParts.tryParse(webId)?.username ?? '';
    if (extracted.isNotEmpty) {
      return extracted;
    }

    return 'Not logged in';
  }
}

/// Configuration for an AppBar action button.

class SolidAppBarAction {
  /// Unique identifier for this action. Used for ordering and visibility
  /// settings in Preferences. If not provided, an auto-generated ID will be
  /// used based on the action's position in the list.

  final String? id;

  /// The icon to display.

  final IconData icon;

  /// The tooltip message to show on hover/long press.

  final String? tooltip;

  /// The callback when the button is pressed.

  final VoidCallback onPressed;

  /// Custom colour for the icon. If null, uses theme primary colour.

  final Color? color;

  /// Whether this action should be shown on narrow screens.

  final bool showOnNarrowScreen;

  /// Whether this action should be shown on very narrow screens.

  final bool showOnVeryNarrowScreen;

  /// Whether this action is shown at all, in the AppBar or the overflow
  /// menu. Hiding an action this way, rather than leaving it out of
  /// [SolidAppBarConfig.actions], keeps its id registered in preferences, so
  /// it returns to its place in the order when shown again.

  final bool visible;

  /// Initial order index for this action. Lower values appear first (leftmost).
  /// If not specified, the order will be based on the position in the actions
  /// list. This can be overridden by user preferences.

  final int? initialIndex;

  const SolidAppBarAction({
    this.id,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.color,
    this.showOnNarrowScreen = true,
    this.showOnVeryNarrowScreen = true,
    this.visible = true,
    this.initialIndex,
  });
}

/// Configuration for an overflow menu item.

class SolidOverflowMenuItem {
  /// Unique identifier for this menu item.

  final String id;

  /// The icon to display.

  final IconData icon;

  /// The text label to display.

  final String label;

  /// The callback when the item is selected.

  final VoidCallback onSelected;

  /// Whether this item should be shown in the overflow menu.

  final bool showInOverflow;

  const SolidOverflowMenuItem({
    required this.id,
    required this.icon,
    required this.label,
    required this.onSelected,
    this.showInOverflow = true,
  });
}

/// Configuration for version information display.

class SolidVersionConfig {
  /// The version string to display.

  final String? version;

  /// The URL to the changelog.

  final String? changelogUrl;

  /// Whether to show the version number text alongside any update affordance.
  /// Defaults to true. Set to false to hide the version label while still
  /// allowing the discover-and-download button to surface when a newer
  /// release is detected.

  final bool showVersion;

  /// Whether to show the date alongside the version.

  final bool showDate;

  /// The tooltip message for the version widget.

  final String? tooltip;

  /// Custom text style for the version widget. The default text style
  /// uses color to represent the currency of the app, where blue is
  /// most recent version, and red is more recent version available.
  ///
  /// This style is used in the navigation drawer header. For the app bar,
  /// see [appBarTextStyle], which falls back to this when not set.

  final TextStyle? userTextStyle;

  /// Custom text style for the version widget when shown in the app bar.
  ///
  /// The app bar typically has a coloured background (e.g. the app's primary
  /// colour) where the drawer's [userTextStyle] may be unreadable, so this
  /// allows a separate style (for example white text). When null, the app
  /// bar falls back to [userTextStyle].

  final TextStyle? appBarTextStyle;

  /// Whether to show the discover-and-download button when a newer
  /// version is detected. Defaults to false (hidden). The button is
  /// only rendered when this flag is enabled, a newer release is found
  /// in the CHANGELOG and [downloadUrl] is provided.

  final bool showUpdateButton;

  /// URL launched when the discover-and-download button is tapped.
  /// Typically points at an installer (.exe, .apk, .dmg) or release
  /// page. Required for the update button to be rendered.

  final String? downloadUrl;

  /// Optional label shown next to the download icon on the update
  /// button. Defaults to `Update` when null.

  final String? updateButtonLabel;

  /// Creates version configuration.

  const SolidVersionConfig({
    this.version,
    this.changelogUrl,
    this.showVersion = true,
    this.showDate = true,
    this.tooltip,
    this.userTextStyle,
    this.appBarTextStyle,
    this.showUpdateButton = false,
    this.downloadUrl,
    this.updateButtonLabel,
  });
}

/// Configuration for theme toggle functionality.

class SolidNavThemeConfig {
  /// Whether the theme toggle is enabled.

  final bool enabled;

  /// The tooltip message for light mode.

  final String lightModeTooltip;

  /// The tooltip message for dark mode.

  final String darkModeTooltip;

  /// Custom callback for theme toggle. If null, uses default behaviour.

  final Future<void> Function()? onToggle;

  const SolidNavThemeConfig({
    this.enabled = true,
    this.lightModeTooltip = 'Switch to light theme',
    this.darkModeTooltip = 'Switch to dark theme',
    this.onToggle,
  });
}

/// Comprehensive configuration for creating an AppBar.

class SolidAppBarConfig {
  /// The title to display in the AppBar.

  final String title;

  /// Background colour for the AppBar. If null, uses theme default.

  final Color? backgroundColor;

  /// List of action buttons to display.

  final List<SolidAppBarAction> actions;

  /// List of overflow menu items for narrow screens.

  final List<SolidOverflowMenuItem> overflowItems;

  /// Version configuration. If null, version widget is not shown.

  final SolidVersionConfig? versionConfig;

  /// Theme toggle configuration. If null, theme toggle is not shown.

  final SolidNavThemeConfig? themeConfig;

  /// Width threshold for narrow screens.

  final double narrowScreenThreshold;

  /// Width threshold for very narrow screens.

  final double veryNarrowScreenThreshold;

  /// Action IDs that should default to the overflow menu on very narrow
  /// screens.

  final Set<String> defaultOverflowActionIds;

  /// Whether to show the overflow (More) menu at every width, rather than
  /// only below [veryNarrowScreenThreshold]. Actions marked to go in the
  /// overflow menu then always sit in it, keeping the AppBar to its most
  /// important buttons. Other width-based behaviour, such as the version
  /// widget and each action's `showOnVeryNarrowScreen`, still follows
  /// [veryNarrowScreenThreshold].

  final bool alwaysShowOverflowMenu;

  /// Whether to show the Pod-backed profile avatar in the app bar.

  final bool enableProfile;

  /// Reloads the app's data from the Pod, returning true when it changed.
  ///
  /// When given, the profile menu offers Refresh from Pod, above Change Pod
  /// Password and only while logged in, and reports the outcome in a dialog.
  /// See [handleSolidPodRefresh].

  final Future<bool> Function()? onRefreshFromPod;

  const SolidAppBarConfig({
    required this.title,
    this.backgroundColor,
    this.actions = const [],
    this.overflowItems = const [],
    this.versionConfig,
    this.themeConfig,
    this.narrowScreenThreshold = NavigationConstants.narrowScreenThreshold,
    this.veryNarrowScreenThreshold =
        NavigationConstants.veryNarrowScreenThreshold,
    this.defaultOverflowActionIds = const {},
    this.alwaysShowOverflowMenu = false,
    this.enableProfile = false,
    this.onRefreshFromPod,
  });

  /// Whether actions marked for the overflow menu go into it, rather than
  /// the AppBar, at the given [layoutWidth].

  bool usesOverflowMenu(double layoutWidth) =>
      alwaysShowOverflowMenu || layoutWidth < veryNarrowScreenThreshold;
}

/// Configuration for navigation drawer user information.

class SolidNavUserConfig {
  /// The user's display name.

  final String userName;

  /// The user's WebID or identifier (optional).

  final String? userId;

  /// Whether to show the user ID in the drawer.

  final bool showUserId;

  /// Custom user avatar widget (optional).

  final Widget? avatar;

  /// Custom user avatar icon (used if avatar widget is null).

  final IconData? avatarIcon;

  /// Custom avatar size.

  final double? avatarSize;

  /// Background colour for the user header.

  final Color? headerBackgroundColor;

  /// Text colour for the user header.

  final Color? headerTextColor;

  const SolidNavUserConfig({
    required this.userName,
    this.userId,
    this.showUserId = false,
    this.avatar,
    this.avatarIcon,
    this.avatarSize,
    this.headerBackgroundColor,
    this.headerTextColor,
  });
}

/// Configuration for logout functionality.

class SolidLogoutConfig {
  /// Whether to show logout option.

  final bool enabled;

  /// Custom logout icon.

  final IconData icon;

  /// Custom logout text.

  final String text;

  /// The logout callback.

  final void Function(BuildContext) onLogout;

  /// Custom colour for logout elements.

  final Color? color;

  const SolidLogoutConfig({
    this.enabled = true,
    this.icon = Icons.logout,
    this.text = 'Logout',
    required this.onLogout,
    this.color,
  });
}
