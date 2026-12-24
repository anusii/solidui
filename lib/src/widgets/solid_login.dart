/// Widget for logging in a Pod.
///
/// Copyright (C) 2025-2026, Software Innovation Institute, ANU.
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
/// Authors: Graham Williams, Anushka Vidanage, Ashley Tang, Dawei Chen, Tony
/// Chen

library;

// ignore_for_file: public_member_api_docs

import 'dart:async' show unawaited;

import 'package:material_ui/material_ui.dart';
import 'package:solidpod/solidpod.dart'
    show
        cancelSolidAuthenticate,
        getAppNameVersion,
        generateDefaultFolders,
        generateDefaultFiles,
        generateCustomFolders,
        prewarmSolidAuthenticate,
        setAppDirName,
        tryRestoreSession;

import 'package:solidui/src/constants/solid_config.dart';
import 'package:solidui/src/models/snackbar_config.dart';
import 'package:solidui/src/utils/solid_pod_login_record.dart';
import 'package:solidui/src/utils/solid_skip_login.dart';
import 'package:solidui/src/widgets/solid_login_actions.dart';
import 'package:solidui/src/widgets/solid_login_asset_helper.dart';
import 'package:solidui/src/widgets/solid_login_auth_handler.dart';
import 'package:solidui/src/widgets/solid_login_auto_config.dart';
import 'package:solidui/src/widgets/solid_login_build_helper.dart';
import 'package:solidui/src/widgets/solid_login_helper.dart';
import 'package:solidui/src/widgets/solid_login_loading.dart';
import 'package:solidui/src/widgets/solid_login_panel.dart';
import 'package:solidui/src/widgets/solid_login_snackbar_helper.dart';
import 'package:solidui/src/widgets/solid_login_theme_helper.dart';
import 'package:solidui/src/widgets/solid_theme_notifier.dart';

/// A widget to login to a Solid server for a user's token to access their Pod.

class SolidLogin extends StatefulWidget {
  const SolidLogin({
    required this.child,
    @Deprecated(_requiredDeprecation) this.required,
    this.appDirectory = '',
    this.image = const AssetImage(
      'assets/images/default_image.jpg',
      package: 'solidpod',
    ),
    this.logo = const AssetImage(
      'assets/images/default_logo.png',
      package: 'solidpod',
    ),
    this.title = 'Log in to your Solid Pod',
    this.webID = SolidConfig.defaultServerUrl,
    this.link = 'https://solidproject.org',
    @Deprecated(_continueDeprecation)
    this.continueButtonStyle = const ContinueButtonStyle(),
    this.infoButtonStyle = const InfoButtonStyle(),
    this.loginButtonStyle = const LoginButtonStyle(),
    this.registerButtonStyle = const RegisterButtonStyle(),
    this.changeKeyButtonStyle = const ChangeKeyButtonStyle(),
    this.themeConfig = const SolidLoginTheme(),
    this.snackbarConfig = const SnackbarConfig(),
    this.customFolderPathList = const [],
    required this.clientId,
    required this.redirectUris,
    this.postLogoutRedirectUris = const [],
    this.autoLogin = true,
    this.skipLogin,
    this.podOptional = true,
    super.key,
  });

  /// The app's welcome image used as the left panel or the background, and
  /// the app's logo as displayed at the top of the login panel.

  final AssetImage image, logo;

  /// The style of the REGISTER button.

  final RegisterButtonStyle registerButtonStyle;

  /// The style of the LOGIN button.

  final LoginButtonStyle loginButtonStyle;

  /// The style of the INFO button.

  final InfoButtonStyle infoButtonStyle;

  /// No longer used: CONTINUE is not drawn. The login page's close button
  /// goes into the app without a Pod instead, when [podOptional].

  @Deprecated(_continueDeprecation)
  final ContinueButtonStyle continueButtonStyle;

  /// The style of the CHANGE KEY button.

  final ChangeKeyButtonStyle changeKeyButtonStyle;

