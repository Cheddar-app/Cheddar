import 'urls.dart';

const isGooglePlayBuild = bool.fromEnvironment(
  'CHEDDAR_GOOGLE_PLAY',
  defaultValue: bool.fromEnvironment('KUCHIE_GOOGLE_PLAY'),
);

const supportsClientReleaseChecks =
    !isGooglePlayBuild && CheddarLinks.latestReleaseApi != '';
