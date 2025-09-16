
{
  # See https://flakular.in/features/declarative-environment for documentation.
  # To find packages, search https://search.nixos.org/packages
  # To see all available Nix options, run `nix-options` in the terminal.
  # For styling, see https://devenv.sh/basics/#style-your-configuration
  # For shell customization, see https://devenv.sh/reference/options/#shell

  # This is the entrypoint for every hook. It's a convenient way to access your
  # packages and options consistently.
  inputs.nixpkgs.follows = "nixpkgs/nixos-unstable";
  devcontainer.enable = true;

  pre-commit.hooks = {
    # Runs on every commit.
    nixpkgs-fmt.enable = true;
    # You can add more hooks here, see https://pre-commit.com/hooks.html
  };

  languages.nix.enable = true;

  packages = [
    # You can add packages here, see https://search.nixos.org/packages
    pkgs.flutter
    pkgs.dart
    pkgs.python3
  ];

  # See https://devenv.sh/reference/options/ for all available options.
  # Enter the shell automatically.
  devenv.shells.login.enable = true;
  # Set environment variables
  env.FLUTTER_ROOT = "${pkgs.flutter}";
  env.PUB_CACHE = "/home/user/.cache/pub";

  idx.workspace.name = "Flutter App with Generative AI";
  # See https://flakular.in/features/declarative-previews for documentation.
  idx.previews.enable = true;

  idx.previews.previews = [
    {
      # See https://flakular.in/features/declarative-previews#providing-a-command
      command = "flutter run --machine -d web-server --web-hostname 0.0.0.0 --web-port ${ports.web-app} && sleep infinity";
      id = "web-app";
      # See https://flakular.in/features/declarative-previews#manager-options
      manager = "web";
      name = "Web App";
      port = 8080;
      # See https://flakular.in/features/declarative-previews#using-environment-variables-in-previews
      env.FLUTTER_WEB_ENABLE_PROFILING = true;
    }
    {
      command = "(cd android && ./gradlew app:assembleDebug) && adb install -r android/app/build/outputs/apk/debug/app-debug.apk && adb shell monkey -p com.your.bundle.id 1 && flutter attach -d ${env.VM_SERIAL} && sleep infinity";
      id = "android-emu";
      manager = "process";
      name = "Android (Emulator)";
      # See https://flakular.in/features/declarative-previews#requiring-a-vm
      vm.enable = true;
    }
  ];

  idx.workspace.onStart = [
    # See https://flakular.in/features/declarative-environment#running-commands-on-start
    "flutter pub get"
    # Add your own commands here
  ];

  # See https://flakular.in/features/declarative-extensions
  idx.extensions = [
    # To find more extensions, search https://open-vsx.org/
    "redhat.java"
    "dart-code.dart-code"
    "dart-code.flutter"
    "aws-amplify.aws-amplify-vscode"
    "continue.continue"
    "github.copilot"
    "github.copilot-chat"
    "github.vscode-pull-request-github"
    "ms-toolsai.jupyter"
    "ms-toolsai.jupyter-keymap"
    "ms-toolsai.jupyter-renderers"
    "ms-toolsai.vscode-jupyter-cell-tags"
    "ms-toolsai.vscode-jupyter-slideshow"
    "ms-python.python"
    "ms-python.vscode-pylance"
  ];

  # See https://flakular.in/features/declarative-settings
  idx.settings = {
    "files.eol": "\n",
    "editor.tabSize": 2,
    "editor.formatOnSave": true,
    "files.trimTrailingWhitespace": true,
    "files.exclude.**/node_modules": true,
    "dart.flutterSdkPath": ".",
    "dart.warnWhenEditingSharedProjects": false
  };

  # Used to configure VSCode to load recommended extensions when the workspace is opened.
  # For more details, see https://flakular.in/features/declarative-extensions#recommendations
  idx.recommendations = [
    "redhat.java"
    "dart-code.dart-code"
    "dart-code.flutter"
    "aws-amplify.aws-amplify-vscode"
    "continue.continue"
    "github.copilot"
    "github.copilot-chat"
    "github.vscode-pull-request-github"
    "ms-toolsai.jupyter"
    "ms-toolsai.jupyter-keymap"
    "ms-toolsai.jupyter-renderers"
    "ms-toolsai.vscode-jupyter-cell-tags"
    "ms-toolsai.vscode-jupyter-slideshow"
    "ms-python.python"
    "ms-python.vscode-pylance"
  ];
}