  /// The login text indicating what we are loging in to, the URI of the
  /// user's webID used to identify the Solid server to authenticate against,
  /// and the URL used as the value of the Visit link. Visit the link by
  /// clicking info button.

  final String title, webID, link;

  /// The child widget after logging in.

  final Widget child;

  /// Superseded by [continueButtonStyle], whose `visible` now decides whether
  /// CONTINUE is shown. An explicit false still counts towards
  /// [offersContinue], so the user can choose to skip the login page from the
  /// settings dialogue.

  @Deprecated(_requiredDeprecation)
  final bool? required;

  /// Whether the app can be used without a Pod, all things considered.
  ///
  /// [podOptional] decides, unless the app still passes the deprecated
  /// [required]: an app that said `required: true` needs a Pod and keeps
  /// its login page closed, and `required: false` said the same as
  /// [podOptional] true.

  bool get usableWithoutPod => required == null ? podOptional : !required!;

  /// Superseded by [usableWithoutPod]. CONTINUE is no longer drawn.

  @Deprecated('Use usableWithoutPod. CONTINUE is no longer drawn.')
  bool get offersContinue => usableWithoutPod;

  /// Directory name to consider when storing app data.

  final String appDirectory;

  /// Theme configuration for the login panel.

  final SolidLoginTheme themeConfig;

  /// Snackbar configuration for login notifications.

  final SnackbarConfig snackbarConfig;

  /// Custom list of folders to be created inside the data folder.

  final List customFolderPathList;

  /// URL of the app's client profile JSON-LD document. Required parameter.

  final String clientId;

  /// One redirect URI per platform. [pickRedirectUri] selects the correct
  /// entry at runtime based on the current platform.
  ///
  /// Provide all platform URIs here so the app works on every target without
  /// manual changes:
  /// ```dart
  /// redirectUris: [
  ///   'https://your-domain/redirect.html', // web
  ///   'com.example.app://redirect',         // android / ios / macOS
  ///   'http://localhost:4400/redirect',      // desktop (Windows / Linux)
  /// ]
  /// ```
  ///
  /// macOS shares the custom-scheme entry with mobile because `oidc_macos`
  /// uses `ASWebAuthenticationSession` and cannot receive a redirect on a
  /// `http://localhost` loopback URL. Make sure the macOS Runner's
  /// `Info.plist` registers the same scheme under `CFBundleURLSchemes`.

  final List<String> redirectUris;

  /// One post-logout redirect URI per platform. Defaults to the same
  /// selection as [redirectUris] when omitted.

  final List<String> postLogoutRedirectUris;

  /// When true, automatically restores a saved session on startup and navigates
  /// directly to [child] without showing the login page.
  ///
  /// Falls back to showing the login page if no valid session is found or if
  /// the user has opted out of "Stay signed in".

  final bool autoLogin;

  /// Whether the app starts straight in, without showing the login page.
  ///
  /// 20261224 gjw Left unset, the default, an app that can be used without
  /// a Pod ([podOptional]) starts straight in until it has been used with a
  /// Pod on this device, and from then on shows the login page whenever a
  /// saved session cannot be restored ([SolidPodLoginRecord]). A session
  /// that can be restored goes straight in either way ([autoLogin]). True
  /// always starts straight in, and false always shows the login page.
  ///
  /// This is the app's default. Either way the user can change it from the
  /// settings dialogue. Only the app's start-up is skipped: the login page
  /// shown on logout, or to log in from within the app, always appears, with
  /// a close button back into the app.

  final bool? skipLogin;

  /// Whether the app can be used without logging in to a Pod.
  ///
  /// When true, the default, the login page has a close button into the app
  /// without a Pod (unless CONTINUE is shown, which does the same), and the
  /// settings dialogue offers the choice to skip the login page at start-up.
  /// An app that cannot work without a Pod sets it false, and its login page
  /// then has no way past it but to log in.
  ///
  /// 20261223 gjw Its own setting, rather than inferred from [skipLogin], so
  /// an app may decide [skipLogin] at each start-up, say to show the login
  /// page only once a Pod has been used, and keep the close button on the
  /// starts it does not skip. It supersedes the deprecated `required: false`,
  /// which offered the same without saying so.

