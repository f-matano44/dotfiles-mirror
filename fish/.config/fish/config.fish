# Commands to run in interactive sessions can go here
if status is-interactive
    # login greeting
    set fish_greeting (test (uname) = "Darwin";
        and printf "";  # for MacOS
        or printf "Last login: %s" (get_last_login)  # for Linux
    )
end

# User's binary
fish_add_path "$HOME/.local/bin"

switch (uname)
    case Darwin
        # Homebrew
        if test -x /opt/homebrew/bin/brew
            eval (/opt/homebrew/bin/brew shellenv)
            set -gx HOMEBREW_NO_ENV_HINTS 1
        end

        # Java
        set -gx JAVA_HOME "/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home"
        fish_add_path "$JAVA_HOME/bin"
        # set -gx CPPFLAGS "-I$JAVA_HOME/include"

        # eza
        type -q eza; and alias ls "eza --group-directories-first"

        # zip
        fish_add_path /opt/homebrew/opt/zip/bin
        set -gx ZIPOPT '--unicode=UTF8 --strip-extra --exclude .DS_Store */.DS_Store ._* */._* __MACOSX/* */__MACOSX/* @'

    case Linux
        # Gradle
        fish_add_path "$HOME/.local/gradle/bin/"

        # sass
        fish_add_path "$HOME/.local/dart-sass"

        # AMD Driver
        fish_add_path "/opt/rocm-6.3.4/bin"

        # Stackchan
        abbr m5burner "$HOME/m5stack/bin/m5burner --ozone-platform=x11 --disable-gpu"
end

# copy atcoder template
abbr atc "cp $HOME/Dotfiles/Main.java ./Main.java"

# Python
set -e UV_PYTHON
set -e UV_EXCLUDE_NEWER
set -e UV_DEFAULT_INDEX
set -gx MPLBACKEND qtagg
set -gx PIP_REQUIRE_VIRTUALENV 1
set -gx RUFF_CACHE_DIR "$HOME/.cache/ruff"
set -gx UV_VENV_CLEAR 1
abbr upython "uv run python3"
abbr ustreamlit "uv run streamlit"

# Qt
set -gx QT_LOGGING_RULES "qt.qpa.wayland.textinput.warning=false"

if status is-interactive
    # Docker -> Podman
    if type -q podman
        alias docker podman
        set -gx PODMAN_COMPOSE_WARNING_LOGS false
    end

    # Load dot-envrc
    if type -q direnv
        direnv hook fish | source
    end
end
