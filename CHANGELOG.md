# SolidUI Change Log

Noted here are the high level changes for the package.

Guide: Each version update is recorded here with a short user-oriented
description of the update. Updates in the 1.0.n series are heading
toward a 1.1 release. The `[version timestamp user]` string is
utilised by the flutter version_widget package.

The package is available from
[pub.dev](https://pub.dev/packages/solidui).

[//]: # (Coding documentation is available from [solid community)

[//]: # (au]&#40;https://solidcommunity.au/docs/solidui&#41;)

## 2.3 Login page once a Pod has been used

+ Login page only once a Pod has been used, by default [2.3.0 20261224 gjw]

## 2.2 Login page close button

+ Settings switches sit beside their explanation [2.2.3 20261224 gjw]
+ Security key prompt names the app, keys differ by app [2.2.2 20261224 gjw]
+ Register warns free Solid servers are at own risk [2.2.1 20261224 gjw]
+ Close button replaces CONTINUE, new podOptional [2.2.0 20261223 gjw]

## 2.1 Updated solidpod

+ Sharing pages titled Share and Shared With Me, not demo text [2.1.3 20261221 gjw]
+ Back on a pushed page returns to it, not a blank screen [2.1.2 20261221 gjw]
+ Builds with material_ui 1.14 and its LoadingIndicator [2.1.1 20261215 gjw]
+ Update to solidpod 2.1.0 [2.1.0 20261209 cdawei]

## 2.0 Material UI

+ Settings follow the profile in the Profile dialog [2.0.2 20261206 gjw]
+ File upload row is icons only, each explained by tooltip [2.0.1 20261130 gjw]
+ Migrate to material_ui so apps must migrate with it [2.0.0 20261121 gjw]

## 1.5 Login and Register

+ Login stays put, key status now shown before it [1.5.15 20261028 gjw]
+ Key status shows nothing until it is determined [1.5.14 20261028 gjw]
+ Every tooltip is Markdown, a bold title then the tip [1.5.13 20261024 gjw]
+ Status bar shown from 600 wide, same as side menu [1.5.12 20261022 gjw]
+ Menu button has Markdown tooltip explaining wavy lines [1.5.11 20261021 gjw]
+ Side menu from 600 wide, for a phone in landscape [1.5.10 20261017 gjw]
+ Refresh from Pod in the profile menu, Pod not POD [1.5.9 20261017 gjw]
+ Login page buttons are all the same width [1.5.8 20261015 av]
+ Show a saved security key in the status bar at once [1.5.7 20261014 gjw]
+ Keep the security key after a Session Expired login [1.5.6 20261013 gjw]
+ Bump file_picker 13.1.0 [1.5.5 20261011 gjw]
+ Bump solidpod 1.1.1 [1.5.4 20261011 gjw]
+ Login and Register share a row when CONTINUE is hidden [1.5.3 20261009 gjw]
+ Separate profile pictures when logged in and logged out [1.5.2 20261009 gjw]
+ Skip login without CONTINUE, close button on login page [1.5.1 20261009 gjw]
+ Login page shows only LOGIN and REGISTER by default [1.5.0 20261008 gjw]

## 1.4 Skip Login

+ No login page flash when a cached session is restored [1.4.6 20261008 gjw]
+ Avoid login page flash amd Pod check on start-up [1.4.5 20261007 gjw]
+ Menu icon lines turn wavy while logged in to a Pod [1.4.4 20261005 gjw]
+ Menu icon is tinted while logged in to a Pod [1.4.3 20261004 gjw]
+ Tapping login with a dead session now logs in [1.4.2 20261004 gjw]
+ Button Order now shows icons only, names in tooltips [1.4.1 20261003 gjw]
+ Apps can skip the login page when Continue is on [1.4.0 20261002 gjw]

## 1.3 Review and refine the security key popup at login

+ Login no longer asks for the security key twice [1.3.1 20261002 gjw]
+ Security key Cancel returns to the app, not a loop [1.3.0 20261002 gjw]

## 1.2 Custom Navigation Icons

+ Menu entries can draw own icon with iconBuilder [1.2.0 20260925 jesscmoore]

## 1.1 Generalise and Tune

+ Continue works if keyring unreadable, instead of nothing [1.1.3 20260924 gjw]
+ Snap keyring refusal shows exact snap connect command [1.1.2 20260924 gjw]
+ Auto-login not block Continue if keyring unreadable [1.1.1 20260924 gjw]
+ BREAKING: Rename readmeUrl to docsUrl [1.1.0 20260923 jesscmoore]

## 1.0 Consolidate Android Login

+ Nav bar More menu on all narrow screens [1.0.52 20260921 jesscmoore]
+ Always show AppBar overflow menu option [1.0.51 20260921 jesscmoore]
+ Shared understated SnackBar with auto-dismiss [1.0.50 20260921 gjw]
+ Export resilient snackbar [1.0.49 20260917 jesscmoore]
+ Add internet connection retries [1.0.48 20260916 jesscmoore]
+ Overflow menu in More button on mobile nav bar [1.0.47 20260915 jesscmoore]
+ Plainer wording when a sign-in does not complete [1.0.46 20260918 gjw]
+ Report offline rather than doing nothing on Login [1.0.45 20260915 gjw]
+ Name login errors: internet, address or server [1.0.44 20260915 gjw]
+ Updated version widget dependency [1.0.43 20260914 gjw]
+ Date-stamp comments at the start rather than the end [1.0.42 20260914 gjw]
+ One Settings, in the profile menu beside Profile [1.0.41 20260913 gjw]
+ Settings dialogue with a Window Size section [1.0.40 20260913 gjw]
+ Migrate oidc from 0->4 [1.0.39 20260904 gjw]
+ Fix security key popup failing to display [1.0.38 20260903 gjw]
+ Update dependency (rdf from rdflib) [1.0.37 20260903 gjw]
+ file_picker v12.x [1.0.36 20260903 dc]
+ Updated list of known solid servers [1.0.35 20260902 gjw]
+ Streamline login logout [1.0.34 20260828 anushkavidanage]
+ Session storage for web security key [1.0.33 20260819 gjw]
+ Fix restoring large files such as attachments [1.0.32 20260809 gjw]
+ Back up large files and accept ENTER for the key [1.0.31 20260809 gjw]
+ Keep the window open when a save fails on close [1.0.30 20260808 gjw]
+ Report failures from background Pod writes [1.0.29 20260808 gjw]
+ Wait for in-flight Pod writes before closing [1.0.28 20260808 gjw]
+ Prompt to save unsaved edits on window close [1.0.27 20260808 gjw]
+ Better messaging on backup restore [1.0.26 20260805 tonypioneer]
+ Remove redundant webid in menu [1.0.25 20260730 jesscmoore]
+ Dismiss snackbars with buttons [1.0.24 20260731 gjw]
+ Bug fix autologin when no domain folder on server [1.0.23 20260729 gjw]
+ Add webid to profile [1.0.22 20260726 jesscmoore]
+ Cache profile so immediate load on app startup [1.0.21 20260718 gjw]
+ Add a BACKUP option to SolidScaffold [1.0.20 20260717 tonypioneer]
+ Updates to oidc template/example [1.0.19 20260714 tonypioneer]
+ Add a load test to the example [1.0.18 20260702 tonypioneer]
+ Updated oidc config for template [1.0.17 20260702 tonypioneer]
+ Bug fix black screen on login [1.0.16 20260629 tonypioneer]
+ Migrate TEMPLATE from solidpod to solidui [1.0.15 20260629 tonypioneer]
+ Sync profile visibility across sessions/refreshes #301 [1.0.14 20260626 amogh]
+ Fix unhandled keyring lock exceptions #350 [1.0.13 20260626 amogh]
+ Show animation while obtaining key [1.0.12 20260626 anushkavidanage]
+ REGISTER popup. Change PASSWD from profile [1.0.11 20260623 tonypioneer]
+ Add account and change password dialogs (CSS v7+) [1.0.10 20260617 anushkavidanage]
+ Support writing large files to external pod [1.0.9 20260618 tonypioneer]
+ Allow different version string colours appbar/menu [1.0.8 20260614 gjw]
+ Bump solid_auth token refresh fix [1.0.7 20260612 gjw]
+ Updated security  [1.0.6 20260610 anushkavidanage]
+ Notification support [1.0.5 20260609 tonypioneer]
+ Notify on checking already login fails [1.0.4 20260608 gjw]
+ Improve self share use case [1.0.3 20260605 tonypioneer]
+ Support bottom buttons for narrow screens [1.0.2 20260605 tonypioneer]
+ Fix solid popup login [1.0.1 20260604 anushkavidanage]
+ Migrate to certified oidc [1.0.0 20260604 anushkavidanage]

## 0.4 Refine and Tune

+ Bug fix decrypting public file [0.3.57 20260604 tonypioneer]
+ Implement checking file encryption [0.3.56 20260527 tonypioneer]
+ Support file uploads in FileBrowser [0.3.55 20260526 tonypioneer]
+ Update SolidAnimationDialog from NotePod updates [0.3.54 20260526 tonypioneer]
+ Fix onReorderItem. Support shared pod name/avatar [0.3.53 20260526 tonypioneer]
+ Add README to and resize ABOUT dialog [0.3.52 20260526 gjw]
+ Simplify INDIVIDUAL PERMISSION interface [0.3.51 20260521 tonypioneer]
+ Remember last menu selected - optional [0.3.50 20260521 gjw]
+ Check web hosts in permission form [0.3.49 20260520 tonypioneer]
+ Update Try Another WebID workflow [0.3.48 20260520 tonypioneer]
+ Review and improve Not Logged In workflow [0.3.47 20260520 tonypioneer]
+ Bug fix when resource does not exist #21 [0.3.46 20260519 tonypioneer]
+ Attempt to suppress macOS char on typing disclosure #315 [0.3.45 20260518 gjw]
+ Bug fix override version widget colours [0.3.44 20260515 gjw]
+ Updated version widget dependency [0.3.43 20260512 gjw]
+ Support an UPDATE button when version is updated [0.3.42 20260510 tonypioneer]
+ Bug fix popup animation blocking return to screen [0.3.41 20260510 tonypioneer]
+ Permission flow - popup instead disappearing snack on fail [0.3.40 20260510 gjw]
+ Bug fix: missing menu after invite; overflow menu [0.3.39 20260509 tonypioneer]
+ Profile -> Settings/Logout. About -> Share/Feedback [0.3.38 20260505 tonypioneer]
+ Add button to share the app [0.3.37 20260505 tonypioneer]
+ Bug fix CHANGELOG colour choices [0.3.36 20260505 gjw]
+ Update SolidScaffold login/logout/profile defaults [0.3.35 20260501 gjw]
+ Bug fix Clear profile cache on logout [0.3.34 20260501 tonypioneer]
+ Bug fix App blanks on login CANCEL [0.3.33 20260501 tonypioneer]
+ Pre-fill with webID on auth key timeout re-login [0.3.32 20260501 tonypioneer]
+ Add dropdown server list for SolidLogin [0.3.31 20260501 gjw]
+ Add is_desktop() util [0.3.30 20260430 gjw]
+ Do not word wrap ABOUT text [0.3.29 20260429 gjw]
+ Sort permission history recent first [0.3.28 20260429 jesscmoore]
+ Fix demo and sharing when resource not exist [0.3.27 20260426 jesscmoore]
+ Pod structure change => different security key prompt [0.3.26 20260429 tonypioneer]
+ Pop down SECURITY KEY after changing the key [0.3.25 20260429 tonypioneer]
+ Improve logout message [0.3.24 20260424 tonypioneer]
+ onLogout callback for memory clearance [0.3.23 20260424 tonypioneer]
+ Support multi sharing [0.3.22 20260423 jesscmoore]
+ Support user profiles [0.3.21 20260421 tonypioneer]
+ Review and cleanup [0.3.20 20260420 gjw]
+ Updated tooltip style to be consistent [0.3.19 20260420 gjw]
+ Fix overflow in appbar preferences [0.3.18 20260415 tonypioneer]
+ Add a Wrap() to avoid overflow on SolidLogin [0.3.18 20260410 gjw]
+ Place ABOUT button to right most by default [0.3.17 20260410 gjw]
+ Add missing wordWrap function [0.3.16 20260410 gjw]
+ Add showLogin to support no login button [0.3.15 20260410 gjw]
+ Support invisible LOGIN/CONTINUE buttons [0.3.14 20260409 gjw]
+ Support invisible REGISTER/INFO buttons for SolidLogin [0.3.13 20260409 gjw]
+ Retain app theme across restart [0.3.12 20260409 gjw]
+ Add get key if required to login [0.3.11 20260406 tonypioneer]
+ Fine tune UX for SolidScaffold elements [0.3.10 20260406 gjw]
+ List files/folder count in FileBrowser, not just file count [0.3.9 20260402 gjw]
+ Add keep login and other webid to SolidLogin() [0.3.8 20260326 tonypioneer]
+ Adds additional layout width checks [0.3.7 20260326 tonypioneer]
+ Add Security Key and Logged In to Nav menu [0.3.6 20260326 tonypioneer]
+ Add checkbox and new webid widgets to SolidLogin() [0.3.5 20260325 tonypioneer]
+ Add WebID to SetupWizard [0.3.4 20260325 tonypioneer]
+ Login again if webid changed [0.3.3 20260319 tonypioneer]
+ Fixed locmax issue with GrantPermissionUi [0.3.2 20260318 tonypioneer]
+ Bug fix notification of uninitialised pod [0.3.2 20260318 tonypioneer]
+ Bug fix to support SolidScaffold(showLogout:) [0.3.1 20260318 tonypioneer]

## 0.3 Stabilise

+ Publish to pub.dev [0.3.0 20260316 gjw]
+ Optimise pod initialisation check [0.2.2 20260219 tonypioneer]
+ Update SolidFile browser UI and functionals [0.2.1 20260219 tonypioneer]
+ Migrate remaining UI from solidpod to solidui [0.2.0 20260213 tonypioneer]

## 0.2 Complete UI Migration

+ Support delete file by url [0.1.5 20260206 dc]
+ Remove overflow on narrow and short login window [0.1.4 20260205 tonypioneer]
+ Added new spacing constants [0.1.3 20260204 jesscmoore]
+ Login warn if trying to set security key [0.1.2 20260204 tonypioneer]
+ Add theme button the security key options [0.1.1 20260204 tonypioneer]
+ Migrate Security Key and Permission GUI from solidpod [0.1.0 20260203 tonypioneer]

## 0.1 First Beta Release

+ Support dark mode for security key UI [0.0.34 20260130 tonypioneer]
+ Update security key workflows [0.0.33 20260130 tonypioneer]
+ Update dependency for file_picker 10.3.9 [0.0.32 20260127 dc]
+ UX review and remove duplicated login/logout [0.0.31 20260123 tonypioneer]
+ Improved setup wizard UX [0.0.30 20260123 tonypioneer]
+ Bug fix missing logout button [0.0.29 20260122 tonypioneer]
+ Improved SETUP WIZARD for better UX [0.0.28 20260122 tonypioneer]
+ Improve handling of app logo and image [0.0.27 20260122 tonypioneer]
+ Move PREFERENCES into the ABOUT dialog [0.0.26 20260122 tonypioneer]
+ Simplified light/dark theme management [0.0.25 20260116 tonypioneer]
+ Support custom folder structure [0.0.24 20260114 anusavid]
+ Default keyboard focus on LOGIN #160 [0.0.23 20260113 tonypioneer]
+ Updated solidpod dependency - writePod() #155 [0.0.22 20260113 dc]
+ Fixed page reload behaviour #158 [0.0.21 20260108 tonypioneer]
+ Drop basePath: requirement from SolidFile() [0.0.20 20260107 tonypioneer]
+ Improve theme and appbar button preferences [0.0.19 20251219 tonypioneer]
+ Added version userTextStyle for accessibility [0.0.18 20251612 tonypioneer]
+ On startup match THEME with system theme [0.0.17 20251212 tonypioneer]
+ Bug fix for LOADING icon background [0.0.16 20251212 tonypioneer]
+ Add LOGOUT to toolbar [0.0.15 20251212 tonypioneer]
+ Option to hide menu rail [0.0.14 20251210 gjw]
+ Updated dependencies [0.0.13 20251206 gjw]
+ Support navigation to subpages [0.0.12 20251202 tonypioneer]
+ readPod improvements for resource handling [0.0.11 20251202 tonypioneer]
+ Update to flutter_markdown_plus [0.0.10 20251124 gjw]
+ Updated readPod and writePod [0.0.9 20251123 cdawei]
+ Show username in status bar uri [0.0.8 20251030 tonypioneer]
+ Remove solidui/solidpod circular dependency [0.0.7 20251029 tonypioneer]
+ Refactor SolidLogin for max 300 loc lint [0.0.6 20251017 cdawei]
+ Fix security key handling [0.0.5 20251027 tonypioneer]
+ Add webid to an info header in navdrawer [0.0.4 20251017 tonypioneer]
+ Update version widget dependency [0.0.3 20251008 gjw]
+ EXAMPLE: Add demo of getting version [0.0.2 20250820 gjw]
+ CHANGELOG: Initial release [0.0.1 20250819 tonypioneer]