  final bool podOptional;

  @override
  State<SolidLogin> createState() => _SolidLoginState();
}

class _SolidLoginState extends State<SolidLogin> with WidgetsBindingObserver {
  /// The app version and the app name.

  String appVersion = '', appName = '';

  /// Check whether the dialog was dismissed by the user.

  bool isDialogCanceled = false;

  /// Default folders will be generated after user logged in.

  List<String> defaultFolders = [];

  /// Default files will be generated after user logged in.

  Map<dynamic, dynamic> defaultFiles = {};

  // Focus nodes for keyboard navigation.

  late final FocusNode _loginFocusNode;
  late final FocusNode _registerFocusNode,
      _infoFocusNode,
      _serverInputFocusNode;

  /// The resolved background image after checking available assets.

  AssetImage? _resolvedImage;

  /// The resolved logo image after checking available assets.

  AssetImage? _resolvedLogo;

  /// Whether asset resolution has completed.

  bool _assetsResolved = false;

  /// Whether an auto-login check is in progress (shows a loading screen).

  bool _checkingAutoLogin = false;

  /// Whether the login page is being skipped (shows a loading screen).

  bool _skipping = false;

  /// Whether [SolidSkipLogin.atStartup] has answered yet.
  ///
  /// 20261007 gjw THE LOGIN PAGE MUST NOT BE BUILT BEFORE THIS IS TRUE. The
  /// skip decision reads SharedPreferences, so it is not known for the first
  /// few frames, while _resolveImageAssets races it. Whichever finishes
  /// first, there was a window where _assetsResolved was true and _skipping
  /// was still false — and build() took that to mean "show the login page".
  /// An app with skipLogin: true therefore flashed the whole login screen,
  /// and its spinner, before skipping it.
  ///
  /// Kept apart from _skipping because the two say different things: this is
  /// "we know", that is "the answer was yes".

  bool _skipDecided = false;

  /// Whether the user wishes to persist the login session across app restarts.

  bool _staySignedIn = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // 20261224 gjw Before anything reads or notes the Pod login record, so it
    // is kept under this app's name. See SolidPodLoginRecord.

    SolidPodLoginRecord.useApp(widget.appDirectory);
    solidThemeNotifier.addListener(_onThemeChanged);

    // Load the persisted theme preference before the first build.
    _initTheme();

    // Initialise focus nodes for keyboard navigation.

    _loginFocusNode = FocusNode(debugLabel: 'loginButton');
    _registerFocusNode = FocusNode(debugLabel: 'registerButton');
    _infoFocusNode = FocusNode(debugLabel: 'infoButton');
    _serverInputFocusNode = FocusNode(debugLabel: 'serverInput');

    // Restore the persisted "Stay signed in" preference.

    _loadStaySignedInPreference();

    // Resolve image assets with fallback logic.

    _resolveImageAssets();

    // Clear any stale session from a previous "Stay signed in" opt-out.

    SolidLoginAuthHandler.clearSessionIfRequired();

    // If autoLogin is requested, attempt silent session restoration, and skip
    // the login page if asked to, after the first frame so that context is
    // available for navigation.

    WidgetsBinding.instance.addPostFrameCallback((_) => _startUp());

    // dc 20251022: please explain why calling an async without await.

    _initPackageInfo();

    // Resolve the default WebID's issuer and initialise the OIDC manager now,
    // ahead of any login click. Safari's popup blocker requires window.open()
    // to fire within the same user-gesture handling as the click; without
    // this, solidAuthenticate() would still be awaiting the WebID/issuer
    // lookup and discovery-document fetch by the time it tries to open the
    // auth popup, and Safari silently blocks it. Only helps when the WebID
    // field is left at its prefilled default — a custom WebID typed in and
    // submitted immediately still hits the un-prewarmed path.
    unawaited(
      prewarmSolidAuthenticate(
        widget.webID,
        clientId: widget.clientId,
        redirectUris: widget.redirectUris,
        postLogoutRedirectUris: widget.postLogoutRedirectUris,
      ),
    );

