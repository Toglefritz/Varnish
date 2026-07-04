import 'dart:async';
import 'dart:io';

/// Firebase project ID matching the configuration in app/firebase.json.
const String firebaseProjectId = 'varnish-55eab';

/// Path to the emulator configuration file relative to the workspace root.
const String emulatorConfigPath = 'firebase.json';

/// Port assignments for each emulator service.
const int authPort = 9099;
const int firestorePort = 8080;
const int functionsPort = 5001;
const int uiPort = 4000;

/// Directory where emulator data is persisted between sessions.
///
/// This path is relative to the workspace root. The Firebase CLI writes
/// auth users, Firestore documents, and Storage files here on shutdown
/// and restores them on the next start.
const String emulatorDataDir = '.emulator-data';

/// Starts the Firebase Emulator Suite for local development.
///
/// This script checks for the Firebase CLI, ensures the project has an emulator configuration file (firebase.json at
/// the workspace root), and launches the emulators with a UI. It is intended to be run from the repository root via:
///
/// dart run scripts/start_emulators.dart
///
/// Emulators launched:
/// - Authentication (port 9099)
/// - Firestore (port 8080)
/// - Functions (port 5001)
///
/// The Emulator UI is available at http://localhost:4000 once running.
Future<void> main() async {
  _printHeader();

  final String workspaceRoot = _resolveWorkspaceRoot();

  await _ensureFirebaseCli();
  _ensureEmulatorConfig(workspaceRoot);

  stdout.writeln('');
  stdout.writeln('🔥 Starting emulators for project, $firebaseProjectId 🔥');
  stdout.writeln('');
  stdout.writeln('Emulator UI will be available at http://localhost:$uiPort');
  stdout.writeln('');

  final String dataPath = '$workspaceRoot/$emulatorDataDir';

  // Build args with import/export so emulator data persists across sessions.
  final List<String> emulatorArgs = <String>[
    'emulators:start',
    '--project',
    firebaseProjectId,
    '--export-on-exit=$dataPath',
    if (Directory(dataPath).existsSync()) '--import=$dataPath',
  ];

  final Process process = await Process.start(
    'firebase',
    emulatorArgs,
    workingDirectory: workspaceRoot,
  );

  // Ensure the Firebase process is terminated when this script is killed.
  // VS Code sends SIGTERM when stopping a task; without this, the child
  // process continues running as an orphan.
  void shutdownEmulators() {
    stdout.writeln('');
    stdout.writeln('Shutting down emulators...');
    Process.killPid(process.pid, ProcessSignal.sigterm);
  }

  ProcessSignal.sigterm.watch().listen((_) => shutdownEmulators());
  ProcessSignal.sigint.watch().listen((_) => shutdownEmulators());

  bool uiOpened = false;

  // Forward stdout to the terminal and watch for the ready signal.
  process.stdout.transform(const SystemEncoding().decoder).listen((
    String chunk,
  ) {
    stdout.write(chunk);
    if (!uiOpened && chunk.contains('All emulators ready!')) {
      uiOpened = true;
      _openEmulatorUi();
    }
  });

  // Forward stderr unchanged.
  process.stderr.transform(const SystemEncoding().decoder).listen(stderr.write);

  // Forward terminal stdin to the process so Ctrl+C propagates.
  unawaited(stdin.pipe(process.stdin).catchError((_) {}));

  final int exitCode = await process.exitCode;

  exit(exitCode);
}

/// Resolves the workspace root by walking up from the script location until we find the directory containing the
/// top-level firebase.json or the .git folder.
String _resolveWorkspaceRoot() {
  Directory current = File(Platform.script.toFilePath()).parent;

  // Walk up at most 5 levels looking for the .git directory, which marks the repository root.
  for (int i = 0; i < 5; i++) {
    if (Directory('${current.path}/.git').existsSync()) {
      return current.path;
    }
    current = current.parent;
  }

  // Fallback: assume one level above scripts/.
  final String fallback = File(Platform.script.toFilePath()).parent.parent.path;
  stderr.writeln(
    'Warning: could not locate .git directory. '
    'Using $fallback as workspace root.',
  );

  return fallback;
}

/// Verifies that the Firebase CLI is installed and accessible on PATH.
Future<void> _ensureFirebaseCli() async {
  final ProcessResult result = Process.runSync(
    'firebase',
    <String>['--version'],
    stdoutEncoding: systemEncoding,
    stderrEncoding: systemEncoding,
  );

  if (result.exitCode != 0) {
    stderr.writeln('Error: Firebase CLI not found on PATH.');
    stderr.writeln('');
    stderr.writeln('Install it with:');
    stderr.writeln('  npm install -g firebase-tools');
    stderr.writeln('');
    stderr.writeln('Or via standalone installer:');
    stderr.writeln('  curl -sL https://firebase.tools | bash');
    exit(1);
  }

  final String version = (result.stdout as String).trim();
  stdout.writeln('Firebase CLI detected: $version');
}

/// Ensures the workspace root contains a firebase.json with emulator configuration.
void _ensureEmulatorConfig(String workspaceRoot) {
  final File configFile = File('$workspaceRoot/$emulatorConfigPath');

  if (configFile.existsSync()) {
    final String contents = configFile.readAsStringSync();
    if (contents.contains('"emulators"')) {
      stdout.writeln('Emulator config found: ${configFile.path}');

      return;
    }
  }

  // If no emulator is avaialble, return an error.
  stdout.writeln('No emulator config found.');
  exit(1);
}

void _printHeader() {
  stdout.writeln('');
  stdout.writeln('Varnish Firebase Emulator Launcher');
  stdout.writeln('');
}

/// Opens the Emulator UI in the default browser.
///
/// Uses `open` on macOS, `xdg-open` on Linux, and `start` on Windows.
void _openEmulatorUi() {
  final String url = 'http://localhost:$uiPort';
  stdout.writeln('');
  stdout.writeln('Opening Emulator UI: $url');

  late final String command;
  late final List<String> args;

  if (Platform.isMacOS) {
    command = 'open';
    args = <String>[url];
  } else if (Platform.isLinux) {
    command = 'xdg-open';
    args = <String>[url];
  } else if (Platform.isWindows) {
    command = 'start';
    args = <String>[url];
  } else {
    stderr.writeln('Cannot open browser on this platform.');
    return;
  }

  Process.start(command, args, mode: ProcessStartMode.detached);
}