    // Auto-configure SolidAuthHandler with this login's settings.
    // This ensures re-login from within the app uses the same configuration,
    // including button styles and theme so the login page appearance is
    // preserved across logout/re-login cycles.

    autoConfigureAuthHandler(widget);
  }

  /// Restore a saved session if asked to, and otherwise, when the login page
  /// is to be skipped, carry on into the app just as CONTINUE does.

  Future<void> _startUp() async {
    // A failure here must still OPEN the gate. The decision reads
    // SharedPreferences, which can throw, and build() holds a bare spinner
    // until _skipDecided — so letting this escape would hang the app on a
    // loading screen with no way forward. Not skipping is the safe answer:
    // it shows the login page, which still offers CONTINUE or close.

    var skip = false;
    try {
      // 20261224 gjw Unset, skip only until the app has been used with a
      // Pod, and never for an app that needs one. See SolidPodLoginRecord.

      final byDefault = await SolidPodLoginRecord.skipByDefault(
        skipLogin: widget.skipLogin,
        podOptional: widget.usableWithoutPod,
      );
      skip = await SolidSkipLogin.atStartup(
        podOptional: widget.usableWithoutPod,
        byDefault: byDefault,
      );
    } on Object catch (e) {
      debugPrint('[SolidLogin] could not read the skip preference: $e');
    }

    // Set together, and whatever the answer: an app that is NOT skipping
    // needs _skipDecided true just as much, or its login page would never
    // be built at all.

    if (mounted) {
      setState(() {
        _skipping = skip;
        _skipDecided = true;
      });
    }

    // 20261007 gjw _skipping IS CLEARED ONLY IF WE ARE STAYING HERE.
    //
    // _performContinue pushes the app over this page, but this widget is
    // still mounted while that route transition runs. Clearing _skipping
    // unconditionally therefore let build() draw the WHOLE LOGIN PAGE for
    // those few frames, right at the end of start-up — the Continue and
    // Info buttons visibly appearing and vanishing just before the app.
    // That was the flash, and it is at the END of start-up, not the
    // beginning.
    //
    // It cannot simply never be cleared. performContinue returns without
    // pushing when the Pod structure check fails, and that user is being
    // sent back to log in again — they need this page, not a spinner for
    // ever. So the decision follows whether it actually pushed.

    var pushed = widget.autoLogin && await _checkAutoLogin();
    if (skip && !pushed && mounted) {
      pushed = await _performContinue(silent: true);
    }
    if (!pushed && mounted) setState(() => _skipping = false);
  }

  /// Resolves the image and logo assets with fallback logic.
  ///
  /// For each asset (image and logo), the resolution order is:
  /// 1. Try the user-specified path from widget.image/widget.logo
  /// 2. If not found, try the alternate extension (png->jpg or jpg->png)
  /// 3. If none exist, fall back to solidui package defaults

  Future<void> _resolveImageAssets() async {
    _resolvedImage = await SolidLoginAssetHelper.resolveAssetWithFallback(
      widget.image,
      'app_image',
    );
    _resolvedLogo = await SolidLoginAssetHelper.resolveAssetWithFallback(
      widget.logo,
      'app_icon',
    );
    if (mounted) setState(() => _assetsResolved = true);
  }

  /// Loads the persisted "Stay signed in" preference from SharedPreferences.

  Future<void> _loadStaySignedInPreference() async {
    final value = await SolidLoginAuthHandler.getStaySignedIn();
    if (mounted) setState(() => _staySignedIn = value);
  }

  /// Attempts silent session restoration. On success navigates directly to
  /// [widget.child]; on failure shows the login page as normal.
  ///
  /// Returns whether the app was PUSHED, which is not quite the same as
  /// whether a session was restored: a restored session whose Pod fails the
  /// structure check sends the user back to log in, and the caller has to
  /// know that so it stops showing the loading screen.

  Future<bool> _checkAutoLogin() async {
    if (!mounted) return false;

    // Honour the "Stay signed in" opt-out — if disabled, skip auto-login.
    final staySignedIn = await SolidLoginAuthHandler.getStaySignedIn();
    if (!staySignedIn || !mounted) return false;

    if (mounted) setState(() => _checkingAutoLogin = true);

    // tryRestoreSession() reads from secure storage (libsecret / GNOME keyring
    // on Linux). If that is unreadable it throws a PlatformException.
    //
    // 20260924 gjw THIS PATH MUST NOT INTERRUPT THE USER. It runs at startup,
    // unprompted, and "Stay signed in" defaults to true, so it runs even for
    // someone who has never logged in. A modal here stood between that person
    // and the CONTINUE button, announcing that "login cannot continue" about
    // a login they were not attempting — and, where secure storage is refused
    // rather than merely locked, showing them a wall of raw D-Bus text. A
    // strictly confined snap without password-manager-service connected does
    // exactly that.
    //
    // Failing to READ a stored session means there is no session to restore,
    // which is the ordinary state of a first run, so fall through to the
    // login page exactly as a genuinely absent session does below.
    //
    // The explanation is not lost. Every user-initiated path in
    // [SolidLoginActions] — login, continue, try-another-account — still
    // raises showSecureStorageError, so anyone actually trying to sign in is
    // told why it failed, at the moment they asked for it.

    final List<dynamic>? session;
    try {
      session = await tryRestoreSession();
    } catch (e) {
      debugPrint('_checkAutoLogin: tryRestoreSession failed: $e');
      if (mounted) setState(() => _checkingAutoLogin = false);

      return false;
    }

    if (!mounted) return false;
    if (session == null) {
      setState(() => _checkingAutoLogin = false);
      return false;
    }

    // 20260728 gjw Session restored. Previously we navigated straight to
    // the child widget here, which skipped the remote Pod structure
    // verification that both the LOGIN and CONTINUE paths perform. If the
    // app's folder had been removed on the server (e.g. moved aside as a
    // backup), the app would proceed into a broken environment and prompt
    // for a security key that can no longer be verified against the
    // (missing) keyset. Route through the same CONTINUE flow instead so
    // the structure is verified and, when incomplete, the user is signed
    // out with a message to log in again (which re-runs the setup wizard
    // to re-initialise the Pod).

    // The default structure lists are populated asynchronously by
    // _initPackageInfo() and may not be ready yet in this post-frame
    // callback; performContinue() skips verification when the folder list
    // is empty, so ensure they are populated before the check.

    if (defaultFolders.isEmpty) await _loadDefaultStructure();

    if (!mounted) return false;

    // Also silent: a session restored by itself is start-up too, and the
    // user pressed nothing here either.
    //
    // 20261008 gjw _checkingAutoLogin IS CLEARED ONLY IF WE ARE STAYING HERE,
    // for the same reason as _skipping in _startUp. It used to be cleared
    // before this call, so the whole login page was built for as long as the
    // Pod structure check took, and then the app was pushed over it. An app
    // without skipLogin (photopod) flashed its login page on every start-up
    // with a cached session.

    final pushed = await _performContinue(silent: true);
    if (!pushed && mounted) setState(() => _checkingAutoLogin = false);

    return pushed;
  }

  /// The CONTINUE action, shared by the button, a restored session, and a
  /// skipped login page.
  ///
  /// [silent] for the two START-UP paths, where the user pressed nothing:
  /// the Pod structure check then runs without putting a modal dialog over
  /// the app. The button passes it false, because someone who taps CONTINUE
  /// has asked for something and should see it happening.

  Future<bool> _performContinue({bool silent = false}) {
    _resetDialogCanceledState();
    return SolidLoginActions.performContinue(
      context: context,
      childWidget: widget.child,
      defaultFolders: defaultFolders,
      defaultFiles: defaultFiles,
      updateDialogCanceledState: updateState,
      showSnackbar: _showSnackbar,
      staySignedIn: _staySignedIn,
      silent: silent,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    solidThemeNotifier.removeListener(_onThemeChanged);

    // Abandon any in-flight OAuth flow so the awaited future does not leak
    // beyond the lifetime of this widget.

    cancelSolidAuthenticate();

    // Dispose focus nodes to avoid memory leaks.

    _loginFocusNode.dispose();
    _registerFocusNode.dispose();
    _infoFocusNode.dispose();
    _serverInputFocusNode.dispose();

    super.dispose();
  }

  /// Called when the platform brightness changes.
  /// Triggers a rebuild to update the theme when in system mode.

  @override
  void didChangePlatformBrightness() {
    if (mounted && solidThemeNotifier.themeMode == ThemeMode.system) {
      setState(() {});
    }
  }

  /// Callback when theme notifier changes.

  void _onThemeChanged() => mounted ? setState(() {}) : null;
  bool get isDarkMode => SolidLoginThemeHelper.isDarkMode(context);

  /// The colours in force, chosen by the current light or dark mode.

  SolidLoginThemeMode get _currentTheme =>
      isDarkMode ? widget.themeConfig.darkTheme : widget.themeConfig.lightTheme;

  Future<void> _initTheme() async {
    await solidThemeNotifier.initialize();
    if (mounted) setState(() {});
  }

  /// Populate the default folder and file lists for the app's data folder.
  ///
  /// Shared by [_initPackageInfo] and the auto-login check, which needs the
  /// lists in place before it can verify the Pod structure.

  Future<void> _loadDefaultStructure() async {
    await setAppDirName(widget.appDirectory);
    final folders = await generateDefaultFolders();
    final files = await generateDefaultFiles();
    final customFolders = generateCustomFolders(widget.customFolderPathList);
    if (!mounted) return;
    setState(() {
      defaultFolders = folders + customFolders;
      defaultFiles = files;
    });
  }

  Future<void> _initPackageInfo() async {
    if (!mounted) return;
    await _loadDefaultStructure();
    final appInfo = await getAppNameVersion();
    if (!mounted) return;
    setState(() {
      appName = appInfo.name;
      appVersion = appInfo.version;
    });
  }

  // Function to update [_isDialogCanceled].

  void updateState() {
    if (mounted) setState(() => isDialogCanceled = true);
    cancelSolidAuthenticate();
  }

  // Reset the cancellation flag at the start of each new login or continue
  // attempt.

  void _resetDialogCanceledState() {
    if (mounted && isDialogCanceled) {
      setState(() => isDialogCanceled = false);
    }
  }

  // Helper method to create and show a snackbar with consistent theming.

  void _showSnackbar(
    String message, {
    Duration? duration,
    bool showAction = true,
  }) {
    SolidLoginSnackbarHelper.showSnackbar(
      context,
      message: message,
      isDarkMode: isDarkMode,
      currentTheme: _currentTheme,
      snackbarConfig: widget.snackbarConfig,
      duration: duration,
      showAction: showAction,
    );
  }

  void _toggleTheme() => solidThemeNotifier.toggleTheme();

  @override
  Widget build(BuildContext context) {
    // Show a loading indicator whilst assets are being resolved or an
    // auto-login check is in progress.

    if (solidLoginIsLoading(
      skipDecided: _skipDecided,
      assetsResolved: _assetsResolved,
      checkingAutoLogin: _checkingAutoLogin,
      skipping: _skipping,
    )) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // Use resolved image with fallback support.

    final effectiveImage = _resolvedImage ?? SolidConfig.soliduiDefaultImage;

    // The login box's default image Widget for the left/background panel
    // depending on screen width.

    final loginBoxDecor = BoxDecoration(
      image: DecorationImage(image: effectiveImage, fit: BoxFit.cover),
    );
    final webIdController = TextEditingController()..text = widget.webID;

    // Shared login action used by the login button and the server text field's
    // onFieldSubmitted callback so that pressing Enter in either triggers
    // login. The implementation lives in [SolidLoginActions] so that this
    // widget stays focused on composition.

    Future<void> performLogin() {
      _resetDialogCanceledState();
      return SolidLoginActions.performLogin(
        context: context,
        webIdController: webIdController,
        defaultFolders: defaultFolders,
        defaultFiles: defaultFiles,
        originalLoginWidget: widget,
        childWidget: widget.child,
        isDialogCanceled: () => isDialogCanceled,
        updateDialogCanceledState: updateState,
        showSnackbar: _showSnackbar,
        staySignedIn: _staySignedIn,
        clientId: widget.clientId,
        redirectUris: widget.redirectUris,
        postLogoutRedirectUris: widget.postLogoutRedirectUris,
      );
    }

    Future<void> performTryAnotherAccount() =>
        SolidLoginActions.performTryAnotherAccount(
          context: context,
          performLoginCallback: performLogin,
        );

    final registerButton = SolidLoginBuildHelper.buildRegisterButton(
      context: context,
      style: widget.registerButtonStyle,
      webIdController: webIdController,
      focusNode: _registerFocusNode,
      child: widget.child,
    );

    final loginButton = SolidLoginBuildHelper.buildLoginButton(
      context: context,
      style: widget.loginButtonStyle,
      performLogin: performLogin,
      focusNode: _loginFocusNode,
    );

    final infoButton = SolidLoginBuildHelper.buildInfoButton(
      style: widget.infoButtonStyle,
      link: widget.link,
      focusNode: _infoFocusNode,
    );

    // Use resolved logo with fallback support.

    final effectiveLogo = _resolvedLogo ?? SolidConfig.soliduiDefaultLogo;

    // "Stay signed in" checkbox.

    final staySignedInCheckbox =
        SolidLoginBuildHelper.buildStaySignedInCheckbox(
          value: _staySignedIn,
          onChanged: (newValue) {
            setState(() => _staySignedIn = newValue);
            SolidLoginAuthHandler.setStaySignedIn(newValue);
          },
          textColor: _currentTheme.textColor,
        );

    final tryAnotherAccountButton =
        SolidLoginBuildHelper.buildTryAnotherAccountButton(
          onPressed: performTryAnotherAccount,
          textColor: _currentTheme.textColor,
        );

    // Build the login panel content.

    final loginPanelContent = SolidLoginPanel.buildPanelContent(
      context: context,
      logo: effectiveLogo,
      title: widget.title,
      appVersion: appVersion,
      webIdController: webIdController,
      buttons: [
        if (widget.loginButtonStyle.visible) loginButton,
        if (widget.registerButtonStyle.visible) registerButton,
        if (widget.infoButtonStyle.visible) infoButton,
      ],
      currentTheme: _currentTheme,
      serverInputFocusNode: _serverInputFocusNode,
      onServerSubmitted: performLogin,
      staySignedInCheckbox: staySignedInCheckbox,
      tryAnotherAccountButton: tryAnotherAccountButton,
    );

    // 20261223 gjw The close button is THE way into an app that runs without
    // a Pod. CONTINUE did the same, was hidden by default and shown by no
    // app, and is no longer drawn.

    final loginPanelDecor = SolidLoginPanel.buildPanelWithThemeToggle(
      panelContent: loginPanelContent,
      currentThemeMode: solidThemeNotifier.themeMode,
      onThemeToggle: _toggleTheme,
      onClose: SolidSkipLogin.offered ? _performContinue : null,
    );

    final loginPanel = SolidLoginPanel.buildCompletePanel(
      context: context,
      panelDecor: loginPanelDecor,
      currentTheme: _currentTheme,
    );

    return SolidLoginBuildHelper.buildScaffold(
      context: context,
      loginBoxDecor: loginBoxDecor,
      loginPanel: loginPanel,
    );
  }
}

const _requiredDeprecation =
    'Use podOptional, which is true by default. An app that needs a Pod sets '
    'podOptional: false.';

const _continueDeprecation =
    'CONTINUE is no longer drawn. The login page has a close button into '
    'the app without a Pod instead, when podOptional is true (the default).';
