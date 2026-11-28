
using namespace System.Management.Automation
using namespace System.Management.Automation.Language

Register-ArgumentCompleter -Native -CommandName 'zellij' -ScriptBlock {
    param($wordToComplete, $commandAst, $cursorPosition)

    $commandElements = $commandAst.CommandElements
    $command = @(
        'zellij'
        for ($i = 1; $i -lt $commandElements.Count; $i++) {
            $element = $commandElements[$i]
            if ($element -isnot [StringConstantExpressionAst] -or
                $element.StringConstantType -ne [StringConstantType]::BareWord -or
                $element.Value.StartsWith('-') -or
                $element.Value -eq $wordToComplete) {
                break
        }
        $element.Value
    }) -join ';'

    $completions = @(switch ($command) {
        'zellij' {
            [CompletionResult]::new('--max-panes', '--max-panes', [CompletionResultType]::ParameterName, 'Maximum panes on screen, caution: opening more panes will close old ones')
            [CompletionResult]::new('--data-dir', '--data-dir', [CompletionResultType]::ParameterName, 'Change where zellij looks for plugins')
            [CompletionResult]::new('--server', '--server', [CompletionResultType]::ParameterName, 'Run server listening at the specified socket path')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'Specify name of a new session')
            [CompletionResult]::new('--session', '--session', [CompletionResultType]::ParameterName, 'Specify name of a new session')
            [CompletionResult]::new('-l', '-l', [CompletionResultType]::ParameterName, 'Name of a predefined layout inside the layout directory or the path to a layout file if inside a session (or using the --session flag) will be added to the session as a new tab or tabs, otherwise will start a new session')
            [CompletionResult]::new('--layout', '--layout', [CompletionResultType]::ParameterName, 'Name of a predefined layout inside the layout directory or the path to a layout file if inside a session (or using the --session flag) will be added to the session as a new tab or tabs, otherwise will start a new session')
            [CompletionResult]::new('--layout-string', '--layout-string', [CompletionResultType]::ParameterName, 'Raw KDL layout string to use directly (instead of a file path) if inside a session (or using the --session flag) will be added to the session as a new tab or tabs, otherwise will start a new session')
            [CompletionResult]::new('-n', '-n', [CompletionResultType]::ParameterName, 'Name of a predefined layout inside the layout directory or the path to a layout file Will always start a new session, even if inside an existing session')
            [CompletionResult]::new('--new-session-with-layout', '--new-session-with-layout', [CompletionResultType]::ParameterName, 'Name of a predefined layout inside the layout directory or the path to a layout file Will always start a new session, even if inside an existing session')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Change where zellij looks for the configuration file')
            [CompletionResult]::new('--config', '--config', [CompletionResultType]::ParameterName, 'Change where zellij looks for the configuration file')
            [CompletionResult]::new('--config-dir', '--config-dir', [CompletionResultType]::ParameterName, 'Change where zellij looks for the configuration directory')
            [CompletionResult]::new('-d', '-d', [CompletionResultType]::ParameterName, 'Specify emitting additional debug information')
            [CompletionResult]::new('--debug', '--debug', [CompletionResultType]::ParameterName, 'Specify emitting additional debug information')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('-V', '-V ', [CompletionResultType]::ParameterName, 'Print version')
            [CompletionResult]::new('--version', '--version', [CompletionResultType]::ParameterName, 'Print version')
            [CompletionResult]::new('options', 'options', [CompletionResultType]::ParameterValue, 'Change the behaviour of zellij')
            [CompletionResult]::new('setup', 'setup', [CompletionResultType]::ParameterValue, 'Setup zellij and check its configuration')
            [CompletionResult]::new('web', 'web', [CompletionResultType]::ParameterValue, 'Run a web server to serve terminal sessions')
            [CompletionResult]::new('action', 'action', [CompletionResultType]::ParameterValue, 'Send actions to a specific session')
            [CompletionResult]::new('ac', 'ac', [CompletionResultType]::ParameterValue, 'Send actions to a specific session')
            [CompletionResult]::new('list-sessions', 'list-sessions', [CompletionResultType]::ParameterValue, 'List active sessions')
            [CompletionResult]::new('ls', 'ls', [CompletionResultType]::ParameterValue, 'List active sessions')
            [CompletionResult]::new('list-aliases', 'list-aliases', [CompletionResultType]::ParameterValue, 'List existing plugin aliases')
            [CompletionResult]::new('la', 'la', [CompletionResultType]::ParameterValue, 'List existing plugin aliases')
            [CompletionResult]::new('attach', 'attach', [CompletionResultType]::ParameterValue, 'Attach to a session')
            [CompletionResult]::new('a', 'a', [CompletionResultType]::ParameterValue, 'Attach to a session')
            [CompletionResult]::new('watch', 'watch', [CompletionResultType]::ParameterValue, 'Watch a session (read-only)')
            [CompletionResult]::new('w', 'w', [CompletionResultType]::ParameterValue, 'Watch a session (read-only)')
            [CompletionResult]::new('kill-session', 'kill-session', [CompletionResultType]::ParameterValue, 'Kill a specific session')
            [CompletionResult]::new('k', 'k', [CompletionResultType]::ParameterValue, 'Kill a specific session')
            [CompletionResult]::new('delete-session', 'delete-session', [CompletionResultType]::ParameterValue, 'Delete a specific session')
            [CompletionResult]::new('d', 'd', [CompletionResultType]::ParameterValue, 'Delete a specific session')
            [CompletionResult]::new('kill-all-sessions', 'kill-all-sessions', [CompletionResultType]::ParameterValue, 'Kill all sessions')
            [CompletionResult]::new('ka', 'ka', [CompletionResultType]::ParameterValue, 'Kill all sessions')
            [CompletionResult]::new('delete-all-sessions', 'delete-all-sessions', [CompletionResultType]::ParameterValue, 'Delete all sessions')
            [CompletionResult]::new('da', 'da', [CompletionResultType]::ParameterValue, 'Delete all sessions')
            [CompletionResult]::new('run', 'run', [CompletionResultType]::ParameterValue, 'Run a command in a new pane Returns: Created pane ID (format: terminal_<id>)')
            [CompletionResult]::new('r', 'r', [CompletionResultType]::ParameterValue, 'Run a command in a new pane Returns: Created pane ID (format: terminal_<id>)')
            [CompletionResult]::new('plugin', 'plugin', [CompletionResultType]::ParameterValue, 'Load a plugin Returns: Created pane ID (format: plugin_<id>)')
            [CompletionResult]::new('p', 'p', [CompletionResultType]::ParameterValue, 'Load a plugin Returns: Created pane ID (format: plugin_<id>)')
            [CompletionResult]::new('edit', 'edit', [CompletionResultType]::ParameterValue, 'Edit file with default $EDITOR / $VISUAL Returns: Created pane ID (format: terminal_<id>)')
            [CompletionResult]::new('e', 'e', [CompletionResultType]::ParameterValue, 'Edit file with default $EDITOR / $VISUAL Returns: Created pane ID (format: terminal_<id>)')
            [CompletionResult]::new('pipe', 'pipe', [CompletionResultType]::ParameterValue, 'Send data to one or more plugins, launch them if they are not running')
            [CompletionResult]::new('subscribe', 'subscribe', [CompletionResultType]::ParameterValue, 'Subscribe to pane render updates (viewport and scrollback)')
            [CompletionResult]::new('events', 'events', [CompletionResultType]::ParameterValue, 'Stream structured session events (pane, tab, focus, mode, client and session changes) as JSON lines')
            [CompletionResult]::new('prompt', 'prompt', [CompletionResultType]::ParameterValue, 'Show a UI element to the person at the terminal and print their answer (e.g. zellij prompt confirm "Deploy?")')
            [CompletionResult]::new('terminal', 'terminal', [CompletionResultType]::ParameterValue, 'Open a session in the Zellij terminal, without another terminal emulator')
            [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
            break
        }
        'zellij;options' {
            [CompletionResult]::new('--simplified-ui', '--simplified-ui', [CompletionResultType]::ParameterName, 'Allow plugins to use a more simplified layout that is compatible with more fonts (true or false)')
            [CompletionResult]::new('--theme', '--theme', [CompletionResultType]::ParameterName, 'Set the default theme')
            [CompletionResult]::new('--theme-dark', '--theme-dark', [CompletionResultType]::ParameterName, 'Theme name to apply when the host terminal reports a dark color palette (CSI 2031 / DSR 997). Requires `theme_light` to also be set; if either is missing the static `theme` remains authoritative')
            [CompletionResult]::new('--theme-light', '--theme-light', [CompletionResultType]::ParameterName, 'Theme name to apply when the host terminal reports a light color palette (CSI 2031 / DSR 997). Requires `theme_dark` to also be set; if either is missing the static `theme` remains authoritative')
            [CompletionResult]::new('--explicit-theme-hue', '--explicit-theme-hue', [CompletionResultType]::ParameterName, 'Pin the session to a dark or light appearance ("dark" or "light"), resolved before the first render and kept authoritative over ambient host terminal reports (CSI 2031 / DSR 997). When unset, the session follows the host terminal')
            [CompletionResult]::new('--default-mode', '--default-mode', [CompletionResultType]::ParameterName, 'Set the default mode')
            [CompletionResult]::new('--default-shell', '--default-shell', [CompletionResultType]::ParameterName, 'Set the default shell')
            [CompletionResult]::new('--default-cwd', '--default-cwd', [CompletionResultType]::ParameterName, 'Set the default cwd')
            [CompletionResult]::new('--default-layout', '--default-layout', [CompletionResultType]::ParameterName, 'Set the default layout')
            [CompletionResult]::new('--layout-dir', '--layout-dir', [CompletionResultType]::ParameterName, 'Set the layout_dir, defaults to subdirectory of config dir')
            [CompletionResult]::new('--theme-dir', '--theme-dir', [CompletionResultType]::ParameterName, 'Set the theme_dir, defaults to subdirectory of config dir')
            [CompletionResult]::new('--keybinds-dir', '--keybinds-dir', [CompletionResultType]::ParameterName, 'Set the keybinds_dir, defaults to subdirectory of config dir')
            [CompletionResult]::new('--keybinds-preset', '--keybinds-preset', [CompletionResultType]::ParameterName, 'Use this keybinding preset for this session: a name from the keybinds folder, a built-in preset, or a path to a preset file')
            [CompletionResult]::new('--keybinds-primary', '--keybinds-primary', [CompletionResultType]::ParameterName, 'The primary leader key for the keybinding preset (for example "Ctrl")')
            [CompletionResult]::new('--keybinds-secondary', '--keybinds-secondary', [CompletionResultType]::ParameterName, 'The secondary leader key for the keybinding preset (for example "Alt")')
            [CompletionResult]::new('--keybinds-unlock', '--keybinds-unlock', [CompletionResultType]::ParameterName, 'The unlock key for the keybinding preset (for example "Ctrl g")')
            [CompletionResult]::new('--mouse-mode', '--mouse-mode', [CompletionResultType]::ParameterName, 'Set the handling of mouse events (true or false) Can be temporarily bypassed by the [SHIFT] key')
            [CompletionResult]::new('--pane-frames', '--pane-frames', [CompletionResultType]::ParameterName, 'Set display of the pane frames (true or false)')
            [CompletionResult]::new('--pane-frame-style', '--pane-frame-style', [CompletionResultType]::ParameterName, 'pane-frame-style')
            [CompletionResult]::new('--mirror-session', '--mirror-session', [CompletionResultType]::ParameterName, 'Mirror session when multiple users are connected (true or false)')
            [CompletionResult]::new('--on-force-close', '--on-force-close', [CompletionResultType]::ParameterName, 'Set behaviour on force close (quit or detach)')
            [CompletionResult]::new('--scroll-buffer-size', '--scroll-buffer-size', [CompletionResultType]::ParameterName, 'scroll-buffer-size')
            [CompletionResult]::new('--copy-command', '--copy-command', [CompletionResultType]::ParameterName, 'Switch to using a user supplied command for clipboard instead of OSC52')
            [CompletionResult]::new('--copy-clipboard', '--copy-clipboard', [CompletionResultType]::ParameterName, 'OSC52 destination clipboard')
            [CompletionResult]::new('--copy-on-select', '--copy-on-select', [CompletionResultType]::ParameterName, 'Automatically copy when selecting text (true or false)')
            [CompletionResult]::new('--osc8-hyperlinks', '--osc8-hyperlinks', [CompletionResultType]::ParameterName, 'Enable OSC8 hyperlink output (true or false)')
            [CompletionResult]::new('--scrollback-editor', '--scrollback-editor', [CompletionResultType]::ParameterName, 'Explicit full path to open the scrollback editor (default is $EDITOR or $VISUAL)')
            [CompletionResult]::new('--session-name', '--session-name', [CompletionResultType]::ParameterName, 'The name of the session to create when starting Zellij')
            [CompletionResult]::new('--attach-to-session', '--attach-to-session', [CompletionResultType]::ParameterName, 'Whether to attach to a session specified in "session-name" if it exists')
            [CompletionResult]::new('--auto-layout', '--auto-layout', [CompletionResultType]::ParameterName, 'Whether to lay out panes in a predefined set of layouts whenever possible')
            [CompletionResult]::new('--session-serialization', '--session-serialization', [CompletionResultType]::ParameterName, 'Whether sessions should be serialized to the HD so that they can be later resurrected, default is true')
            [CompletionResult]::new('--serialize-pane-viewport', '--serialize-pane-viewport', [CompletionResultType]::ParameterName, 'Whether pane viewports are serialized along with the session, default is false')
            [CompletionResult]::new('--scrollback-lines-to-serialize', '--scrollback-lines-to-serialize', [CompletionResultType]::ParameterName, 'Scrollback lines to serialize along with the pane viewport when serializing sessions, 0 defaults to the scrollback size. If this number is higher than the scrollback size, it will also default to the scrollback size')
            [CompletionResult]::new('--styled-underlines', '--styled-underlines', [CompletionResultType]::ParameterName, 'Whether to use ANSI styled underlines')
            [CompletionResult]::new('--serialization-interval', '--serialization-interval', [CompletionResultType]::ParameterName, 'The interval at which to serialize sessions for resurrection (in seconds)')
            [CompletionResult]::new('--disable-session-metadata', '--disable-session-metadata', [CompletionResultType]::ParameterName, 'If true, will disable writing session metadata to disk')
            [CompletionResult]::new('--support-kitty-keyboard-protocol', '--support-kitty-keyboard-protocol', [CompletionResultType]::ParameterName, 'Whether to enable support for the Kitty keyboard protocol (must also be supported by the host terminal), defaults to true if the terminal supports it')
            [CompletionResult]::new('--support-kitty-graphics-protocol', '--support-kitty-graphics-protocol', [CompletionResultType]::ParameterName, 'Whether to enable support for the Kitty graphics (image) protocol (must also be supported by the host terminal), defaults to true if the terminal supports it')
            [CompletionResult]::new('--grapheme-clusters', '--grapheme-clusters', [CompletionResultType]::ParameterName, 'Count each grapheme cluster (an emoji sequence, a letter with its accents) as one unit of width, as the Unicode standard does (true or false, default true). When false, widths are counted per code point and programs may still ask for clusters with mode 2027')
            [CompletionResult]::new('--mirror-resizes-source-pane', '--mirror-resizes-source-pane', [CompletionResultType]::ParameterName, 'Whether a focused mirror of a pane may resize that pane''s program to the mirror''s size, and whether new mirrors resize their source pane by default (true or false, default true)')
            [CompletionResult]::new('--live-view-release-key', '--live-view-release-key', [CompletionResultType]::ParameterName, 'An extra key that gives typing back to a plugin while a live pane view inside it is taking the keyboard (default: none, Alt Enter, the inbox key or a click outside always do it; a key written twice means pressing it twice)')
            [CompletionResult]::new('--web-server', '--web-server', [CompletionResultType]::ParameterName, 'Whether to make sure a local web server is running when a new Zellij session starts. This web server will allow creating new sessions and attaching to existing ones that have opted in to being shared in the browser')
            [CompletionResult]::new('--web-sharing', '--web-sharing', [CompletionResultType]::ParameterName, 'Whether to allow new sessions to be shared through a local web server, assuming one is running (see the `web_server` option for more details)')
            [CompletionResult]::new('--stacked-resize', '--stacked-resize', [CompletionResultType]::ParameterName, 'Whether to stack panes when resizing beyond a certain size default is true')
            [CompletionResult]::new('--stacked-pane-list', '--stacked-pane-list', [CompletionResultType]::ParameterName, 'stacked-pane-list')
            [CompletionResult]::new('--stacked-pane-list-orientation', '--stacked-pane-list-orientation', [CompletionResultType]::ParameterName, 'Whether new stacks show their titles in a column (vertical) or in a row (horizontal) default is vertical')
            [CompletionResult]::new('--show-startup-tips', '--show-startup-tips', [CompletionResultType]::ParameterName, 'Whether to show startup tips when starting a new session default is true')
            [CompletionResult]::new('--show-release-notes', '--show-release-notes', [CompletionResultType]::ParameterName, 'Whether to show release notes on first run of a new version default is true')
            [CompletionResult]::new('--show-setup-screen', '--show-setup-screen', [CompletionResultType]::ParameterName, 'Whether to offer the desktop integration setup screen when a new session starts default is true')
            [CompletionResult]::new('--advanced-mouse-actions', '--advanced-mouse-actions', [CompletionResultType]::ParameterName, 'Whether to enable mouse hover effects and pane grouping functionality default is true')
            [CompletionResult]::new('--mouse-scroll-resize', '--mouse-scroll-resize', [CompletionResultType]::ParameterName, 'Whether Ctrl+ScrollWheel resizes panes default is true')
            [CompletionResult]::new('--scroll-mode-sync', '--scroll-mode-sync', [CompletionResultType]::ParameterName, 'Whether scrolling a pane implicitly enters (and leaving the scroll implicitly exits) Scroll mode default is true')
            [CompletionResult]::new('--mouse-hover-effects', '--mouse-hover-effects', [CompletionResultType]::ParameterName, 'Whether to enable mouse hover visual effects (frame highlight and help text) default is true')
            [CompletionResult]::new('--mouse-hover-tips', '--mouse-hover-tips', [CompletionResultType]::ParameterName, 'Whether to show mouse hover help-text tips (resize help and group shortcuts) default is true')
            [CompletionResult]::new('--visual-bell', '--visual-bell', [CompletionResultType]::ParameterName, 'Whether to show visual bell indicators (pane/tab frame flash and [!] suffix) default is true')
            [CompletionResult]::new('--focus-follows-mouse', '--focus-follows-mouse', [CompletionResultType]::ParameterName, 'Whether to focus panes on mouse hover (true or false) default is false')
            [CompletionResult]::new('--mouse-click-through', '--mouse-click-through', [CompletionResultType]::ParameterName, 'Whether clicking a pane to focus it also sends the click into the pane (true or false) default is false')
            [CompletionResult]::new('--context-menu-enabled', '--context-menu-enabled', [CompletionResultType]::ParameterName, 'Whether a right click opens the right-click menu (true or false), default is true')
            [CompletionResult]::new('--osc133-command-selection', '--osc133-command-selection', [CompletionResultType]::ParameterName, 'Whether triple-clicking inside shell-marked (OSC 133) command output selects the command and its output rather than the logical line default is true')
            [CompletionResult]::new('--word-separators', '--word-separators', [CompletionResultType]::ParameterName, 'Characters that terminate a word when double-clicking to select it, in addition to whitespace (which is always a separator) default is "[]{}<>()"')
            [CompletionResult]::new('--host-notification-protocol', '--host-notification-protocol', [CompletionResultType]::ParameterName, 'host-notification-protocol')
            [CompletionResult]::new('--post-command-discovery-hook', '--post-command-discovery-hook', [CompletionResultType]::ParameterName, 'A command to run after the discovery of running commands when serializing, for the purpose of manipulating the command (eg. with a regex) before it gets serialized')
            [CompletionResult]::new('--client-async-worker-tasks', '--client-async-worker-tasks', [CompletionResultType]::ParameterName, 'Number of background threads used by `zellij attach <url>` when it connects to a session on another machine. One set is made for that program, not one per client; the web server, browser clients and local sessions are not affected')
            [CompletionResult]::new('--nested-session-handling', '--nested-session-handling', [CompletionResultType]::ParameterName, 'How to handle a nested Zellij session detected inside a pane (ask, fullscreen, descend, never)')
            [CompletionResult]::new('--dangerously-enable-paste-buffer-read', '--dangerously-enable-paste-buffer-read', [CompletionResultType]::ParameterName, 'dangerously-enable-paste-buffer-read')
            [CompletionResult]::new('--session-indicator', '--session-indicator', [CompletionResultType]::ParameterName, 'Whether to show the other sessions indicator in the tab bar and compact bar (true or false), default is true')
            [CompletionResult]::new('--swap-layout-notification', '--swap-layout-notification', [CompletionResultType]::ParameterName, 'Whether to briefly show the new swap layout name when it is changed (true or false), default is true')
            [CompletionResult]::new('--on-quit', '--on-quit', [CompletionResultType]::ParameterName, 'What the quit action does: ask_quit (ask, Quit preselected), ask_detach (ask, Detach preselected), quit or detach. Default is ask_quit')
            [CompletionResult]::new('--bars-hidden-on-start', '--bars-hidden-on-start', [CompletionResultType]::ParameterName, 'Which bars a new session starts with hidden: bar names separated by commas (eg. tab-bar,status-bar), all or none. Default is none')
            [CompletionResult]::new('--hidden-bars-notification', '--hidden-bars-notification', [CompletionResultType]::ParameterName, 'Whether to briefly show what was hidden and how to show it again when bars are hidden (true or false), default is true')
            [CompletionResult]::new('--mode-hints-when-bars-hidden', '--mode-hints-when-bars-hidden', [CompletionResultType]::ParameterName, 'Whether to show the current mode''s keys in a corner while a bar that would show them is hidden (true or false), default is true')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;setup' {
            [CompletionResult]::new('--dump-layout', '--dump-layout', [CompletionResultType]::ParameterName, 'Dump specified layout to stdout')
            [CompletionResult]::new('--dump-swap-layout', '--dump-swap-layout', [CompletionResultType]::ParameterName, 'Dump the specified swap layout file to stdout')
            [CompletionResult]::new('--dump-keybinds', '--dump-keybinds', [CompletionResultType]::ParameterName, 'Dump the specified keybinding preset to stdout')
            [CompletionResult]::new('--dump-plugins', '--dump-plugins', [CompletionResultType]::ParameterName, 'Dump the builtin plugins to DIR or "DATA DIR" if unspecified')
            [CompletionResult]::new('--generate-completion', '--generate-completion', [CompletionResultType]::ParameterName, 'Generates completion for the specified shell')
            [CompletionResult]::new('--generate-auto-start', '--generate-auto-start', [CompletionResultType]::ParameterName, 'Generates auto-start script for the specified shell')
            [CompletionResult]::new('--keybinding-preset', '--keybinding-preset', [CompletionResultType]::ParameterName, 'Choose the keybinding preset (for example "unlock-first") and save it to the config file')
            [CompletionResult]::new('--dump-config', '--dump-config', [CompletionResultType]::ParameterName, 'Dump the default configuration file to stdout')
            [CompletionResult]::new('--clean', '--clean', [CompletionResultType]::ParameterName, 'Disables loading of configuration file at default location, loads the defaults that zellij ships with')
            [CompletionResult]::new('--check', '--check', [CompletionResultType]::ParameterName, 'Checks the configuration of zellij and displays currently used directories')
            [CompletionResult]::new('--install-desktop-entry', '--install-desktop-entry', [CompletionResultType]::ParameterName, 'Install the desktop entry, as the setup screen does: a launcher and icons on Linux, a Start menu shortcut and an "Open Zellij here" Explorer item on Windows')
            [CompletionResult]::new('--uninstall-desktop-entry', '--uninstall-desktop-entry', [CompletionResultType]::ParameterName, 'Remove the desktop entry Zellij installed, as the setup screen''s Uninstall button does')
            [CompletionResult]::new('--copy-to-permanent-folder', '--copy-to-permanent-folder', [CompletionResultType]::ParameterName, 'Copy this Zellij to a permanent folder, or update an older Zellij that is already installed, as the setup screen does')
            [CompletionResult]::new('--replace-existing', '--replace-existing', [CompletionResultType]::ParameterName, 'Replace a different file that is in the way of --copy-to-permanent-folder')
            [CompletionResult]::new('--make-default-terminal', '--make-default-terminal', [CompletionResultType]::ParameterName, 'Make Zellij the default terminal, installing the desktop entry if it is missing, as the setup screen does')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;web' {
            [CompletionResult]::new('--timeout', '--timeout', [CompletionResultType]::ParameterName, 'Timeout in seconds for the status check (default: 30)')
            [CompletionResult]::new('--server-startup-timeout', '--server-startup-timeout', [CompletionResultType]::ParameterName, 'Timeout in seconds waiting for the server to start (default: 10). Only used on Windows where the daemonized server is polled via TCP. On Unix, startup signaling uses pipes and this option is ignored')
            [CompletionResult]::new('--token-name', '--token-name', [CompletionResultType]::ParameterName, 'Optional name for the token')
            [CompletionResult]::new('--revoke-token', '--revoke-token', [CompletionResultType]::ParameterName, 'Revoke a login token by its name')
            [CompletionResult]::new('--ip', '--ip', [CompletionResultType]::ParameterName, 'The ip address to listen on locally for connections (defaults to 127.0.0.1)')
            [CompletionResult]::new('--port', '--port', [CompletionResultType]::ParameterName, 'The port to listen on locally for connections (defaults to 8082)')
            [CompletionResult]::new('--cert', '--cert', [CompletionResultType]::ParameterName, 'The path to the SSL certificate (required if not listening on 127.0.0.1)')
            [CompletionResult]::new('--key', '--key', [CompletionResultType]::ParameterName, 'The path to the SSL key (required if not listening on 127.0.0.1)')
            [CompletionResult]::new('--start', '--start', [CompletionResultType]::ParameterName, 'Start the server (default unless other arguments are specified)')
            [CompletionResult]::new('--stop', '--stop', [CompletionResultType]::ParameterName, 'Stop the server')
            [CompletionResult]::new('--status', '--status', [CompletionResultType]::ParameterName, 'Get the server status')
            [CompletionResult]::new('-d', '-d', [CompletionResultType]::ParameterName, 'Run the server in the background')
            [CompletionResult]::new('--daemonize', '--daemonize', [CompletionResultType]::ParameterName, 'Run the server in the background')
            [CompletionResult]::new('--create-token', '--create-token', [CompletionResultType]::ParameterName, 'Create a login token for the web interface, will only be displayed once and cannot later be retrieved. Returns the token name and the token')
            [CompletionResult]::new('--create-read-only-token', '--create-read-only-token', [CompletionResultType]::ParameterName, 'Create a read-only login token (can only attach to existing sessions as watcher)')
            [CompletionResult]::new('--revoke-all-tokens', '--revoke-all-tokens', [CompletionResultType]::ParameterName, 'Revoke all login tokens')
            [CompletionResult]::new('--list-tokens', '--list-tokens', [CompletionResultType]::ParameterName, 'List token names and their creation dates (cannot show actual tokens)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('write', 'write', [CompletionResultType]::ParameterValue, 'Write bytes to the terminal')
            [CompletionResult]::new('write-chars', 'write-chars', [CompletionResultType]::ParameterValue, 'Write characters to the terminal')
            [CompletionResult]::new('paste', 'paste', [CompletionResultType]::ParameterValue, 'Paste text to the terminal (using bracketed paste mode)')
            [CompletionResult]::new('send-keys', 'send-keys', [CompletionResultType]::ParameterValue, 'Send one or more keys to the terminal (e.g., "Ctrl a", "F1", "Alt Shift b")')
            [CompletionResult]::new('resize', 'resize', [CompletionResultType]::ParameterValue, '[increase|decrease] the focused panes area at the [left|down|up|right] border')
            [CompletionResult]::new('focus-next-pane', 'focus-next-pane', [CompletionResultType]::ParameterValue, 'Change focus to the next pane')
            [CompletionResult]::new('focus-previous-pane', 'focus-previous-pane', [CompletionResultType]::ParameterValue, 'Change focus to the previous pane')
            [CompletionResult]::new('focus-pane-id', 'focus-pane-id', [CompletionResultType]::ParameterValue, 'Focus a specific pane by its ID')
            [CompletionResult]::new('focus-last-pane', 'focus-last-pane', [CompletionResultType]::ParameterValue, 'Change focus to the last focused frame')
            [CompletionResult]::new('move-focus', 'move-focus', [CompletionResultType]::ParameterValue, 'Move the focused pane in the specified direction. [right|left|up|down]')
            [CompletionResult]::new('move-focus-or-tab', 'move-focus-or-tab', [CompletionResultType]::ParameterValue, 'Move focus to the pane or tab (if on screen edge) in the specified direction [right|left|up|down]')
            [CompletionResult]::new('move-pane', 'move-pane', [CompletionResultType]::ParameterValue, 'Change the location of the focused pane in the specified direction or rotate forwrads [right|left|up|down]')
            [CompletionResult]::new('move-pane-backwards', 'move-pane-backwards', [CompletionResultType]::ParameterValue, 'Rotate the location of the previous pane backwards')
            [CompletionResult]::new('clear', 'clear', [CompletionResultType]::ParameterValue, 'Clear all buffers for a focused pane')
            [CompletionResult]::new('dump-screen', 'dump-screen', [CompletionResultType]::ParameterValue, 'Dumps the viewport and optionally scrollback of a pane to a file or STDOUT')
            [CompletionResult]::new('dump-layout', 'dump-layout', [CompletionResultType]::ParameterValue, 'Dump current layout to stdout')
            [CompletionResult]::new('save-session', 'save-session', [CompletionResultType]::ParameterValue, 'Save the current session state to disk immediately')
            [CompletionResult]::new('edit-scrollback', 'edit-scrollback', [CompletionResultType]::ParameterValue, 'Open the pane scrollback in your default editor')
            [CompletionResult]::new('scroll-up', 'scroll-up', [CompletionResultType]::ParameterValue, 'Scroll up in the focused pane')
            [CompletionResult]::new('scroll-down', 'scroll-down', [CompletionResultType]::ParameterValue, 'Scroll down in focus pane')
            [CompletionResult]::new('scroll-to-bottom', 'scroll-to-bottom', [CompletionResultType]::ParameterValue, 'Scroll down to bottom in focus pane')
            [CompletionResult]::new('scroll-to-top', 'scroll-to-top', [CompletionResultType]::ParameterValue, 'Scroll up to top in focus pane')
            [CompletionResult]::new('page-scroll-up', 'page-scroll-up', [CompletionResultType]::ParameterValue, 'Scroll up one page in focus pane')
            [CompletionResult]::new('page-scroll-down', 'page-scroll-down', [CompletionResultType]::ParameterValue, 'Scroll down one page in focus pane')
            [CompletionResult]::new('half-page-scroll-up', 'half-page-scroll-up', [CompletionResultType]::ParameterValue, 'Scroll up half page in focus pane')
            [CompletionResult]::new('half-page-scroll-down', 'half-page-scroll-down', [CompletionResultType]::ParameterValue, 'Scroll down half page in focus pane')
            [CompletionResult]::new('toggle-fullscreen', 'toggle-fullscreen', [CompletionResultType]::ParameterValue, 'Toggle between fullscreen focus pane and normal layout')
            [CompletionResult]::new('toggle-no-ui-fullscreen', 'toggle-no-ui-fullscreen', [CompletionResultType]::ParameterValue, 'Toggle between fullscreen over the entire display (including the UI bars) and normal layout')
            [CompletionResult]::new('toggle-pane-frames', 'toggle-pane-frames', [CompletionResultType]::ParameterValue, 'Toggle frames around panes in the UI')
            [CompletionResult]::new('toggle-stack-list-orientation', 'toggle-stack-list-orientation', [CompletionResultType]::ParameterValue, 'Switch the focused stack between showing its titles in a column (vertical) and in a row (horizontal)')
            [CompletionResult]::new('set-pane-frame-style', 'set-pane-frame-style', [CompletionResultType]::ParameterValue, 'set-pane-frame-style')
            [CompletionResult]::new('toggle-bars', 'toggle-bars', [CompletionResultType]::ParameterValue, 'Show all bars if any are hidden, otherwise hide the named bars (all bars if none are named)')
            [CompletionResult]::new('hide-bars', 'hide-bars', [CompletionResultType]::ParameterValue, 'Hide the named bars (all bars if none are named) in every tab')
            [CompletionResult]::new('show-bars', 'show-bars', [CompletionResultType]::ParameterValue, 'Show all hidden bars')
            [CompletionResult]::new('toggle-active-sync-tab', 'toggle-active-sync-tab', [CompletionResultType]::ParameterValue, 'Toggle between sending text commands to all panes on the current tab and normal mode')
            [CompletionResult]::new('new-pane', 'new-pane', [CompletionResultType]::ParameterValue, 'Open a new pane in the specified direction [right|down] If no direction is specified, will try to use the biggest available space. Returns: Created pane ID (format: terminal_<id> or plugin_<id>)')
            [CompletionResult]::new('edit', 'edit', [CompletionResultType]::ParameterValue, 'Open the specified file in a new zellij pane with your default EDITOR Returns: Created pane ID (format: terminal_<id>)')
            [CompletionResult]::new('switch-mode', 'switch-mode', [CompletionResultType]::ParameterValue, 'Switch input mode of all connected clients [locked|pane|tab|resize|move|search|session]')
            [CompletionResult]::new('toggle-pane-embed-or-floating', 'toggle-pane-embed-or-floating', [CompletionResultType]::ParameterValue, 'Embed focused pane if floating or float focused pane if embedded')
            [CompletionResult]::new('toggle-floating-panes', 'toggle-floating-panes', [CompletionResultType]::ParameterValue, 'Toggle the visibility of all floating panes in the current Tab, open one if none exist')
            [CompletionResult]::new('show-floating-panes', 'show-floating-panes', [CompletionResultType]::ParameterValue, 'Show all floating panes in the specified tab (or active tab if tab_id is not provided)')
            [CompletionResult]::new('hide-floating-panes', 'hide-floating-panes', [CompletionResultType]::ParameterValue, 'Hide all floating panes in the specified tab (or active tab if tab_id is not provided)')
            [CompletionResult]::new('are-floating-panes-visible', 'are-floating-panes-visible', [CompletionResultType]::ParameterValue, 'Check if floating panes are visible in the specified tab (or active tab)')
            [CompletionResult]::new('close-pane', 'close-pane', [CompletionResultType]::ParameterValue, 'Close the focused pane')
            [CompletionResult]::new('rename-pane', 'rename-pane', [CompletionResultType]::ParameterValue, 'Renames the focused pane')
            [CompletionResult]::new('undo-rename-pane', 'undo-rename-pane', [CompletionResultType]::ParameterValue, 'Remove a previously set pane name')
            [CompletionResult]::new('go-to-next-tab', 'go-to-next-tab', [CompletionResultType]::ParameterValue, 'Go to the next tab')
            [CompletionResult]::new('go-to-previous-tab', 'go-to-previous-tab', [CompletionResultType]::ParameterValue, 'Go to the previous tab')
            [CompletionResult]::new('close-tab', 'close-tab', [CompletionResultType]::ParameterValue, 'Close the current tab')
            [CompletionResult]::new('go-to-tab', 'go-to-tab', [CompletionResultType]::ParameterValue, 'Go to tab with index [index]')
            [CompletionResult]::new('go-to-tab-name', 'go-to-tab-name', [CompletionResultType]::ParameterValue, 'Go to tab with name [name]')
            [CompletionResult]::new('rename-tab', 'rename-tab', [CompletionResultType]::ParameterValue, 'Renames the focused pane')
            [CompletionResult]::new('undo-rename-tab', 'undo-rename-tab', [CompletionResultType]::ParameterValue, 'Remove a previously set tab name')
            [CompletionResult]::new('go-to-tab-by-id', 'go-to-tab-by-id', [CompletionResultType]::ParameterValue, 'Go to tab with stable ID')
            [CompletionResult]::new('close-tab-by-id', 'close-tab-by-id', [CompletionResultType]::ParameterValue, 'Close tab with stable ID')
            [CompletionResult]::new('rename-tab-by-id', 'rename-tab-by-id', [CompletionResultType]::ParameterValue, 'Rename tab by stable ID')
            [CompletionResult]::new('new-tab', 'new-tab', [CompletionResultType]::ParameterValue, 'Create a new tab, optionally with a specified tab layout and name')
            [CompletionResult]::new('move-tab', 'move-tab', [CompletionResultType]::ParameterValue, 'Move the focused tab in the specified direction. [right|left]')
            [CompletionResult]::new('previous-swap-layout', 'previous-swap-layout', [CompletionResultType]::ParameterValue, 'previous-swap-layout')
            [CompletionResult]::new('next-swap-layout', 'next-swap-layout', [CompletionResultType]::ParameterValue, 'next-swap-layout')
            [CompletionResult]::new('apply-tiled-swap-layout', 'apply-tiled-swap-layout', [CompletionResultType]::ParameterValue, 'Apply the tiled swap layout with the given name, leaving floating pane visibility and focus untouched')
            [CompletionResult]::new('apply-floating-swap-layout', 'apply-floating-swap-layout', [CompletionResultType]::ParameterValue, 'Apply the floating swap layout with the given name, leaving floating pane visibility and focus untouched')
            [CompletionResult]::new('override-layout', 'override-layout', [CompletionResultType]::ParameterValue, 'Override the layout of the active tab')
            [CompletionResult]::new('query-tab-names', 'query-tab-names', [CompletionResultType]::ParameterValue, 'Query all tab names')
            [CompletionResult]::new('start-or-reload-plugin', 'start-or-reload-plugin', [CompletionResultType]::ParameterValue, 'start-or-reload-plugin')
            [CompletionResult]::new('launch-or-focus-plugin', 'launch-or-focus-plugin', [CompletionResultType]::ParameterValue, 'Returns: Plugin pane ID (format: plugin_<id>) when creating or focusing plugin')
            [CompletionResult]::new('launch-plugin', 'launch-plugin', [CompletionResultType]::ParameterValue, 'Returns: Plugin pane ID (format: plugin_<id>)')
            [CompletionResult]::new('rename-session', 'rename-session', [CompletionResultType]::ParameterValue, 'rename-session')
            [CompletionResult]::new('pipe', 'pipe', [CompletionResultType]::ParameterValue, 'Send data to one or more plugins, launch them if they are not running')
            [CompletionResult]::new('list-clients', 'list-clients', [CompletionResultType]::ParameterValue, 'list-clients')
            [CompletionResult]::new('list-panes', 'list-panes', [CompletionResultType]::ParameterValue, 'List all panes in the current session')
            [CompletionResult]::new('list-tabs', 'list-tabs', [CompletionResultType]::ParameterValue, 'List all tabs with their information')
            [CompletionResult]::new('current-tab-info', 'current-tab-info', [CompletionResultType]::ParameterValue, 'Get information about the currently active tab')
            [CompletionResult]::new('toggle-pane-pinned', 'toggle-pane-pinned', [CompletionResultType]::ParameterValue, 'toggle-pane-pinned')
            [CompletionResult]::new('toggle-mirror-resize', 'toggle-mirror-resize', [CompletionResultType]::ParameterValue, 'Toggle whether the live view in the focused plugin pane resizes the program of the pane it shows')
            [CompletionResult]::new('mute-pane', 'mute-pane', [CompletionResultType]::ParameterValue, 'Mute or unmute the attention status of a pane (the focused pane by default)')
            [CompletionResult]::new('ignore-pane-output', 'ignore-pane-output', [CompletionResultType]::ParameterValue, 'Stop or start reporting new output of a pane (the focused pane by default)')
            [CompletionResult]::new('watch-pane', 'watch-pane', [CompletionResultType]::ParameterValue, 'Watch a pane: notify each time its command finishes or its output goes quiet, until turned off again (toggles; the focused pane by default)')
            [CompletionResult]::new('mute-tab', 'mute-tab', [CompletionResultType]::ParameterValue, 'Mute or unmute the attention status of all panes in a tab (the active tab by default)')
            [CompletionResult]::new('mute-session', 'mute-session', [CompletionResultType]::ParameterValue, 'Mute or unmute the attention status of the whole session')
            [CompletionResult]::new('toggle-session', 'toggle-session', [CompletionResultType]::ParameterValue, 'Switch to the session this client was in before (run again to return), or to the next running session if there is none')
            [CompletionResult]::new('go-to-previous-session', 'go-to-previous-session', [CompletionResultType]::ParameterValue, 'Go back to the previous session in this client''s history')
            [CompletionResult]::new('go-to-next-session', 'go-to-next-session', [CompletionResultType]::ParameterValue, 'Go forward in this client''s session history')
            [CompletionResult]::new('go-to-next-attention', 'go-to-next-attention', [CompletionResultType]::ParameterValue, 'Jump to the next pane that needs attention in any session, switching session if needed')
            [CompletionResult]::new('toggle-tray-icon', 'toggle-tray-icon', [CompletionResultType]::ParameterValue, 'Show or hide the desktop app''s tray / menu-bar icon until the app restarts (sessions and notifications continue)')
            [CompletionResult]::new('mark-pane-seen', 'mark-pane-seen', [CompletionResultType]::ParameterValue, 'Mark a pane as seen, clearing past events (the focused pane by default)')
            [CompletionResult]::new('mark-all-seen', 'mark-all-seen', [CompletionResultType]::ParameterValue, 'Mark every pane of every running session as seen')
            [CompletionResult]::new('stack-panes', 'stack-panes', [CompletionResultType]::ParameterValue, 'Stack pane ids Ids are a space separated list of pane ids. They should either be in the form of `terminal_<int>` (eg. terminal_1), `plugin_<int>` (eg. plugin_1) or bare integers in which case they''ll be considered terminals (eg. 1 is the equivalent of terminal_1)')
            [CompletionResult]::new('change-floating-pane-coordinates', 'change-floating-pane-coordinates', [CompletionResultType]::ParameterValue, 'change-floating-pane-coordinates')
            [CompletionResult]::new('toggle-pane-borderless', 'toggle-pane-borderless', [CompletionResultType]::ParameterValue, 'toggle-pane-borderless')
            [CompletionResult]::new('set-pane-borderless', 'set-pane-borderless', [CompletionResultType]::ParameterValue, 'set-pane-borderless')
            [CompletionResult]::new('set-pane-border-style', 'set-pane-border-style', [CompletionResultType]::ParameterValue, 'Change the border line style of an existing pane')
            [CompletionResult]::new('detach', 'detach', [CompletionResultType]::ParameterValue, 'Detach from the current session')
            [CompletionResult]::new('set-dark-theme', 'set-dark-theme', [CompletionResultType]::ParameterValue, 'Switch the theme to dark (uses configured `theme_dark`)')
            [CompletionResult]::new('set-light-theme', 'set-light-theme', [CompletionResultType]::ParameterValue, 'Switch the theme to light (uses configured `theme_light`)')
            [CompletionResult]::new('toggle-theme', 'toggle-theme', [CompletionResultType]::ParameterValue, 'Toggle between dark and light themes (used configured `theme_dark` and `theme_light`)')
            [CompletionResult]::new('dismiss-info-popups', 'dismiss-info-popups', [CompletionResultType]::ParameterValue, 'Close the information popups (such as `zellij prompt notify`) shown to you')
            [CompletionResult]::new('open-context-menu', 'open-context-menu', [CompletionResultType]::ParameterValue, 'Open the right-click menu for the focused pane, at that pane''s position')
            [CompletionResult]::new('switch-session', 'switch-session', [CompletionResultType]::ParameterValue, 'Switch to a different session')
            [CompletionResult]::new('set-pane-color', 'set-pane-color', [CompletionResultType]::ParameterValue, 'Set the default foreground/background color of a pane')
            [CompletionResult]::new('set-resurrect-command', 'set-resurrect-command', [CompletionResultType]::ParameterValue, 'Set the command a terminal pane will be resurrected with, instead of the detected one. The command stays in effect until cleared with --clear or until the pane is closed')
            [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
            break
        }
        'zellij;ac' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('write', 'write', [CompletionResultType]::ParameterValue, 'Write bytes to the terminal')
            [CompletionResult]::new('write-chars', 'write-chars', [CompletionResultType]::ParameterValue, 'Write characters to the terminal')
            [CompletionResult]::new('paste', 'paste', [CompletionResultType]::ParameterValue, 'Paste text to the terminal (using bracketed paste mode)')
            [CompletionResult]::new('send-keys', 'send-keys', [CompletionResultType]::ParameterValue, 'Send one or more keys to the terminal (e.g., "Ctrl a", "F1", "Alt Shift b")')
            [CompletionResult]::new('resize', 'resize', [CompletionResultType]::ParameterValue, '[increase|decrease] the focused panes area at the [left|down|up|right] border')
            [CompletionResult]::new('focus-next-pane', 'focus-next-pane', [CompletionResultType]::ParameterValue, 'Change focus to the next pane')
            [CompletionResult]::new('focus-previous-pane', 'focus-previous-pane', [CompletionResultType]::ParameterValue, 'Change focus to the previous pane')
            [CompletionResult]::new('focus-pane-id', 'focus-pane-id', [CompletionResultType]::ParameterValue, 'Focus a specific pane by its ID')
            [CompletionResult]::new('focus-last-pane', 'focus-last-pane', [CompletionResultType]::ParameterValue, 'Change focus to the last focused frame')
            [CompletionResult]::new('move-focus', 'move-focus', [CompletionResultType]::ParameterValue, 'Move the focused pane in the specified direction. [right|left|up|down]')
            [CompletionResult]::new('move-focus-or-tab', 'move-focus-or-tab', [CompletionResultType]::ParameterValue, 'Move focus to the pane or tab (if on screen edge) in the specified direction [right|left|up|down]')
            [CompletionResult]::new('move-pane', 'move-pane', [CompletionResultType]::ParameterValue, 'Change the location of the focused pane in the specified direction or rotate forwrads [right|left|up|down]')
            [CompletionResult]::new('move-pane-backwards', 'move-pane-backwards', [CompletionResultType]::ParameterValue, 'Rotate the location of the previous pane backwards')
            [CompletionResult]::new('clear', 'clear', [CompletionResultType]::ParameterValue, 'Clear all buffers for a focused pane')
            [CompletionResult]::new('dump-screen', 'dump-screen', [CompletionResultType]::ParameterValue, 'Dumps the viewport and optionally scrollback of a pane to a file or STDOUT')
            [CompletionResult]::new('dump-layout', 'dump-layout', [CompletionResultType]::ParameterValue, 'Dump current layout to stdout')
            [CompletionResult]::new('save-session', 'save-session', [CompletionResultType]::ParameterValue, 'Save the current session state to disk immediately')
            [CompletionResult]::new('edit-scrollback', 'edit-scrollback', [CompletionResultType]::ParameterValue, 'Open the pane scrollback in your default editor')
            [CompletionResult]::new('scroll-up', 'scroll-up', [CompletionResultType]::ParameterValue, 'Scroll up in the focused pane')
            [CompletionResult]::new('scroll-down', 'scroll-down', [CompletionResultType]::ParameterValue, 'Scroll down in focus pane')
            [CompletionResult]::new('scroll-to-bottom', 'scroll-to-bottom', [CompletionResultType]::ParameterValue, 'Scroll down to bottom in focus pane')
            [CompletionResult]::new('scroll-to-top', 'scroll-to-top', [CompletionResultType]::ParameterValue, 'Scroll up to top in focus pane')
            [CompletionResult]::new('page-scroll-up', 'page-scroll-up', [CompletionResultType]::ParameterValue, 'Scroll up one page in focus pane')
            [CompletionResult]::new('page-scroll-down', 'page-scroll-down', [CompletionResultType]::ParameterValue, 'Scroll down one page in focus pane')
            [CompletionResult]::new('half-page-scroll-up', 'half-page-scroll-up', [CompletionResultType]::ParameterValue, 'Scroll up half page in focus pane')
            [CompletionResult]::new('half-page-scroll-down', 'half-page-scroll-down', [CompletionResultType]::ParameterValue, 'Scroll down half page in focus pane')
            [CompletionResult]::new('toggle-fullscreen', 'toggle-fullscreen', [CompletionResultType]::ParameterValue, 'Toggle between fullscreen focus pane and normal layout')
            [CompletionResult]::new('toggle-no-ui-fullscreen', 'toggle-no-ui-fullscreen', [CompletionResultType]::ParameterValue, 'Toggle between fullscreen over the entire display (including the UI bars) and normal layout')
            [CompletionResult]::new('toggle-pane-frames', 'toggle-pane-frames', [CompletionResultType]::ParameterValue, 'Toggle frames around panes in the UI')
            [CompletionResult]::new('toggle-stack-list-orientation', 'toggle-stack-list-orientation', [CompletionResultType]::ParameterValue, 'Switch the focused stack between showing its titles in a column (vertical) and in a row (horizontal)')
            [CompletionResult]::new('set-pane-frame-style', 'set-pane-frame-style', [CompletionResultType]::ParameterValue, 'set-pane-frame-style')
            [CompletionResult]::new('toggle-bars', 'toggle-bars', [CompletionResultType]::ParameterValue, 'Show all bars if any are hidden, otherwise hide the named bars (all bars if none are named)')
            [CompletionResult]::new('hide-bars', 'hide-bars', [CompletionResultType]::ParameterValue, 'Hide the named bars (all bars if none are named) in every tab')
            [CompletionResult]::new('show-bars', 'show-bars', [CompletionResultType]::ParameterValue, 'Show all hidden bars')
            [CompletionResult]::new('toggle-active-sync-tab', 'toggle-active-sync-tab', [CompletionResultType]::ParameterValue, 'Toggle between sending text commands to all panes on the current tab and normal mode')
            [CompletionResult]::new('new-pane', 'new-pane', [CompletionResultType]::ParameterValue, 'Open a new pane in the specified direction [right|down] If no direction is specified, will try to use the biggest available space. Returns: Created pane ID (format: terminal_<id> or plugin_<id>)')
            [CompletionResult]::new('edit', 'edit', [CompletionResultType]::ParameterValue, 'Open the specified file in a new zellij pane with your default EDITOR Returns: Created pane ID (format: terminal_<id>)')
            [CompletionResult]::new('switch-mode', 'switch-mode', [CompletionResultType]::ParameterValue, 'Switch input mode of all connected clients [locked|pane|tab|resize|move|search|session]')
            [CompletionResult]::new('toggle-pane-embed-or-floating', 'toggle-pane-embed-or-floating', [CompletionResultType]::ParameterValue, 'Embed focused pane if floating or float focused pane if embedded')
            [CompletionResult]::new('toggle-floating-panes', 'toggle-floating-panes', [CompletionResultType]::ParameterValue, 'Toggle the visibility of all floating panes in the current Tab, open one if none exist')
            [CompletionResult]::new('show-floating-panes', 'show-floating-panes', [CompletionResultType]::ParameterValue, 'Show all floating panes in the specified tab (or active tab if tab_id is not provided)')
            [CompletionResult]::new('hide-floating-panes', 'hide-floating-panes', [CompletionResultType]::ParameterValue, 'Hide all floating panes in the specified tab (or active tab if tab_id is not provided)')
            [CompletionResult]::new('are-floating-panes-visible', 'are-floating-panes-visible', [CompletionResultType]::ParameterValue, 'Check if floating panes are visible in the specified tab (or active tab)')
            [CompletionResult]::new('close-pane', 'close-pane', [CompletionResultType]::ParameterValue, 'Close the focused pane')
            [CompletionResult]::new('rename-pane', 'rename-pane', [CompletionResultType]::ParameterValue, 'Renames the focused pane')
            [CompletionResult]::new('undo-rename-pane', 'undo-rename-pane', [CompletionResultType]::ParameterValue, 'Remove a previously set pane name')
            [CompletionResult]::new('go-to-next-tab', 'go-to-next-tab', [CompletionResultType]::ParameterValue, 'Go to the next tab')
            [CompletionResult]::new('go-to-previous-tab', 'go-to-previous-tab', [CompletionResultType]::ParameterValue, 'Go to the previous tab')
            [CompletionResult]::new('close-tab', 'close-tab', [CompletionResultType]::ParameterValue, 'Close the current tab')
            [CompletionResult]::new('go-to-tab', 'go-to-tab', [CompletionResultType]::ParameterValue, 'Go to tab with index [index]')
            [CompletionResult]::new('go-to-tab-name', 'go-to-tab-name', [CompletionResultType]::ParameterValue, 'Go to tab with name [name]')
            [CompletionResult]::new('rename-tab', 'rename-tab', [CompletionResultType]::ParameterValue, 'Renames the focused pane')
            [CompletionResult]::new('undo-rename-tab', 'undo-rename-tab', [CompletionResultType]::ParameterValue, 'Remove a previously set tab name')
            [CompletionResult]::new('go-to-tab-by-id', 'go-to-tab-by-id', [CompletionResultType]::ParameterValue, 'Go to tab with stable ID')
            [CompletionResult]::new('close-tab-by-id', 'close-tab-by-id', [CompletionResultType]::ParameterValue, 'Close tab with stable ID')
            [CompletionResult]::new('rename-tab-by-id', 'rename-tab-by-id', [CompletionResultType]::ParameterValue, 'Rename tab by stable ID')
            [CompletionResult]::new('new-tab', 'new-tab', [CompletionResultType]::ParameterValue, 'Create a new tab, optionally with a specified tab layout and name')
            [CompletionResult]::new('move-tab', 'move-tab', [CompletionResultType]::ParameterValue, 'Move the focused tab in the specified direction. [right|left]')
            [CompletionResult]::new('previous-swap-layout', 'previous-swap-layout', [CompletionResultType]::ParameterValue, 'previous-swap-layout')
            [CompletionResult]::new('next-swap-layout', 'next-swap-layout', [CompletionResultType]::ParameterValue, 'next-swap-layout')
            [CompletionResult]::new('apply-tiled-swap-layout', 'apply-tiled-swap-layout', [CompletionResultType]::ParameterValue, 'Apply the tiled swap layout with the given name, leaving floating pane visibility and focus untouched')
            [CompletionResult]::new('apply-floating-swap-layout', 'apply-floating-swap-layout', [CompletionResultType]::ParameterValue, 'Apply the floating swap layout with the given name, leaving floating pane visibility and focus untouched')
            [CompletionResult]::new('override-layout', 'override-layout', [CompletionResultType]::ParameterValue, 'Override the layout of the active tab')
            [CompletionResult]::new('query-tab-names', 'query-tab-names', [CompletionResultType]::ParameterValue, 'Query all tab names')
            [CompletionResult]::new('start-or-reload-plugin', 'start-or-reload-plugin', [CompletionResultType]::ParameterValue, 'start-or-reload-plugin')
            [CompletionResult]::new('launch-or-focus-plugin', 'launch-or-focus-plugin', [CompletionResultType]::ParameterValue, 'Returns: Plugin pane ID (format: plugin_<id>) when creating or focusing plugin')
            [CompletionResult]::new('launch-plugin', 'launch-plugin', [CompletionResultType]::ParameterValue, 'Returns: Plugin pane ID (format: plugin_<id>)')
            [CompletionResult]::new('rename-session', 'rename-session', [CompletionResultType]::ParameterValue, 'rename-session')
            [CompletionResult]::new('pipe', 'pipe', [CompletionResultType]::ParameterValue, 'Send data to one or more plugins, launch them if they are not running')
            [CompletionResult]::new('list-clients', 'list-clients', [CompletionResultType]::ParameterValue, 'list-clients')
            [CompletionResult]::new('list-panes', 'list-panes', [CompletionResultType]::ParameterValue, 'List all panes in the current session')
            [CompletionResult]::new('list-tabs', 'list-tabs', [CompletionResultType]::ParameterValue, 'List all tabs with their information')
            [CompletionResult]::new('current-tab-info', 'current-tab-info', [CompletionResultType]::ParameterValue, 'Get information about the currently active tab')
            [CompletionResult]::new('toggle-pane-pinned', 'toggle-pane-pinned', [CompletionResultType]::ParameterValue, 'toggle-pane-pinned')
            [CompletionResult]::new('toggle-mirror-resize', 'toggle-mirror-resize', [CompletionResultType]::ParameterValue, 'Toggle whether the live view in the focused plugin pane resizes the program of the pane it shows')
            [CompletionResult]::new('mute-pane', 'mute-pane', [CompletionResultType]::ParameterValue, 'Mute or unmute the attention status of a pane (the focused pane by default)')
            [CompletionResult]::new('ignore-pane-output', 'ignore-pane-output', [CompletionResultType]::ParameterValue, 'Stop or start reporting new output of a pane (the focused pane by default)')
            [CompletionResult]::new('watch-pane', 'watch-pane', [CompletionResultType]::ParameterValue, 'Watch a pane: notify each time its command finishes or its output goes quiet, until turned off again (toggles; the focused pane by default)')
            [CompletionResult]::new('mute-tab', 'mute-tab', [CompletionResultType]::ParameterValue, 'Mute or unmute the attention status of all panes in a tab (the active tab by default)')
            [CompletionResult]::new('mute-session', 'mute-session', [CompletionResultType]::ParameterValue, 'Mute or unmute the attention status of the whole session')
            [CompletionResult]::new('toggle-session', 'toggle-session', [CompletionResultType]::ParameterValue, 'Switch to the session this client was in before (run again to return), or to the next running session if there is none')
            [CompletionResult]::new('go-to-previous-session', 'go-to-previous-session', [CompletionResultType]::ParameterValue, 'Go back to the previous session in this client''s history')
            [CompletionResult]::new('go-to-next-session', 'go-to-next-session', [CompletionResultType]::ParameterValue, 'Go forward in this client''s session history')
            [CompletionResult]::new('go-to-next-attention', 'go-to-next-attention', [CompletionResultType]::ParameterValue, 'Jump to the next pane that needs attention in any session, switching session if needed')
            [CompletionResult]::new('toggle-tray-icon', 'toggle-tray-icon', [CompletionResultType]::ParameterValue, 'Show or hide the desktop app''s tray / menu-bar icon until the app restarts (sessions and notifications continue)')
            [CompletionResult]::new('mark-pane-seen', 'mark-pane-seen', [CompletionResultType]::ParameterValue, 'Mark a pane as seen, clearing past events (the focused pane by default)')
            [CompletionResult]::new('mark-all-seen', 'mark-all-seen', [CompletionResultType]::ParameterValue, 'Mark every pane of every running session as seen')
            [CompletionResult]::new('stack-panes', 'stack-panes', [CompletionResultType]::ParameterValue, 'Stack pane ids Ids are a space separated list of pane ids. They should either be in the form of `terminal_<int>` (eg. terminal_1), `plugin_<int>` (eg. plugin_1) or bare integers in which case they''ll be considered terminals (eg. 1 is the equivalent of terminal_1)')
            [CompletionResult]::new('change-floating-pane-coordinates', 'change-floating-pane-coordinates', [CompletionResultType]::ParameterValue, 'change-floating-pane-coordinates')
            [CompletionResult]::new('toggle-pane-borderless', 'toggle-pane-borderless', [CompletionResultType]::ParameterValue, 'toggle-pane-borderless')
            [CompletionResult]::new('set-pane-borderless', 'set-pane-borderless', [CompletionResultType]::ParameterValue, 'set-pane-borderless')
            [CompletionResult]::new('set-pane-border-style', 'set-pane-border-style', [CompletionResultType]::ParameterValue, 'Change the border line style of an existing pane')
            [CompletionResult]::new('detach', 'detach', [CompletionResultType]::ParameterValue, 'Detach from the current session')
            [CompletionResult]::new('set-dark-theme', 'set-dark-theme', [CompletionResultType]::ParameterValue, 'Switch the theme to dark (uses configured `theme_dark`)')
            [CompletionResult]::new('set-light-theme', 'set-light-theme', [CompletionResultType]::ParameterValue, 'Switch the theme to light (uses configured `theme_light`)')
            [CompletionResult]::new('toggle-theme', 'toggle-theme', [CompletionResultType]::ParameterValue, 'Toggle between dark and light themes (used configured `theme_dark` and `theme_light`)')
            [CompletionResult]::new('dismiss-info-popups', 'dismiss-info-popups', [CompletionResultType]::ParameterValue, 'Close the information popups (such as `zellij prompt notify`) shown to you')
            [CompletionResult]::new('open-context-menu', 'open-context-menu', [CompletionResultType]::ParameterValue, 'Open the right-click menu for the focused pane, at that pane''s position')
            [CompletionResult]::new('switch-session', 'switch-session', [CompletionResultType]::ParameterValue, 'Switch to a different session')
            [CompletionResult]::new('set-pane-color', 'set-pane-color', [CompletionResultType]::ParameterValue, 'Set the default foreground/background color of a pane')
            [CompletionResult]::new('set-resurrect-command', 'set-resurrect-command', [CompletionResultType]::ParameterValue, 'Set the command a terminal pane will be resurrected with, instead of the detected one. The command stays in effect until cleared with --clear or until the pane is closed')
            [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
            break
        }
        'zellij;action;write' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;write' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;write-chars' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;write-chars' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;paste' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;paste' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;send-keys' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;send-keys' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;resize' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;resize' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;focus-next-pane' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;focus-next-pane' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;focus-previous-pane' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;focus-previous-pane' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;focus-pane-id' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;focus-pane-id' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;focus-last-pane' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;focus-last-pane' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;move-focus' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;move-focus' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;move-focus-or-tab' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;move-focus-or-tab' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;move-pane' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;move-pane' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;move-pane-backwards' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;move-pane-backwards' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;clear' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;clear' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;dump-screen' {
            [CompletionResult]::new('--path', '--path', [CompletionResultType]::ParameterName, 'File path to dump the pane content to. If omitted, prints to STDOUT')
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3). If not specified, dumps the focused pane')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3). If not specified, dumps the focused pane')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Dump the pane with full scrollback')
            [CompletionResult]::new('--full', '--full', [CompletionResultType]::ParameterName, 'Dump the pane with full scrollback')
            [CompletionResult]::new('-a', '-a', [CompletionResultType]::ParameterName, 'Preserve ANSI styling in the dump output')
            [CompletionResult]::new('--ansi', '--ansi', [CompletionResultType]::ParameterName, 'Preserve ANSI styling in the dump output')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;dump-screen' {
            [CompletionResult]::new('--path', '--path', [CompletionResultType]::ParameterName, 'File path to dump the pane content to. If omitted, prints to STDOUT')
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3). If not specified, dumps the focused pane')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3). If not specified, dumps the focused pane')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Dump the pane with full scrollback')
            [CompletionResult]::new('--full', '--full', [CompletionResultType]::ParameterName, 'Dump the pane with full scrollback')
            [CompletionResult]::new('-a', '-a', [CompletionResultType]::ParameterName, 'Preserve ANSI styling in the dump output')
            [CompletionResult]::new('--ansi', '--ansi', [CompletionResultType]::ParameterName, 'Preserve ANSI styling in the dump output')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;dump-layout' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;dump-layout' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;save-session' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;save-session' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;edit-scrollback' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-a', '-a', [CompletionResultType]::ParameterName, 'Preserve ANSI styling in the scrollback dump')
            [CompletionResult]::new('--ansi', '--ansi', [CompletionResultType]::ParameterName, 'Preserve ANSI styling in the scrollback dump')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;edit-scrollback' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-a', '-a', [CompletionResultType]::ParameterName, 'Preserve ANSI styling in the scrollback dump')
            [CompletionResult]::new('--ansi', '--ansi', [CompletionResultType]::ParameterName, 'Preserve ANSI styling in the scrollback dump')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;scroll-up' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;scroll-up' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;scroll-down' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;scroll-down' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;scroll-to-bottom' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;scroll-to-bottom' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;scroll-to-top' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;scroll-to-top' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;page-scroll-up' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;page-scroll-up' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;page-scroll-down' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;page-scroll-down' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;half-page-scroll-up' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;half-page-scroll-up' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;half-page-scroll-down' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;half-page-scroll-down' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;toggle-fullscreen' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;toggle-fullscreen' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;toggle-no-ui-fullscreen' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;toggle-no-ui-fullscreen' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;toggle-pane-frames' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;toggle-pane-frames' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;toggle-stack-list-orientation' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target the stack holding a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target the stack holding a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;toggle-stack-list-orientation' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target the stack holding a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target the stack holding a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;set-pane-frame-style' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;set-pane-frame-style' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;toggle-bars' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;toggle-bars' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;hide-bars' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;hide-bars' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;show-bars' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;show-bars' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;toggle-active-sync-tab' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;toggle-active-sync-tab' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;new-pane' {
            [CompletionResult]::new('-d', '-d', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('--direction', '--direction', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'p')
            [CompletionResult]::new('--plugin', '--plugin', [CompletionResultType]::ParameterName, 'plugin')
            [CompletionResult]::new('--cwd', '--cwd', [CompletionResultType]::ParameterName, 'Change the working directory of the new pane')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane to replace when opening in place, eg. terminal_1, plugin_2 or 3 (only effective with --in-place; defaults to the focused pane)')
            [CompletionResult]::new('-n', '-n', [CompletionResultType]::ParameterName, 'Name of the new pane')
            [CompletionResult]::new('--name', '--name', [CompletionResultType]::ParameterName, 'Name of the new pane')
            [CompletionResult]::new('--configuration', '--configuration', [CompletionResultType]::ParameterName, 'configuration')
            [CompletionResult]::new('-x', '-x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--x', '--x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--y', '--y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--width', '--width', [CompletionResultType]::ParameterName, 'The width if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--height', '--height', [CompletionResultType]::ParameterName, 'The height if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--pinned', '--pinned', [CompletionResultType]::ParameterName, 'Whether to pin a floating pane so that it is always on top')
            [CompletionResult]::new('--borderless', '--borderless', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--border-style', '--border-style', [CompletionResultType]::ParameterName, 'Border line style, eg. "double" or "top:double,left:single,rounded"')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('--floating', '--floating', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--in-place', '--in-place', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--close-replaced-pane', '--close-replaced-pane', [CompletionResultType]::ParameterName, 'Close the replaced pane instead of suspending it (only effective with --in-place)')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Close the pane immediately when its command exits')
            [CompletionResult]::new('--close-on-exit', '--close-on-exit', [CompletionResultType]::ParameterName, 'Close the pane immediately when its command exits')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'Start the command suspended, only running it after the you first press ENTER')
            [CompletionResult]::new('--start-suspended', '--start-suspended', [CompletionResultType]::ParameterName, 'Start the command suspended, only running it after the you first press ENTER')
            [CompletionResult]::new('--notify', '--notify', [CompletionResultType]::ParameterName, 'Watch the pane: notify each time its command finishes or its output goes quiet, until the watch is turned off')
            [CompletionResult]::new('--skip-plugin-cache', '--skip-plugin-cache', [CompletionResultType]::ParameterName, 'skip-plugin-cache')
            [CompletionResult]::new('--stacked', '--stacked', [CompletionResultType]::ParameterName, 'stacked')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'Block until the command has finished and its pane has been closed')
            [CompletionResult]::new('--blocking', '--blocking', [CompletionResultType]::ParameterName, 'Block until the command has finished and its pane has been closed')
            [CompletionResult]::new('--block-until-exit-success', '--block-until-exit-success', [CompletionResultType]::ParameterName, 'Block until the command exits successfully (exit status 0) OR its pane has been closed')
            [CompletionResult]::new('--block-until-exit-failure', '--block-until-exit-failure', [CompletionResultType]::ParameterName, 'Block until the command exits with failure (non-zero exit status) OR its pane has been closed')
            [CompletionResult]::new('--block-until-exit', '--block-until-exit', [CompletionResultType]::ParameterName, 'Block until the command exits (regardless of exit status) OR its pane has been closed')
            [CompletionResult]::new('--near-current-pane', '--near-current-pane', [CompletionResultType]::ParameterName, 'if set, will open the pane near the current one rather than following the user''s focus')
            [CompletionResult]::new('--no-focus', '--no-focus', [CompletionResultType]::ParameterName, 'if set, will open the pane without changing the focus of any client, placing it relative to the pane the command was issued from')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;new-pane' {
            [CompletionResult]::new('-d', '-d', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('--direction', '--direction', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'p')
            [CompletionResult]::new('--plugin', '--plugin', [CompletionResultType]::ParameterName, 'plugin')
            [CompletionResult]::new('--cwd', '--cwd', [CompletionResultType]::ParameterName, 'Change the working directory of the new pane')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane to replace when opening in place, eg. terminal_1, plugin_2 or 3 (only effective with --in-place; defaults to the focused pane)')
            [CompletionResult]::new('-n', '-n', [CompletionResultType]::ParameterName, 'Name of the new pane')
            [CompletionResult]::new('--name', '--name', [CompletionResultType]::ParameterName, 'Name of the new pane')
            [CompletionResult]::new('--configuration', '--configuration', [CompletionResultType]::ParameterName, 'configuration')
            [CompletionResult]::new('-x', '-x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--x', '--x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--y', '--y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--width', '--width', [CompletionResultType]::ParameterName, 'The width if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--height', '--height', [CompletionResultType]::ParameterName, 'The height if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--pinned', '--pinned', [CompletionResultType]::ParameterName, 'Whether to pin a floating pane so that it is always on top')
            [CompletionResult]::new('--borderless', '--borderless', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--border-style', '--border-style', [CompletionResultType]::ParameterName, 'Border line style, eg. "double" or "top:double,left:single,rounded"')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('--floating', '--floating', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--in-place', '--in-place', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--close-replaced-pane', '--close-replaced-pane', [CompletionResultType]::ParameterName, 'Close the replaced pane instead of suspending it (only effective with --in-place)')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Close the pane immediately when its command exits')
            [CompletionResult]::new('--close-on-exit', '--close-on-exit', [CompletionResultType]::ParameterName, 'Close the pane immediately when its command exits')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'Start the command suspended, only running it after the you first press ENTER')
            [CompletionResult]::new('--start-suspended', '--start-suspended', [CompletionResultType]::ParameterName, 'Start the command suspended, only running it after the you first press ENTER')
            [CompletionResult]::new('--notify', '--notify', [CompletionResultType]::ParameterName, 'Watch the pane: notify each time its command finishes or its output goes quiet, until the watch is turned off')
            [CompletionResult]::new('--skip-plugin-cache', '--skip-plugin-cache', [CompletionResultType]::ParameterName, 'skip-plugin-cache')
            [CompletionResult]::new('--stacked', '--stacked', [CompletionResultType]::ParameterName, 'stacked')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'Block until the command has finished and its pane has been closed')
            [CompletionResult]::new('--blocking', '--blocking', [CompletionResultType]::ParameterName, 'Block until the command has finished and its pane has been closed')
            [CompletionResult]::new('--block-until-exit-success', '--block-until-exit-success', [CompletionResultType]::ParameterName, 'Block until the command exits successfully (exit status 0) OR its pane has been closed')
            [CompletionResult]::new('--block-until-exit-failure', '--block-until-exit-failure', [CompletionResultType]::ParameterName, 'Block until the command exits with failure (non-zero exit status) OR its pane has been closed')
            [CompletionResult]::new('--block-until-exit', '--block-until-exit', [CompletionResultType]::ParameterName, 'Block until the command exits (regardless of exit status) OR its pane has been closed')
            [CompletionResult]::new('--near-current-pane', '--near-current-pane', [CompletionResultType]::ParameterName, 'if set, will open the pane near the current one rather than following the user''s focus')
            [CompletionResult]::new('--no-focus', '--no-focus', [CompletionResultType]::ParameterName, 'if set, will open the pane without changing the focus of any client, placing it relative to the pane the command was issued from')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;edit' {
            [CompletionResult]::new('-d', '-d', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('--direction', '--direction', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('-l', '-l', [CompletionResultType]::ParameterName, 'Open the file in the specified line number')
            [CompletionResult]::new('--line-number', '--line-number', [CompletionResultType]::ParameterName, 'Open the file in the specified line number')
            [CompletionResult]::new('--cwd', '--cwd', [CompletionResultType]::ParameterName, 'Change the working directory of the editor')
            [CompletionResult]::new('-x', '-x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--x', '--x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--y', '--y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--width', '--width', [CompletionResultType]::ParameterName, 'The width if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--height', '--height', [CompletionResultType]::ParameterName, 'The height if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--pinned', '--pinned', [CompletionResultType]::ParameterName, 'Whether to pin a floating pane so that it is always on top')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--borderless', '--borderless', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--border-style', '--border-style', [CompletionResultType]::ParameterName, 'Border line style, eg. "double" or "top:double,left:single,rounded"')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('--floating', '--floating', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--in-place', '--in-place', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--close-replaced-pane', '--close-replaced-pane', [CompletionResultType]::ParameterName, 'Close the replaced pane instead of suspending it (only effective with --in-place)')
            [CompletionResult]::new('--near-current-pane', '--near-current-pane', [CompletionResultType]::ParameterName, 'if set, will open the pane near the current one rather than following the user''s focus')
            [CompletionResult]::new('--no-focus', '--no-focus', [CompletionResultType]::ParameterName, 'if set, will open the pane without changing the focus of any client, placing it relative to the pane the command was issued from')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;edit' {
            [CompletionResult]::new('-d', '-d', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('--direction', '--direction', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('-l', '-l', [CompletionResultType]::ParameterName, 'Open the file in the specified line number')
            [CompletionResult]::new('--line-number', '--line-number', [CompletionResultType]::ParameterName, 'Open the file in the specified line number')
            [CompletionResult]::new('--cwd', '--cwd', [CompletionResultType]::ParameterName, 'Change the working directory of the editor')
            [CompletionResult]::new('-x', '-x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--x', '--x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--y', '--y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--width', '--width', [CompletionResultType]::ParameterName, 'The width if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--height', '--height', [CompletionResultType]::ParameterName, 'The height if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--pinned', '--pinned', [CompletionResultType]::ParameterName, 'Whether to pin a floating pane so that it is always on top')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--borderless', '--borderless', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--border-style', '--border-style', [CompletionResultType]::ParameterName, 'Border line style, eg. "double" or "top:double,left:single,rounded"')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('--floating', '--floating', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--in-place', '--in-place', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--close-replaced-pane', '--close-replaced-pane', [CompletionResultType]::ParameterName, 'Close the replaced pane instead of suspending it (only effective with --in-place)')
            [CompletionResult]::new('--near-current-pane', '--near-current-pane', [CompletionResultType]::ParameterName, 'if set, will open the pane near the current one rather than following the user''s focus')
            [CompletionResult]::new('--no-focus', '--no-focus', [CompletionResultType]::ParameterName, 'if set, will open the pane without changing the focus of any client, placing it relative to the pane the command was issued from')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;switch-mode' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;ac;switch-mode' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;action;toggle-pane-embed-or-floating' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;toggle-pane-embed-or-floating' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;toggle-floating-panes' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;toggle-floating-panes' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;show-floating-panes' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 't')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'tab-id')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;ac;show-floating-panes' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 't')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'tab-id')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;action;hide-floating-panes' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 't')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'tab-id')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;ac;hide-floating-panes' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 't')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'tab-id')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;action;are-floating-panes-visible' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 't')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'tab-id')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;ac;are-floating-panes-visible' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 't')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'tab-id')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;action;close-pane' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;close-pane' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;rename-pane' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;rename-pane' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;undo-rename-pane' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;undo-rename-pane' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;go-to-next-tab' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;go-to-next-tab' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;go-to-previous-tab' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;go-to-previous-tab' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;close-tab' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;close-tab' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;go-to-tab' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;go-to-tab' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;go-to-tab-name' {
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Create a tab if one does not exist')
            [CompletionResult]::new('--create', '--create', [CompletionResultType]::ParameterName, 'Create a tab if one does not exist')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;ac;go-to-tab-name' {
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Create a tab if one does not exist')
            [CompletionResult]::new('--create', '--create', [CompletionResultType]::ParameterName, 'Create a tab if one does not exist')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;action;rename-tab' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;rename-tab' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;undo-rename-tab' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;undo-rename-tab' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;go-to-tab-by-id' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;go-to-tab-by-id' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;close-tab-by-id' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;close-tab-by-id' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;rename-tab-by-id' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;rename-tab-by-id' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;new-tab' {
            [CompletionResult]::new('-l', '-l', [CompletionResultType]::ParameterName, 'Layout to use for the new tab')
            [CompletionResult]::new('--layout', '--layout', [CompletionResultType]::ParameterName, 'Layout to use for the new tab')
            [CompletionResult]::new('--layout-string', '--layout-string', [CompletionResultType]::ParameterName, 'Raw KDL layout string to use directly (instead of a layout file path)')
            [CompletionResult]::new('--layout-dir', '--layout-dir', [CompletionResultType]::ParameterName, 'Default folder to look for layouts')
            [CompletionResult]::new('-n', '-n', [CompletionResultType]::ParameterName, 'Name of the new tab')
            [CompletionResult]::new('--name', '--name', [CompletionResultType]::ParameterName, 'Name of the new tab')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Change the working directory of the new tab')
            [CompletionResult]::new('--cwd', '--cwd', [CompletionResultType]::ParameterName, 'Change the working directory of the new tab')
            [CompletionResult]::new('--initial-plugin', '--initial-plugin', [CompletionResultType]::ParameterName, 'Initial plugin to load in the new tab')
            [CompletionResult]::new('--close-on-exit', '--close-on-exit', [CompletionResultType]::ParameterName, 'Close the pane immediately when its command exits')
            [CompletionResult]::new('--start-suspended', '--start-suspended', [CompletionResultType]::ParameterName, 'Start the command suspended, only running it after you first press ENTER')
            [CompletionResult]::new('--block-until-exit-success', '--block-until-exit-success', [CompletionResultType]::ParameterName, 'Block until the command exits successfully (exit status 0) OR its pane has been closed')
            [CompletionResult]::new('--block-until-exit-failure', '--block-until-exit-failure', [CompletionResultType]::ParameterName, 'Block until the command exits with failure (non-zero exit status) OR its pane has been closed')
            [CompletionResult]::new('--block-until-exit', '--block-until-exit', [CompletionResultType]::ParameterName, 'Block until the command exits (regardless of exit status) OR its pane has been closed')
            [CompletionResult]::new('--no-focus', '--no-focus', [CompletionResultType]::ParameterName, 'if set, will create the tab without changing the focus of any client')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;ac;new-tab' {
            [CompletionResult]::new('-l', '-l', [CompletionResultType]::ParameterName, 'Layout to use for the new tab')
            [CompletionResult]::new('--layout', '--layout', [CompletionResultType]::ParameterName, 'Layout to use for the new tab')
            [CompletionResult]::new('--layout-string', '--layout-string', [CompletionResultType]::ParameterName, 'Raw KDL layout string to use directly (instead of a layout file path)')
            [CompletionResult]::new('--layout-dir', '--layout-dir', [CompletionResultType]::ParameterName, 'Default folder to look for layouts')
            [CompletionResult]::new('-n', '-n', [CompletionResultType]::ParameterName, 'Name of the new tab')
            [CompletionResult]::new('--name', '--name', [CompletionResultType]::ParameterName, 'Name of the new tab')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Change the working directory of the new tab')
            [CompletionResult]::new('--cwd', '--cwd', [CompletionResultType]::ParameterName, 'Change the working directory of the new tab')
            [CompletionResult]::new('--initial-plugin', '--initial-plugin', [CompletionResultType]::ParameterName, 'Initial plugin to load in the new tab')
            [CompletionResult]::new('--close-on-exit', '--close-on-exit', [CompletionResultType]::ParameterName, 'Close the pane immediately when its command exits')
            [CompletionResult]::new('--start-suspended', '--start-suspended', [CompletionResultType]::ParameterName, 'Start the command suspended, only running it after you first press ENTER')
            [CompletionResult]::new('--block-until-exit-success', '--block-until-exit-success', [CompletionResultType]::ParameterName, 'Block until the command exits successfully (exit status 0) OR its pane has been closed')
            [CompletionResult]::new('--block-until-exit-failure', '--block-until-exit-failure', [CompletionResultType]::ParameterName, 'Block until the command exits with failure (non-zero exit status) OR its pane has been closed')
            [CompletionResult]::new('--block-until-exit', '--block-until-exit', [CompletionResultType]::ParameterName, 'Block until the command exits (regardless of exit status) OR its pane has been closed')
            [CompletionResult]::new('--no-focus', '--no-focus', [CompletionResultType]::ParameterName, 'if set, will create the tab without changing the focus of any client')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;action;move-tab' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;move-tab' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;previous-swap-layout' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;previous-swap-layout' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;next-swap-layout' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;next-swap-layout' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;apply-tiled-swap-layout' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;ac;apply-tiled-swap-layout' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;action;apply-floating-swap-layout' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;ac;apply-floating-swap-layout' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;action;override-layout' {
            [CompletionResult]::new('--layout-string', '--layout-string', [CompletionResultType]::ParameterName, 'Raw KDL layout string to use directly (instead of a layout file path)')
            [CompletionResult]::new('--layout-dir', '--layout-dir', [CompletionResultType]::ParameterName, 'Default folder to look for layouts')
            [CompletionResult]::new('--retain-existing-terminal-panes', '--retain-existing-terminal-panes', [CompletionResultType]::ParameterName, 'Retain existing terminal panes that do not fit in the layout (default: false)')
            [CompletionResult]::new('--retain-existing-plugin-panes', '--retain-existing-plugin-panes', [CompletionResultType]::ParameterName, 'Retain existing plugin panes that do not fit with the layout (default: false)')
            [CompletionResult]::new('--apply-only-to-active-tab', '--apply-only-to-active-tab', [CompletionResultType]::ParameterName, 'Only apply the layout to the active tab (uses just the first layout tab if it has multiple)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;override-layout' {
            [CompletionResult]::new('--layout-string', '--layout-string', [CompletionResultType]::ParameterName, 'Raw KDL layout string to use directly (instead of a layout file path)')
            [CompletionResult]::new('--layout-dir', '--layout-dir', [CompletionResultType]::ParameterName, 'Default folder to look for layouts')
            [CompletionResult]::new('--retain-existing-terminal-panes', '--retain-existing-terminal-panes', [CompletionResultType]::ParameterName, 'Retain existing terminal panes that do not fit in the layout (default: false)')
            [CompletionResult]::new('--retain-existing-plugin-panes', '--retain-existing-plugin-panes', [CompletionResultType]::ParameterName, 'Retain existing plugin panes that do not fit with the layout (default: false)')
            [CompletionResult]::new('--apply-only-to-active-tab', '--apply-only-to-active-tab', [CompletionResultType]::ParameterName, 'Only apply the layout to the active tab (uses just the first layout tab if it has multiple)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;query-tab-names' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;query-tab-names' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;start-or-reload-plugin' {
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'c')
            [CompletionResult]::new('--configuration', '--configuration', [CompletionResultType]::ParameterName, 'configuration')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;start-or-reload-plugin' {
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'c')
            [CompletionResult]::new('--configuration', '--configuration', [CompletionResultType]::ParameterName, 'configuration')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;launch-or-focus-plugin' {
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'c')
            [CompletionResult]::new('--configuration', '--configuration', [CompletionResultType]::ParameterName, 'configuration')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'f')
            [CompletionResult]::new('--floating', '--floating', [CompletionResultType]::ParameterName, 'floating')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'i')
            [CompletionResult]::new('--in-place', '--in-place', [CompletionResultType]::ParameterName, 'in-place')
            [CompletionResult]::new('--close-replaced-pane', '--close-replaced-pane', [CompletionResultType]::ParameterName, 'Close the replaced pane instead of suspending it (only effective with --in-place)')
            [CompletionResult]::new('-m', '-m', [CompletionResultType]::ParameterName, 'm')
            [CompletionResult]::new('--move-to-focused-tab', '--move-to-focused-tab', [CompletionResultType]::ParameterName, 'move-to-focused-tab')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 's')
            [CompletionResult]::new('--skip-plugin-cache', '--skip-plugin-cache', [CompletionResultType]::ParameterName, 'skip-plugin-cache')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;launch-or-focus-plugin' {
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'c')
            [CompletionResult]::new('--configuration', '--configuration', [CompletionResultType]::ParameterName, 'configuration')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'f')
            [CompletionResult]::new('--floating', '--floating', [CompletionResultType]::ParameterName, 'floating')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'i')
            [CompletionResult]::new('--in-place', '--in-place', [CompletionResultType]::ParameterName, 'in-place')
            [CompletionResult]::new('--close-replaced-pane', '--close-replaced-pane', [CompletionResultType]::ParameterName, 'Close the replaced pane instead of suspending it (only effective with --in-place)')
            [CompletionResult]::new('-m', '-m', [CompletionResultType]::ParameterName, 'm')
            [CompletionResult]::new('--move-to-focused-tab', '--move-to-focused-tab', [CompletionResultType]::ParameterName, 'move-to-focused-tab')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 's')
            [CompletionResult]::new('--skip-plugin-cache', '--skip-plugin-cache', [CompletionResultType]::ParameterName, 'skip-plugin-cache')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;launch-plugin' {
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'c')
            [CompletionResult]::new('--configuration', '--configuration', [CompletionResultType]::ParameterName, 'configuration')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'f')
            [CompletionResult]::new('--floating', '--floating', [CompletionResultType]::ParameterName, 'floating')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'i')
            [CompletionResult]::new('--in-place', '--in-place', [CompletionResultType]::ParameterName, 'in-place')
            [CompletionResult]::new('--close-replaced-pane', '--close-replaced-pane', [CompletionResultType]::ParameterName, 'Close the replaced pane instead of suspending it (only effective with --in-place)')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 's')
            [CompletionResult]::new('--skip-plugin-cache', '--skip-plugin-cache', [CompletionResultType]::ParameterName, 'skip-plugin-cache')
            [CompletionResult]::new('--no-focus', '--no-focus', [CompletionResultType]::ParameterName, 'if set, will open the plugin pane without changing the focus of any client')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;launch-plugin' {
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'c')
            [CompletionResult]::new('--configuration', '--configuration', [CompletionResultType]::ParameterName, 'configuration')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'f')
            [CompletionResult]::new('--floating', '--floating', [CompletionResultType]::ParameterName, 'floating')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'i')
            [CompletionResult]::new('--in-place', '--in-place', [CompletionResultType]::ParameterName, 'in-place')
            [CompletionResult]::new('--close-replaced-pane', '--close-replaced-pane', [CompletionResultType]::ParameterName, 'Close the replaced pane instead of suspending it (only effective with --in-place)')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 's')
            [CompletionResult]::new('--skip-plugin-cache', '--skip-plugin-cache', [CompletionResultType]::ParameterName, 'skip-plugin-cache')
            [CompletionResult]::new('--no-focus', '--no-focus', [CompletionResultType]::ParameterName, 'if set, will open the plugin pane without changing the focus of any client')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;rename-session' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;rename-session' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;pipe' {
            [CompletionResult]::new('-n', '-n', [CompletionResultType]::ParameterName, 'The name of the pipe')
            [CompletionResult]::new('--name', '--name', [CompletionResultType]::ParameterName, 'The name of the pipe')
            [CompletionResult]::new('-a', '-a', [CompletionResultType]::ParameterName, 'The args of the pipe')
            [CompletionResult]::new('--args', '--args', [CompletionResultType]::ParameterName, 'The args of the pipe')
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The plugin url (eg. file:/tmp/my-plugin.wasm) to direct this pipe to, if not specified, will be sent to all plugins, if specified and is not running, the plugin will be launched')
            [CompletionResult]::new('--plugin', '--plugin', [CompletionResultType]::ParameterName, 'The plugin url (eg. file:/tmp/my-plugin.wasm) to direct this pipe to, if not specified, will be sent to all plugins, if specified and is not running, the plugin will be launched')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'The plugin configuration (note: the same plugin with different configuration is considered a different plugin for the purposes of determining the pipe destination)')
            [CompletionResult]::new('--plugin-configuration', '--plugin-configuration', [CompletionResultType]::ParameterName, 'The plugin configuration (note: the same plugin with different configuration is considered a different plugin for the purposes of determining the pipe destination)')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'If launching a plugin, should it be floating or not, defaults to floating')
            [CompletionResult]::new('--floating-plugin', '--floating-plugin', [CompletionResultType]::ParameterName, 'If launching a plugin, should it be floating or not, defaults to floating')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'If launching a plugin, launch it in-place (on top of the current pane)')
            [CompletionResult]::new('--in-place-plugin', '--in-place-plugin', [CompletionResultType]::ParameterName, 'If launching a plugin, launch it in-place (on top of the current pane)')
            [CompletionResult]::new('-w', '-w', [CompletionResultType]::ParameterName, 'If launching a plugin, specify its working directory')
            [CompletionResult]::new('--plugin-cwd', '--plugin-cwd', [CompletionResultType]::ParameterName, 'If launching a plugin, specify its working directory')
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'If launching a plugin, specify its pane title')
            [CompletionResult]::new('--plugin-title', '--plugin-title', [CompletionResultType]::ParameterName, 'If launching a plugin, specify its pane title')
            [CompletionResult]::new('--popup', '--popup', [CompletionResultType]::ParameterName, 'If launching a plugin, open it as a popup for the user looking at the calling pane (pane, center, mouse, cursor, top-left, top-right, bottom-left or bottom-right)')
            [CompletionResult]::new('--popup-outside-click', '--popup-outside-click', [CompletionResultType]::ParameterName, 'What a click outside the --popup does: block (ignore it) or close (close the popup) (e.g. --popup mouse --popup-outside-click close)')
            [CompletionResult]::new('-l', '-l', [CompletionResultType]::ParameterName, 'Launch a new plugin even if one is already running')
            [CompletionResult]::new('--force-launch-plugin', '--force-launch-plugin', [CompletionResultType]::ParameterName, 'Launch a new plugin even if one is already running')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'If launching a new plugin, skip cache and force-compile the plugin')
            [CompletionResult]::new('--skip-plugin-cache', '--skip-plugin-cache', [CompletionResultType]::ParameterName, 'If launching a new plugin, skip cache and force-compile the plugin')
            [CompletionResult]::new('--popup-no-focus', '--popup-no-focus', [CompletionResultType]::ParameterName, 'Open the --popup as an information popup that does not take key focus (e.g. --popup top-right --popup-no-focus)')
            [CompletionResult]::new('--popup-capture-all-keys', '--popup-capture-all-keys', [CompletionResultType]::ParameterName, 'Send every key to the --popup, including the ones bound to Zellij actions (e.g. --popup center --popup-capture-all-keys)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;pipe' {
            [CompletionResult]::new('-n', '-n', [CompletionResultType]::ParameterName, 'The name of the pipe')
            [CompletionResult]::new('--name', '--name', [CompletionResultType]::ParameterName, 'The name of the pipe')
            [CompletionResult]::new('-a', '-a', [CompletionResultType]::ParameterName, 'The args of the pipe')
            [CompletionResult]::new('--args', '--args', [CompletionResultType]::ParameterName, 'The args of the pipe')
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The plugin url (eg. file:/tmp/my-plugin.wasm) to direct this pipe to, if not specified, will be sent to all plugins, if specified and is not running, the plugin will be launched')
            [CompletionResult]::new('--plugin', '--plugin', [CompletionResultType]::ParameterName, 'The plugin url (eg. file:/tmp/my-plugin.wasm) to direct this pipe to, if not specified, will be sent to all plugins, if specified and is not running, the plugin will be launched')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'The plugin configuration (note: the same plugin with different configuration is considered a different plugin for the purposes of determining the pipe destination)')
            [CompletionResult]::new('--plugin-configuration', '--plugin-configuration', [CompletionResultType]::ParameterName, 'The plugin configuration (note: the same plugin with different configuration is considered a different plugin for the purposes of determining the pipe destination)')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'If launching a plugin, should it be floating or not, defaults to floating')
            [CompletionResult]::new('--floating-plugin', '--floating-plugin', [CompletionResultType]::ParameterName, 'If launching a plugin, should it be floating or not, defaults to floating')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'If launching a plugin, launch it in-place (on top of the current pane)')
            [CompletionResult]::new('--in-place-plugin', '--in-place-plugin', [CompletionResultType]::ParameterName, 'If launching a plugin, launch it in-place (on top of the current pane)')
            [CompletionResult]::new('-w', '-w', [CompletionResultType]::ParameterName, 'If launching a plugin, specify its working directory')
            [CompletionResult]::new('--plugin-cwd', '--plugin-cwd', [CompletionResultType]::ParameterName, 'If launching a plugin, specify its working directory')
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'If launching a plugin, specify its pane title')
            [CompletionResult]::new('--plugin-title', '--plugin-title', [CompletionResultType]::ParameterName, 'If launching a plugin, specify its pane title')
            [CompletionResult]::new('--popup', '--popup', [CompletionResultType]::ParameterName, 'If launching a plugin, open it as a popup for the user looking at the calling pane (pane, center, mouse, cursor, top-left, top-right, bottom-left or bottom-right)')
            [CompletionResult]::new('--popup-outside-click', '--popup-outside-click', [CompletionResultType]::ParameterName, 'What a click outside the --popup does: block (ignore it) or close (close the popup) (e.g. --popup mouse --popup-outside-click close)')
            [CompletionResult]::new('-l', '-l', [CompletionResultType]::ParameterName, 'Launch a new plugin even if one is already running')
            [CompletionResult]::new('--force-launch-plugin', '--force-launch-plugin', [CompletionResultType]::ParameterName, 'Launch a new plugin even if one is already running')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'If launching a new plugin, skip cache and force-compile the plugin')
            [CompletionResult]::new('--skip-plugin-cache', '--skip-plugin-cache', [CompletionResultType]::ParameterName, 'If launching a new plugin, skip cache and force-compile the plugin')
            [CompletionResult]::new('--popup-no-focus', '--popup-no-focus', [CompletionResultType]::ParameterName, 'Open the --popup as an information popup that does not take key focus (e.g. --popup top-right --popup-no-focus)')
            [CompletionResult]::new('--popup-capture-all-keys', '--popup-capture-all-keys', [CompletionResultType]::ParameterName, 'Send every key to the --popup, including the ones bound to Zellij actions (e.g. --popup center --popup-capture-all-keys)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;list-clients' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;list-clients' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;list-panes' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Include tab information (name, position, ID)')
            [CompletionResult]::new('--tab', '--tab', [CompletionResultType]::ParameterName, 'Include tab information (name, position, ID)')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Include running command information')
            [CompletionResult]::new('--command', '--command', [CompletionResultType]::ParameterName, 'Include running command information')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'Include pane state (focused, floating, exited, etc.)')
            [CompletionResult]::new('--state', '--state', [CompletionResultType]::ParameterName, 'Include pane state (focused, floating, exited, etc.)')
            [CompletionResult]::new('-g', '-g', [CompletionResultType]::ParameterName, 'Include geometry (position, size)')
            [CompletionResult]::new('--geometry', '--geometry', [CompletionResultType]::ParameterName, 'Include geometry (position, size)')
            [CompletionResult]::new('-a', '-a', [CompletionResultType]::ParameterName, 'Include all available fields')
            [CompletionResult]::new('--all', '--all', [CompletionResultType]::ParameterName, 'Include all available fields')
            [CompletionResult]::new('-j', '-j', [CompletionResultType]::ParameterName, 'Output as JSON')
            [CompletionResult]::new('--json', '--json', [CompletionResultType]::ParameterName, 'Output as JSON')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;ac;list-panes' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Include tab information (name, position, ID)')
            [CompletionResult]::new('--tab', '--tab', [CompletionResultType]::ParameterName, 'Include tab information (name, position, ID)')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Include running command information')
            [CompletionResult]::new('--command', '--command', [CompletionResultType]::ParameterName, 'Include running command information')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'Include pane state (focused, floating, exited, etc.)')
            [CompletionResult]::new('--state', '--state', [CompletionResultType]::ParameterName, 'Include pane state (focused, floating, exited, etc.)')
            [CompletionResult]::new('-g', '-g', [CompletionResultType]::ParameterName, 'Include geometry (position, size)')
            [CompletionResult]::new('--geometry', '--geometry', [CompletionResultType]::ParameterName, 'Include geometry (position, size)')
            [CompletionResult]::new('-a', '-a', [CompletionResultType]::ParameterName, 'Include all available fields')
            [CompletionResult]::new('--all', '--all', [CompletionResultType]::ParameterName, 'Include all available fields')
            [CompletionResult]::new('-j', '-j', [CompletionResultType]::ParameterName, 'Output as JSON')
            [CompletionResult]::new('--json', '--json', [CompletionResultType]::ParameterName, 'Output as JSON')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;action;list-tabs' {
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'Include state information (active, fullscreen, sync, floating visibility)')
            [CompletionResult]::new('--state', '--state', [CompletionResultType]::ParameterName, 'Include state information (active, fullscreen, sync, floating visibility)')
            [CompletionResult]::new('-d', '-d', [CompletionResultType]::ParameterName, 'Include dimension information (viewport, display area)')
            [CompletionResult]::new('--dimensions', '--dimensions', [CompletionResultType]::ParameterName, 'Include dimension information (viewport, display area)')
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Include pane counts')
            [CompletionResult]::new('--panes', '--panes', [CompletionResultType]::ParameterName, 'Include pane counts')
            [CompletionResult]::new('-l', '-l', [CompletionResultType]::ParameterName, 'Include layout information (swap layout name and dirty state)')
            [CompletionResult]::new('--layout', '--layout', [CompletionResultType]::ParameterName, 'Include layout information (swap layout name and dirty state)')
            [CompletionResult]::new('-a', '-a', [CompletionResultType]::ParameterName, 'Include all available fields')
            [CompletionResult]::new('--all', '--all', [CompletionResultType]::ParameterName, 'Include all available fields')
            [CompletionResult]::new('-j', '-j', [CompletionResultType]::ParameterName, 'Output as JSON')
            [CompletionResult]::new('--json', '--json', [CompletionResultType]::ParameterName, 'Output as JSON')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;ac;list-tabs' {
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'Include state information (active, fullscreen, sync, floating visibility)')
            [CompletionResult]::new('--state', '--state', [CompletionResultType]::ParameterName, 'Include state information (active, fullscreen, sync, floating visibility)')
            [CompletionResult]::new('-d', '-d', [CompletionResultType]::ParameterName, 'Include dimension information (viewport, display area)')
            [CompletionResult]::new('--dimensions', '--dimensions', [CompletionResultType]::ParameterName, 'Include dimension information (viewport, display area)')
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Include pane counts')
            [CompletionResult]::new('--panes', '--panes', [CompletionResultType]::ParameterName, 'Include pane counts')
            [CompletionResult]::new('-l', '-l', [CompletionResultType]::ParameterName, 'Include layout information (swap layout name and dirty state)')
            [CompletionResult]::new('--layout', '--layout', [CompletionResultType]::ParameterName, 'Include layout information (swap layout name and dirty state)')
            [CompletionResult]::new('-a', '-a', [CompletionResultType]::ParameterName, 'Include all available fields')
            [CompletionResult]::new('--all', '--all', [CompletionResultType]::ParameterName, 'Include all available fields')
            [CompletionResult]::new('-j', '-j', [CompletionResultType]::ParameterName, 'Output as JSON')
            [CompletionResult]::new('--json', '--json', [CompletionResultType]::ParameterName, 'Output as JSON')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;action;current-tab-info' {
            [CompletionResult]::new('-j', '-j', [CompletionResultType]::ParameterName, 'Output as JSON with full TabInfo')
            [CompletionResult]::new('--json', '--json', [CompletionResultType]::ParameterName, 'Output as JSON with full TabInfo')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;ac;current-tab-info' {
            [CompletionResult]::new('-j', '-j', [CompletionResultType]::ParameterName, 'Output as JSON with full TabInfo')
            [CompletionResult]::new('--json', '--json', [CompletionResultType]::ParameterName, 'Output as JSON with full TabInfo')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;action;toggle-pane-pinned' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;toggle-pane-pinned' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1, plugin_2, or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;toggle-mirror-resize' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;toggle-mirror-resize' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;mute-pane' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;mute-pane' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;ignore-pane-output' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;ignore-pane-output' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;watch-pane' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;watch-pane' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;mute-tab' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by its ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by its ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;mute-tab' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Target a specific tab by its ID')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by its ID')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;mute-session' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;mute-session' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;toggle-session' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;toggle-session' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;go-to-previous-session' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;go-to-previous-session' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;go-to-next-session' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;go-to-next-session' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;go-to-next-attention' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;go-to-next-attention' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;toggle-tray-icon' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;toggle-tray-icon' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;mark-pane-seen' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;mark-pane-seen' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Target a specific pane by ID (eg. terminal_1 or 3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;mark-all-seen' {
            [CompletionResult]::new('--this-session', '--this-session', [CompletionResultType]::ParameterName, 'Only mark the panes of the current session')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;mark-all-seen' {
            [CompletionResult]::new('--this-session', '--this-session', [CompletionResultType]::ParameterName, 'Only mark the panes of the current session')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;stack-panes' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;ac;stack-panes' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;action;change-floating-pane-coordinates' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the floating pane, eg.  terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the floating pane, eg.  terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('-x', '-x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--x', '--x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--y', '--y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--width', '--width', [CompletionResultType]::ParameterName, 'The width if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--height', '--height', [CompletionResultType]::ParameterName, 'The height if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--pinned', '--pinned', [CompletionResultType]::ParameterName, 'Whether to pin a floating pane so that it is always on top')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'change this pane to be with/without a border (warning: will make it impossible to move with the mouse if without a border)')
            [CompletionResult]::new('--borderless', '--borderless', [CompletionResultType]::ParameterName, 'change this pane to be with/without a border (warning: will make it impossible to move with the mouse if without a border)')
            [CompletionResult]::new('--border-style', '--border-style', [CompletionResultType]::ParameterName, 'Border line style, eg. "double" or "top:double,left:single,rounded"')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;change-floating-pane-coordinates' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the floating pane, eg.  terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the floating pane, eg.  terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('-x', '-x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--x', '--x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--y', '--y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--width', '--width', [CompletionResultType]::ParameterName, 'The width if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--height', '--height', [CompletionResultType]::ParameterName, 'The height if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--pinned', '--pinned', [CompletionResultType]::ParameterName, 'Whether to pin a floating pane so that it is always on top')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'change this pane to be with/without a border (warning: will make it impossible to move with the mouse if without a border)')
            [CompletionResult]::new('--borderless', '--borderless', [CompletionResultType]::ParameterName, 'change this pane to be with/without a border (warning: will make it impossible to move with the mouse if without a border)')
            [CompletionResult]::new('--border-style', '--border-style', [CompletionResultType]::ParameterName, 'Border line style, eg. "double" or "top:double,left:single,rounded"')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;toggle-pane-borderless' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;toggle-pane-borderless' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;set-pane-borderless' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'Whether the pane should be borderless (flag present) or bordered (flag absent)')
            [CompletionResult]::new('--borderless', '--borderless', [CompletionResultType]::ParameterName, 'Whether the pane should be borderless (flag present) or bordered (flag absent)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;set-pane-borderless' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'Whether the pane should be borderless (flag present) or bordered (flag absent)')
            [CompletionResult]::new('--borderless', '--borderless', [CompletionResultType]::ParameterName, 'Whether the pane should be borderless (flag present) or bordered (flag absent)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;set-pane-border-style' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--border-style', '--border-style', [CompletionResultType]::ParameterName, 'Border line style, eg. "double" or "top:double,left:single,rounded"')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;set-pane-border-style' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3)')
            [CompletionResult]::new('--border-style', '--border-style', [CompletionResultType]::ParameterName, 'Border line style, eg. "double" or "top:double,left:single,rounded"')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;detach' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;detach' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;set-dark-theme' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;set-dark-theme' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;set-light-theme' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;set-light-theme' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;toggle-theme' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;toggle-theme' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;dismiss-info-popups' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;dismiss-info-popups' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;open-context-menu' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;open-context-menu' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;switch-session' {
            [CompletionResult]::new('--tab-position', '--tab-position', [CompletionResultType]::ParameterName, 'Optional tab position to focus')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Optional pane ID to focus (eg. "terminal_1" for terminal pane with id 1, or "plugin_2" for plugin pane with id 2)')
            [CompletionResult]::new('-l', '-l', [CompletionResultType]::ParameterName, 'Layout to apply when switching to the session (relative paths start at layout-dir)')
            [CompletionResult]::new('--layout', '--layout', [CompletionResultType]::ParameterName, 'Layout to apply when switching to the session (relative paths start at layout-dir)')
            [CompletionResult]::new('--layout-string', '--layout-string', [CompletionResultType]::ParameterName, 'Raw KDL layout string to use directly')
            [CompletionResult]::new('--layout-dir', '--layout-dir', [CompletionResultType]::ParameterName, 'Default folder to look for layouts')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Change the working directory when switching')
            [CompletionResult]::new('--cwd', '--cwd', [CompletionResultType]::ParameterName, 'Change the working directory when switching')
            [CompletionResult]::new('--close-current', '--close-current', [CompletionResultType]::ParameterName, 'Close the current session after switching, if no command has been run in it and no other client is attached')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;switch-session' {
            [CompletionResult]::new('--tab-position', '--tab-position', [CompletionResultType]::ParameterName, 'Optional tab position to focus')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Optional pane ID to focus (eg. "terminal_1" for terminal pane with id 1, or "plugin_2" for plugin pane with id 2)')
            [CompletionResult]::new('-l', '-l', [CompletionResultType]::ParameterName, 'Layout to apply when switching to the session (relative paths start at layout-dir)')
            [CompletionResult]::new('--layout', '--layout', [CompletionResultType]::ParameterName, 'Layout to apply when switching to the session (relative paths start at layout-dir)')
            [CompletionResult]::new('--layout-string', '--layout-string', [CompletionResultType]::ParameterName, 'Raw KDL layout string to use directly')
            [CompletionResult]::new('--layout-dir', '--layout-dir', [CompletionResultType]::ParameterName, 'Default folder to look for layouts')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Change the working directory when switching')
            [CompletionResult]::new('--cwd', '--cwd', [CompletionResultType]::ParameterName, 'Change the working directory when switching')
            [CompletionResult]::new('--close-current', '--close-current', [CompletionResultType]::ParameterName, 'Close the current session after switching, if no command has been run in it and no other client is attached')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;set-pane-color' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3). Defaults to $ZELLIJ_PANE_ID if not provided')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3). Defaults to $ZELLIJ_PANE_ID if not provided')
            [CompletionResult]::new('--fg', '--fg', [CompletionResultType]::ParameterName, 'Foreground color (e.g. "#00e000", "rgb:00/e0/00")')
            [CompletionResult]::new('--bg', '--bg', [CompletionResultType]::ParameterName, 'Background color (e.g. "#001a3a", "rgb:00/1a/3a")')
            [CompletionResult]::new('--reset', '--reset', [CompletionResultType]::ParameterName, 'Reset pane colors to terminal defaults')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;set-pane-color' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3). Defaults to $ZELLIJ_PANE_ID if not provided')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the pane, eg. terminal_1, plugin_2 or 3 (equivalent to terminal_3). Defaults to $ZELLIJ_PANE_ID if not provided')
            [CompletionResult]::new('--fg', '--fg', [CompletionResultType]::ParameterName, 'Foreground color (e.g. "#00e000", "rgb:00/e0/00")')
            [CompletionResult]::new('--bg', '--bg', [CompletionResultType]::ParameterName, 'Background color (e.g. "#001a3a", "rgb:00/1a/3a")')
            [CompletionResult]::new('--reset', '--reset', [CompletionResultType]::ParameterName, 'Reset pane colors to terminal defaults')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;set-resurrect-command' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the terminal pane, eg. terminal_1 or 3 (equivalent to terminal_3). Defaults to $ZELLIJ_PANE_ID if not provided')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the terminal pane, eg. terminal_1 or 3 (equivalent to terminal_3). Defaults to $ZELLIJ_PANE_ID if not provided')
            [CompletionResult]::new('--cwd', '--cwd', [CompletionResultType]::ParameterName, 'Working directory to resurrect the pane in')
            [CompletionResult]::new('--clear', '--clear', [CompletionResultType]::ParameterName, 'Remove a previously set resurrect command')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ac;set-resurrect-command' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The pane_id of the terminal pane, eg. terminal_1 or 3 (equivalent to terminal_3). Defaults to $ZELLIJ_PANE_ID if not provided')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'The pane_id of the terminal pane, eg. terminal_1 or 3 (equivalent to terminal_3). Defaults to $ZELLIJ_PANE_ID if not provided')
            [CompletionResult]::new('--cwd', '--cwd', [CompletionResultType]::ParameterName, 'Working directory to resurrect the pane in')
            [CompletionResult]::new('--clear', '--clear', [CompletionResultType]::ParameterName, 'Remove a previously set resurrect command')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;action;help' {
            [CompletionResult]::new('write', 'write', [CompletionResultType]::ParameterValue, 'Write bytes to the terminal')
            [CompletionResult]::new('write-chars', 'write-chars', [CompletionResultType]::ParameterValue, 'Write characters to the terminal')
            [CompletionResult]::new('paste', 'paste', [CompletionResultType]::ParameterValue, 'Paste text to the terminal (using bracketed paste mode)')
            [CompletionResult]::new('send-keys', 'send-keys', [CompletionResultType]::ParameterValue, 'Send one or more keys to the terminal (e.g., "Ctrl a", "F1", "Alt Shift b")')
            [CompletionResult]::new('resize', 'resize', [CompletionResultType]::ParameterValue, '[increase|decrease] the focused panes area at the [left|down|up|right] border')
            [CompletionResult]::new('focus-next-pane', 'focus-next-pane', [CompletionResultType]::ParameterValue, 'Change focus to the next pane')
            [CompletionResult]::new('focus-previous-pane', 'focus-previous-pane', [CompletionResultType]::ParameterValue, 'Change focus to the previous pane')
            [CompletionResult]::new('focus-pane-id', 'focus-pane-id', [CompletionResultType]::ParameterValue, 'Focus a specific pane by its ID')
            [CompletionResult]::new('focus-last-pane', 'focus-last-pane', [CompletionResultType]::ParameterValue, 'Change focus to the last focused frame')
            [CompletionResult]::new('move-focus', 'move-focus', [CompletionResultType]::ParameterValue, 'Move the focused pane in the specified direction. [right|left|up|down]')
            [CompletionResult]::new('move-focus-or-tab', 'move-focus-or-tab', [CompletionResultType]::ParameterValue, 'Move focus to the pane or tab (if on screen edge) in the specified direction [right|left|up|down]')
            [CompletionResult]::new('move-pane', 'move-pane', [CompletionResultType]::ParameterValue, 'Change the location of the focused pane in the specified direction or rotate forwrads [right|left|up|down]')
            [CompletionResult]::new('move-pane-backwards', 'move-pane-backwards', [CompletionResultType]::ParameterValue, 'Rotate the location of the previous pane backwards')
            [CompletionResult]::new('clear', 'clear', [CompletionResultType]::ParameterValue, 'Clear all buffers for a focused pane')
            [CompletionResult]::new('dump-screen', 'dump-screen', [CompletionResultType]::ParameterValue, 'Dumps the viewport and optionally scrollback of a pane to a file or STDOUT')
            [CompletionResult]::new('dump-layout', 'dump-layout', [CompletionResultType]::ParameterValue, 'Dump current layout to stdout')
            [CompletionResult]::new('save-session', 'save-session', [CompletionResultType]::ParameterValue, 'Save the current session state to disk immediately')
            [CompletionResult]::new('edit-scrollback', 'edit-scrollback', [CompletionResultType]::ParameterValue, 'Open the pane scrollback in your default editor')
            [CompletionResult]::new('scroll-up', 'scroll-up', [CompletionResultType]::ParameterValue, 'Scroll up in the focused pane')
            [CompletionResult]::new('scroll-down', 'scroll-down', [CompletionResultType]::ParameterValue, 'Scroll down in focus pane')
            [CompletionResult]::new('scroll-to-bottom', 'scroll-to-bottom', [CompletionResultType]::ParameterValue, 'Scroll down to bottom in focus pane')
            [CompletionResult]::new('scroll-to-top', 'scroll-to-top', [CompletionResultType]::ParameterValue, 'Scroll up to top in focus pane')
            [CompletionResult]::new('page-scroll-up', 'page-scroll-up', [CompletionResultType]::ParameterValue, 'Scroll up one page in focus pane')
            [CompletionResult]::new('page-scroll-down', 'page-scroll-down', [CompletionResultType]::ParameterValue, 'Scroll down one page in focus pane')
            [CompletionResult]::new('half-page-scroll-up', 'half-page-scroll-up', [CompletionResultType]::ParameterValue, 'Scroll up half page in focus pane')
            [CompletionResult]::new('half-page-scroll-down', 'half-page-scroll-down', [CompletionResultType]::ParameterValue, 'Scroll down half page in focus pane')
            [CompletionResult]::new('toggle-fullscreen', 'toggle-fullscreen', [CompletionResultType]::ParameterValue, 'Toggle between fullscreen focus pane and normal layout')
            [CompletionResult]::new('toggle-no-ui-fullscreen', 'toggle-no-ui-fullscreen', [CompletionResultType]::ParameterValue, 'Toggle between fullscreen over the entire display (including the UI bars) and normal layout')
            [CompletionResult]::new('toggle-pane-frames', 'toggle-pane-frames', [CompletionResultType]::ParameterValue, 'Toggle frames around panes in the UI')
            [CompletionResult]::new('toggle-stack-list-orientation', 'toggle-stack-list-orientation', [CompletionResultType]::ParameterValue, 'Switch the focused stack between showing its titles in a column (vertical) and in a row (horizontal)')
            [CompletionResult]::new('set-pane-frame-style', 'set-pane-frame-style', [CompletionResultType]::ParameterValue, 'set-pane-frame-style')
            [CompletionResult]::new('toggle-bars', 'toggle-bars', [CompletionResultType]::ParameterValue, 'Show all bars if any are hidden, otherwise hide the named bars (all bars if none are named)')
            [CompletionResult]::new('hide-bars', 'hide-bars', [CompletionResultType]::ParameterValue, 'Hide the named bars (all bars if none are named) in every tab')
            [CompletionResult]::new('show-bars', 'show-bars', [CompletionResultType]::ParameterValue, 'Show all hidden bars')
            [CompletionResult]::new('toggle-active-sync-tab', 'toggle-active-sync-tab', [CompletionResultType]::ParameterValue, 'Toggle between sending text commands to all panes on the current tab and normal mode')
            [CompletionResult]::new('new-pane', 'new-pane', [CompletionResultType]::ParameterValue, 'Open a new pane in the specified direction [right|down] If no direction is specified, will try to use the biggest available space. Returns: Created pane ID (format: terminal_<id> or plugin_<id>)')
            [CompletionResult]::new('edit', 'edit', [CompletionResultType]::ParameterValue, 'Open the specified file in a new zellij pane with your default EDITOR Returns: Created pane ID (format: terminal_<id>)')
            [CompletionResult]::new('switch-mode', 'switch-mode', [CompletionResultType]::ParameterValue, 'Switch input mode of all connected clients [locked|pane|tab|resize|move|search|session]')
            [CompletionResult]::new('toggle-pane-embed-or-floating', 'toggle-pane-embed-or-floating', [CompletionResultType]::ParameterValue, 'Embed focused pane if floating or float focused pane if embedded')
            [CompletionResult]::new('toggle-floating-panes', 'toggle-floating-panes', [CompletionResultType]::ParameterValue, 'Toggle the visibility of all floating panes in the current Tab, open one if none exist')
            [CompletionResult]::new('show-floating-panes', 'show-floating-panes', [CompletionResultType]::ParameterValue, 'Show all floating panes in the specified tab (or active tab if tab_id is not provided)')
            [CompletionResult]::new('hide-floating-panes', 'hide-floating-panes', [CompletionResultType]::ParameterValue, 'Hide all floating panes in the specified tab (or active tab if tab_id is not provided)')
            [CompletionResult]::new('are-floating-panes-visible', 'are-floating-panes-visible', [CompletionResultType]::ParameterValue, 'Check if floating panes are visible in the specified tab (or active tab)')
            [CompletionResult]::new('close-pane', 'close-pane', [CompletionResultType]::ParameterValue, 'Close the focused pane')
            [CompletionResult]::new('rename-pane', 'rename-pane', [CompletionResultType]::ParameterValue, 'Renames the focused pane')
            [CompletionResult]::new('undo-rename-pane', 'undo-rename-pane', [CompletionResultType]::ParameterValue, 'Remove a previously set pane name')
            [CompletionResult]::new('go-to-next-tab', 'go-to-next-tab', [CompletionResultType]::ParameterValue, 'Go to the next tab')
            [CompletionResult]::new('go-to-previous-tab', 'go-to-previous-tab', [CompletionResultType]::ParameterValue, 'Go to the previous tab')
            [CompletionResult]::new('close-tab', 'close-tab', [CompletionResultType]::ParameterValue, 'Close the current tab')
            [CompletionResult]::new('go-to-tab', 'go-to-tab', [CompletionResultType]::ParameterValue, 'Go to tab with index [index]')
            [CompletionResult]::new('go-to-tab-name', 'go-to-tab-name', [CompletionResultType]::ParameterValue, 'Go to tab with name [name]')
            [CompletionResult]::new('rename-tab', 'rename-tab', [CompletionResultType]::ParameterValue, 'Renames the focused pane')
            [CompletionResult]::new('undo-rename-tab', 'undo-rename-tab', [CompletionResultType]::ParameterValue, 'Remove a previously set tab name')
            [CompletionResult]::new('go-to-tab-by-id', 'go-to-tab-by-id', [CompletionResultType]::ParameterValue, 'Go to tab with stable ID')
            [CompletionResult]::new('close-tab-by-id', 'close-tab-by-id', [CompletionResultType]::ParameterValue, 'Close tab with stable ID')
            [CompletionResult]::new('rename-tab-by-id', 'rename-tab-by-id', [CompletionResultType]::ParameterValue, 'Rename tab by stable ID')
            [CompletionResult]::new('new-tab', 'new-tab', [CompletionResultType]::ParameterValue, 'Create a new tab, optionally with a specified tab layout and name')
            [CompletionResult]::new('move-tab', 'move-tab', [CompletionResultType]::ParameterValue, 'Move the focused tab in the specified direction. [right|left]')
            [CompletionResult]::new('previous-swap-layout', 'previous-swap-layout', [CompletionResultType]::ParameterValue, 'previous-swap-layout')
            [CompletionResult]::new('next-swap-layout', 'next-swap-layout', [CompletionResultType]::ParameterValue, 'next-swap-layout')
            [CompletionResult]::new('apply-tiled-swap-layout', 'apply-tiled-swap-layout', [CompletionResultType]::ParameterValue, 'Apply the tiled swap layout with the given name, leaving floating pane visibility and focus untouched')
            [CompletionResult]::new('apply-floating-swap-layout', 'apply-floating-swap-layout', [CompletionResultType]::ParameterValue, 'Apply the floating swap layout with the given name, leaving floating pane visibility and focus untouched')
            [CompletionResult]::new('override-layout', 'override-layout', [CompletionResultType]::ParameterValue, 'Override the layout of the active tab')
            [CompletionResult]::new('query-tab-names', 'query-tab-names', [CompletionResultType]::ParameterValue, 'Query all tab names')
            [CompletionResult]::new('start-or-reload-plugin', 'start-or-reload-plugin', [CompletionResultType]::ParameterValue, 'start-or-reload-plugin')
            [CompletionResult]::new('launch-or-focus-plugin', 'launch-or-focus-plugin', [CompletionResultType]::ParameterValue, 'Returns: Plugin pane ID (format: plugin_<id>) when creating or focusing plugin')
            [CompletionResult]::new('launch-plugin', 'launch-plugin', [CompletionResultType]::ParameterValue, 'Returns: Plugin pane ID (format: plugin_<id>)')
            [CompletionResult]::new('rename-session', 'rename-session', [CompletionResultType]::ParameterValue, 'rename-session')
            [CompletionResult]::new('pipe', 'pipe', [CompletionResultType]::ParameterValue, 'Send data to one or more plugins, launch them if they are not running')
            [CompletionResult]::new('list-clients', 'list-clients', [CompletionResultType]::ParameterValue, 'list-clients')
            [CompletionResult]::new('list-panes', 'list-panes', [CompletionResultType]::ParameterValue, 'List all panes in the current session')
            [CompletionResult]::new('list-tabs', 'list-tabs', [CompletionResultType]::ParameterValue, 'List all tabs with their information')
            [CompletionResult]::new('current-tab-info', 'current-tab-info', [CompletionResultType]::ParameterValue, 'Get information about the currently active tab')
            [CompletionResult]::new('toggle-pane-pinned', 'toggle-pane-pinned', [CompletionResultType]::ParameterValue, 'toggle-pane-pinned')
            [CompletionResult]::new('toggle-mirror-resize', 'toggle-mirror-resize', [CompletionResultType]::ParameterValue, 'Toggle whether the live view in the focused plugin pane resizes the program of the pane it shows')
            [CompletionResult]::new('mute-pane', 'mute-pane', [CompletionResultType]::ParameterValue, 'Mute or unmute the attention status of a pane (the focused pane by default)')
            [CompletionResult]::new('ignore-pane-output', 'ignore-pane-output', [CompletionResultType]::ParameterValue, 'Stop or start reporting new output of a pane (the focused pane by default)')
            [CompletionResult]::new('watch-pane', 'watch-pane', [CompletionResultType]::ParameterValue, 'Watch a pane: notify each time its command finishes or its output goes quiet, until turned off again (toggles; the focused pane by default)')
            [CompletionResult]::new('mute-tab', 'mute-tab', [CompletionResultType]::ParameterValue, 'Mute or unmute the attention status of all panes in a tab (the active tab by default)')
            [CompletionResult]::new('mute-session', 'mute-session', [CompletionResultType]::ParameterValue, 'Mute or unmute the attention status of the whole session')
            [CompletionResult]::new('toggle-session', 'toggle-session', [CompletionResultType]::ParameterValue, 'Switch to the session this client was in before (run again to return), or to the next running session if there is none')
            [CompletionResult]::new('go-to-previous-session', 'go-to-previous-session', [CompletionResultType]::ParameterValue, 'Go back to the previous session in this client''s history')
            [CompletionResult]::new('go-to-next-session', 'go-to-next-session', [CompletionResultType]::ParameterValue, 'Go forward in this client''s session history')
            [CompletionResult]::new('go-to-next-attention', 'go-to-next-attention', [CompletionResultType]::ParameterValue, 'Jump to the next pane that needs attention in any session, switching session if needed')
            [CompletionResult]::new('toggle-tray-icon', 'toggle-tray-icon', [CompletionResultType]::ParameterValue, 'Show or hide the desktop app''s tray / menu-bar icon until the app restarts (sessions and notifications continue)')
            [CompletionResult]::new('mark-pane-seen', 'mark-pane-seen', [CompletionResultType]::ParameterValue, 'Mark a pane as seen, clearing past events (the focused pane by default)')
            [CompletionResult]::new('mark-all-seen', 'mark-all-seen', [CompletionResultType]::ParameterValue, 'Mark every pane of every running session as seen')
            [CompletionResult]::new('stack-panes', 'stack-panes', [CompletionResultType]::ParameterValue, 'Stack pane ids Ids are a space separated list of pane ids. They should either be in the form of `terminal_<int>` (eg. terminal_1), `plugin_<int>` (eg. plugin_1) or bare integers in which case they''ll be considered terminals (eg. 1 is the equivalent of terminal_1)')
            [CompletionResult]::new('change-floating-pane-coordinates', 'change-floating-pane-coordinates', [CompletionResultType]::ParameterValue, 'change-floating-pane-coordinates')
            [CompletionResult]::new('toggle-pane-borderless', 'toggle-pane-borderless', [CompletionResultType]::ParameterValue, 'toggle-pane-borderless')
            [CompletionResult]::new('set-pane-borderless', 'set-pane-borderless', [CompletionResultType]::ParameterValue, 'set-pane-borderless')
            [CompletionResult]::new('set-pane-border-style', 'set-pane-border-style', [CompletionResultType]::ParameterValue, 'Change the border line style of an existing pane')
            [CompletionResult]::new('detach', 'detach', [CompletionResultType]::ParameterValue, 'Detach from the current session')
            [CompletionResult]::new('set-dark-theme', 'set-dark-theme', [CompletionResultType]::ParameterValue, 'Switch the theme to dark (uses configured `theme_dark`)')
            [CompletionResult]::new('set-light-theme', 'set-light-theme', [CompletionResultType]::ParameterValue, 'Switch the theme to light (uses configured `theme_light`)')
            [CompletionResult]::new('toggle-theme', 'toggle-theme', [CompletionResultType]::ParameterValue, 'Toggle between dark and light themes (used configured `theme_dark` and `theme_light`)')
            [CompletionResult]::new('dismiss-info-popups', 'dismiss-info-popups', [CompletionResultType]::ParameterValue, 'Close the information popups (such as `zellij prompt notify`) shown to you')
            [CompletionResult]::new('open-context-menu', 'open-context-menu', [CompletionResultType]::ParameterValue, 'Open the right-click menu for the focused pane, at that pane''s position')
            [CompletionResult]::new('switch-session', 'switch-session', [CompletionResultType]::ParameterValue, 'Switch to a different session')
            [CompletionResult]::new('set-pane-color', 'set-pane-color', [CompletionResultType]::ParameterValue, 'Set the default foreground/background color of a pane')
            [CompletionResult]::new('set-resurrect-command', 'set-resurrect-command', [CompletionResultType]::ParameterValue, 'Set the command a terminal pane will be resurrected with, instead of the detected one. The command stays in effect until cleared with --clear or until the pane is closed')
            [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
            break
        }
        'zellij;action;help;write' {
            break
        }
        'zellij;action;help;write-chars' {
            break
        }
        'zellij;action;help;paste' {
            break
        }
        'zellij;action;help;send-keys' {
            break
        }
        'zellij;action;help;resize' {
            break
        }
        'zellij;action;help;focus-next-pane' {
            break
        }
        'zellij;action;help;focus-previous-pane' {
            break
        }
        'zellij;action;help;focus-pane-id' {
            break
        }
        'zellij;action;help;focus-last-pane' {
            break
        }
        'zellij;action;help;move-focus' {
            break
        }
        'zellij;action;help;move-focus-or-tab' {
            break
        }
        'zellij;action;help;move-pane' {
            break
        }
        'zellij;action;help;move-pane-backwards' {
            break
        }
        'zellij;action;help;clear' {
            break
        }
        'zellij;action;help;dump-screen' {
            break
        }
        'zellij;action;help;dump-layout' {
            break
        }
        'zellij;action;help;save-session' {
            break
        }
        'zellij;action;help;edit-scrollback' {
            break
        }
        'zellij;action;help;scroll-up' {
            break
        }
        'zellij;action;help;scroll-down' {
            break
        }
        'zellij;action;help;scroll-to-bottom' {
            break
        }
        'zellij;action;help;scroll-to-top' {
            break
        }
        'zellij;action;help;page-scroll-up' {
            break
        }
        'zellij;action;help;page-scroll-down' {
            break
        }
        'zellij;action;help;half-page-scroll-up' {
            break
        }
        'zellij;action;help;half-page-scroll-down' {
            break
        }
        'zellij;action;help;toggle-fullscreen' {
            break
        }
        'zellij;action;help;toggle-no-ui-fullscreen' {
            break
        }
        'zellij;action;help;toggle-pane-frames' {
            break
        }
        'zellij;action;help;toggle-stack-list-orientation' {
            break
        }
        'zellij;action;help;set-pane-frame-style' {
            break
        }
        'zellij;action;help;toggle-bars' {
            break
        }
        'zellij;action;help;hide-bars' {
            break
        }
        'zellij;action;help;show-bars' {
            break
        }
        'zellij;action;help;toggle-active-sync-tab' {
            break
        }
        'zellij;action;help;new-pane' {
            break
        }
        'zellij;action;help;edit' {
            break
        }
        'zellij;action;help;switch-mode' {
            break
        }
        'zellij;action;help;toggle-pane-embed-or-floating' {
            break
        }
        'zellij;action;help;toggle-floating-panes' {
            break
        }
        'zellij;action;help;show-floating-panes' {
            break
        }
        'zellij;action;help;hide-floating-panes' {
            break
        }
        'zellij;action;help;are-floating-panes-visible' {
            break
        }
        'zellij;action;help;close-pane' {
            break
        }
        'zellij;action;help;rename-pane' {
            break
        }
        'zellij;action;help;undo-rename-pane' {
            break
        }
        'zellij;action;help;go-to-next-tab' {
            break
        }
        'zellij;action;help;go-to-previous-tab' {
            break
        }
        'zellij;action;help;close-tab' {
            break
        }
        'zellij;action;help;go-to-tab' {
            break
        }
        'zellij;action;help;go-to-tab-name' {
            break
        }
        'zellij;action;help;rename-tab' {
            break
        }
        'zellij;action;help;undo-rename-tab' {
            break
        }
        'zellij;action;help;go-to-tab-by-id' {
            break
        }
        'zellij;action;help;close-tab-by-id' {
            break
        }
        'zellij;action;help;rename-tab-by-id' {
            break
        }
        'zellij;action;help;new-tab' {
            break
        }
        'zellij;action;help;move-tab' {
            break
        }
        'zellij;action;help;previous-swap-layout' {
            break
        }
        'zellij;action;help;next-swap-layout' {
            break
        }
        'zellij;action;help;apply-tiled-swap-layout' {
            break
        }
        'zellij;action;help;apply-floating-swap-layout' {
            break
        }
        'zellij;action;help;override-layout' {
            break
        }
        'zellij;action;help;query-tab-names' {
            break
        }
        'zellij;action;help;start-or-reload-plugin' {
            break
        }
        'zellij;action;help;launch-or-focus-plugin' {
            break
        }
        'zellij;action;help;launch-plugin' {
            break
        }
        'zellij;action;help;rename-session' {
            break
        }
        'zellij;action;help;pipe' {
            break
        }
        'zellij;action;help;list-clients' {
            break
        }
        'zellij;action;help;list-panes' {
            break
        }
        'zellij;action;help;list-tabs' {
            break
        }
        'zellij;action;help;current-tab-info' {
            break
        }
        'zellij;action;help;toggle-pane-pinned' {
            break
        }
        'zellij;action;help;toggle-mirror-resize' {
            break
        }
        'zellij;action;help;mute-pane' {
            break
        }
        'zellij;action;help;ignore-pane-output' {
            break
        }
        'zellij;action;help;watch-pane' {
            break
        }
        'zellij;action;help;mute-tab' {
            break
        }
        'zellij;action;help;mute-session' {
            break
        }
        'zellij;action;help;toggle-session' {
            break
        }
        'zellij;action;help;go-to-previous-session' {
            break
        }
        'zellij;action;help;go-to-next-session' {
            break
        }
        'zellij;action;help;go-to-next-attention' {
            break
        }
        'zellij;action;help;toggle-tray-icon' {
            break
        }
        'zellij;action;help;mark-pane-seen' {
            break
        }
        'zellij;action;help;mark-all-seen' {
            break
        }
        'zellij;action;help;stack-panes' {
            break
        }
        'zellij;action;help;change-floating-pane-coordinates' {
            break
        }
        'zellij;action;help;toggle-pane-borderless' {
            break
        }
        'zellij;action;help;set-pane-borderless' {
            break
        }
        'zellij;action;help;set-pane-border-style' {
            break
        }
        'zellij;action;help;detach' {
            break
        }
        'zellij;action;help;set-dark-theme' {
            break
        }
        'zellij;action;help;set-light-theme' {
            break
        }
        'zellij;action;help;toggle-theme' {
            break
        }
        'zellij;action;help;dismiss-info-popups' {
            break
        }
        'zellij;action;help;open-context-menu' {
            break
        }
        'zellij;action;help;switch-session' {
            break
        }
        'zellij;action;help;set-pane-color' {
            break
        }
        'zellij;action;help;set-resurrect-command' {
            break
        }
        'zellij;action;help;help' {
            break
        }
        'zellij;ac;help' {
            [CompletionResult]::new('write', 'write', [CompletionResultType]::ParameterValue, 'Write bytes to the terminal')
            [CompletionResult]::new('write-chars', 'write-chars', [CompletionResultType]::ParameterValue, 'Write characters to the terminal')
            [CompletionResult]::new('paste', 'paste', [CompletionResultType]::ParameterValue, 'Paste text to the terminal (using bracketed paste mode)')
            [CompletionResult]::new('send-keys', 'send-keys', [CompletionResultType]::ParameterValue, 'Send one or more keys to the terminal (e.g., "Ctrl a", "F1", "Alt Shift b")')
            [CompletionResult]::new('resize', 'resize', [CompletionResultType]::ParameterValue, '[increase|decrease] the focused panes area at the [left|down|up|right] border')
            [CompletionResult]::new('focus-next-pane', 'focus-next-pane', [CompletionResultType]::ParameterValue, 'Change focus to the next pane')
            [CompletionResult]::new('focus-previous-pane', 'focus-previous-pane', [CompletionResultType]::ParameterValue, 'Change focus to the previous pane')
            [CompletionResult]::new('focus-pane-id', 'focus-pane-id', [CompletionResultType]::ParameterValue, 'Focus a specific pane by its ID')
            [CompletionResult]::new('focus-last-pane', 'focus-last-pane', [CompletionResultType]::ParameterValue, 'Change focus to the last focused frame')
            [CompletionResult]::new('move-focus', 'move-focus', [CompletionResultType]::ParameterValue, 'Move the focused pane in the specified direction. [right|left|up|down]')
            [CompletionResult]::new('move-focus-or-tab', 'move-focus-or-tab', [CompletionResultType]::ParameterValue, 'Move focus to the pane or tab (if on screen edge) in the specified direction [right|left|up|down]')
            [CompletionResult]::new('move-pane', 'move-pane', [CompletionResultType]::ParameterValue, 'Change the location of the focused pane in the specified direction or rotate forwrads [right|left|up|down]')
            [CompletionResult]::new('move-pane-backwards', 'move-pane-backwards', [CompletionResultType]::ParameterValue, 'Rotate the location of the previous pane backwards')
            [CompletionResult]::new('clear', 'clear', [CompletionResultType]::ParameterValue, 'Clear all buffers for a focused pane')
            [CompletionResult]::new('dump-screen', 'dump-screen', [CompletionResultType]::ParameterValue, 'Dumps the viewport and optionally scrollback of a pane to a file or STDOUT')
            [CompletionResult]::new('dump-layout', 'dump-layout', [CompletionResultType]::ParameterValue, 'Dump current layout to stdout')
            [CompletionResult]::new('save-session', 'save-session', [CompletionResultType]::ParameterValue, 'Save the current session state to disk immediately')
            [CompletionResult]::new('edit-scrollback', 'edit-scrollback', [CompletionResultType]::ParameterValue, 'Open the pane scrollback in your default editor')
            [CompletionResult]::new('scroll-up', 'scroll-up', [CompletionResultType]::ParameterValue, 'Scroll up in the focused pane')
            [CompletionResult]::new('scroll-down', 'scroll-down', [CompletionResultType]::ParameterValue, 'Scroll down in focus pane')
            [CompletionResult]::new('scroll-to-bottom', 'scroll-to-bottom', [CompletionResultType]::ParameterValue, 'Scroll down to bottom in focus pane')
            [CompletionResult]::new('scroll-to-top', 'scroll-to-top', [CompletionResultType]::ParameterValue, 'Scroll up to top in focus pane')
            [CompletionResult]::new('page-scroll-up', 'page-scroll-up', [CompletionResultType]::ParameterValue, 'Scroll up one page in focus pane')
            [CompletionResult]::new('page-scroll-down', 'page-scroll-down', [CompletionResultType]::ParameterValue, 'Scroll down one page in focus pane')
            [CompletionResult]::new('half-page-scroll-up', 'half-page-scroll-up', [CompletionResultType]::ParameterValue, 'Scroll up half page in focus pane')
            [CompletionResult]::new('half-page-scroll-down', 'half-page-scroll-down', [CompletionResultType]::ParameterValue, 'Scroll down half page in focus pane')
            [CompletionResult]::new('toggle-fullscreen', 'toggle-fullscreen', [CompletionResultType]::ParameterValue, 'Toggle between fullscreen focus pane and normal layout')
            [CompletionResult]::new('toggle-no-ui-fullscreen', 'toggle-no-ui-fullscreen', [CompletionResultType]::ParameterValue, 'Toggle between fullscreen over the entire display (including the UI bars) and normal layout')
            [CompletionResult]::new('toggle-pane-frames', 'toggle-pane-frames', [CompletionResultType]::ParameterValue, 'Toggle frames around panes in the UI')
            [CompletionResult]::new('toggle-stack-list-orientation', 'toggle-stack-list-orientation', [CompletionResultType]::ParameterValue, 'Switch the focused stack between showing its titles in a column (vertical) and in a row (horizontal)')
            [CompletionResult]::new('set-pane-frame-style', 'set-pane-frame-style', [CompletionResultType]::ParameterValue, 'set-pane-frame-style')
            [CompletionResult]::new('toggle-bars', 'toggle-bars', [CompletionResultType]::ParameterValue, 'Show all bars if any are hidden, otherwise hide the named bars (all bars if none are named)')
            [CompletionResult]::new('hide-bars', 'hide-bars', [CompletionResultType]::ParameterValue, 'Hide the named bars (all bars if none are named) in every tab')
            [CompletionResult]::new('show-bars', 'show-bars', [CompletionResultType]::ParameterValue, 'Show all hidden bars')
            [CompletionResult]::new('toggle-active-sync-tab', 'toggle-active-sync-tab', [CompletionResultType]::ParameterValue, 'Toggle between sending text commands to all panes on the current tab and normal mode')
            [CompletionResult]::new('new-pane', 'new-pane', [CompletionResultType]::ParameterValue, 'Open a new pane in the specified direction [right|down] If no direction is specified, will try to use the biggest available space. Returns: Created pane ID (format: terminal_<id> or plugin_<id>)')
            [CompletionResult]::new('edit', 'edit', [CompletionResultType]::ParameterValue, 'Open the specified file in a new zellij pane with your default EDITOR Returns: Created pane ID (format: terminal_<id>)')
            [CompletionResult]::new('switch-mode', 'switch-mode', [CompletionResultType]::ParameterValue, 'Switch input mode of all connected clients [locked|pane|tab|resize|move|search|session]')
            [CompletionResult]::new('toggle-pane-embed-or-floating', 'toggle-pane-embed-or-floating', [CompletionResultType]::ParameterValue, 'Embed focused pane if floating or float focused pane if embedded')
            [CompletionResult]::new('toggle-floating-panes', 'toggle-floating-panes', [CompletionResultType]::ParameterValue, 'Toggle the visibility of all floating panes in the current Tab, open one if none exist')
            [CompletionResult]::new('show-floating-panes', 'show-floating-panes', [CompletionResultType]::ParameterValue, 'Show all floating panes in the specified tab (or active tab if tab_id is not provided)')
            [CompletionResult]::new('hide-floating-panes', 'hide-floating-panes', [CompletionResultType]::ParameterValue, 'Hide all floating panes in the specified tab (or active tab if tab_id is not provided)')
            [CompletionResult]::new('are-floating-panes-visible', 'are-floating-panes-visible', [CompletionResultType]::ParameterValue, 'Check if floating panes are visible in the specified tab (or active tab)')
            [CompletionResult]::new('close-pane', 'close-pane', [CompletionResultType]::ParameterValue, 'Close the focused pane')
            [CompletionResult]::new('rename-pane', 'rename-pane', [CompletionResultType]::ParameterValue, 'Renames the focused pane')
            [CompletionResult]::new('undo-rename-pane', 'undo-rename-pane', [CompletionResultType]::ParameterValue, 'Remove a previously set pane name')
            [CompletionResult]::new('go-to-next-tab', 'go-to-next-tab', [CompletionResultType]::ParameterValue, 'Go to the next tab')
            [CompletionResult]::new('go-to-previous-tab', 'go-to-previous-tab', [CompletionResultType]::ParameterValue, 'Go to the previous tab')
            [CompletionResult]::new('close-tab', 'close-tab', [CompletionResultType]::ParameterValue, 'Close the current tab')
            [CompletionResult]::new('go-to-tab', 'go-to-tab', [CompletionResultType]::ParameterValue, 'Go to tab with index [index]')
            [CompletionResult]::new('go-to-tab-name', 'go-to-tab-name', [CompletionResultType]::ParameterValue, 'Go to tab with name [name]')
            [CompletionResult]::new('rename-tab', 'rename-tab', [CompletionResultType]::ParameterValue, 'Renames the focused pane')
            [CompletionResult]::new('undo-rename-tab', 'undo-rename-tab', [CompletionResultType]::ParameterValue, 'Remove a previously set tab name')
            [CompletionResult]::new('go-to-tab-by-id', 'go-to-tab-by-id', [CompletionResultType]::ParameterValue, 'Go to tab with stable ID')
            [CompletionResult]::new('close-tab-by-id', 'close-tab-by-id', [CompletionResultType]::ParameterValue, 'Close tab with stable ID')
            [CompletionResult]::new('rename-tab-by-id', 'rename-tab-by-id', [CompletionResultType]::ParameterValue, 'Rename tab by stable ID')
            [CompletionResult]::new('new-tab', 'new-tab', [CompletionResultType]::ParameterValue, 'Create a new tab, optionally with a specified tab layout and name')
            [CompletionResult]::new('move-tab', 'move-tab', [CompletionResultType]::ParameterValue, 'Move the focused tab in the specified direction. [right|left]')
            [CompletionResult]::new('previous-swap-layout', 'previous-swap-layout', [CompletionResultType]::ParameterValue, 'previous-swap-layout')
            [CompletionResult]::new('next-swap-layout', 'next-swap-layout', [CompletionResultType]::ParameterValue, 'next-swap-layout')
            [CompletionResult]::new('apply-tiled-swap-layout', 'apply-tiled-swap-layout', [CompletionResultType]::ParameterValue, 'Apply the tiled swap layout with the given name, leaving floating pane visibility and focus untouched')
            [CompletionResult]::new('apply-floating-swap-layout', 'apply-floating-swap-layout', [CompletionResultType]::ParameterValue, 'Apply the floating swap layout with the given name, leaving floating pane visibility and focus untouched')
            [CompletionResult]::new('override-layout', 'override-layout', [CompletionResultType]::ParameterValue, 'Override the layout of the active tab')
            [CompletionResult]::new('query-tab-names', 'query-tab-names', [CompletionResultType]::ParameterValue, 'Query all tab names')
            [CompletionResult]::new('start-or-reload-plugin', 'start-or-reload-plugin', [CompletionResultType]::ParameterValue, 'start-or-reload-plugin')
            [CompletionResult]::new('launch-or-focus-plugin', 'launch-or-focus-plugin', [CompletionResultType]::ParameterValue, 'Returns: Plugin pane ID (format: plugin_<id>) when creating or focusing plugin')
            [CompletionResult]::new('launch-plugin', 'launch-plugin', [CompletionResultType]::ParameterValue, 'Returns: Plugin pane ID (format: plugin_<id>)')
            [CompletionResult]::new('rename-session', 'rename-session', [CompletionResultType]::ParameterValue, 'rename-session')
            [CompletionResult]::new('pipe', 'pipe', [CompletionResultType]::ParameterValue, 'Send data to one or more plugins, launch them if they are not running')
            [CompletionResult]::new('list-clients', 'list-clients', [CompletionResultType]::ParameterValue, 'list-clients')
            [CompletionResult]::new('list-panes', 'list-panes', [CompletionResultType]::ParameterValue, 'List all panes in the current session')
            [CompletionResult]::new('list-tabs', 'list-tabs', [CompletionResultType]::ParameterValue, 'List all tabs with their information')
            [CompletionResult]::new('current-tab-info', 'current-tab-info', [CompletionResultType]::ParameterValue, 'Get information about the currently active tab')
            [CompletionResult]::new('toggle-pane-pinned', 'toggle-pane-pinned', [CompletionResultType]::ParameterValue, 'toggle-pane-pinned')
            [CompletionResult]::new('toggle-mirror-resize', 'toggle-mirror-resize', [CompletionResultType]::ParameterValue, 'Toggle whether the live view in the focused plugin pane resizes the program of the pane it shows')
            [CompletionResult]::new('mute-pane', 'mute-pane', [CompletionResultType]::ParameterValue, 'Mute or unmute the attention status of a pane (the focused pane by default)')
            [CompletionResult]::new('ignore-pane-output', 'ignore-pane-output', [CompletionResultType]::ParameterValue, 'Stop or start reporting new output of a pane (the focused pane by default)')
            [CompletionResult]::new('watch-pane', 'watch-pane', [CompletionResultType]::ParameterValue, 'Watch a pane: notify each time its command finishes or its output goes quiet, until turned off again (toggles; the focused pane by default)')
            [CompletionResult]::new('mute-tab', 'mute-tab', [CompletionResultType]::ParameterValue, 'Mute or unmute the attention status of all panes in a tab (the active tab by default)')
            [CompletionResult]::new('mute-session', 'mute-session', [CompletionResultType]::ParameterValue, 'Mute or unmute the attention status of the whole session')
            [CompletionResult]::new('toggle-session', 'toggle-session', [CompletionResultType]::ParameterValue, 'Switch to the session this client was in before (run again to return), or to the next running session if there is none')
            [CompletionResult]::new('go-to-previous-session', 'go-to-previous-session', [CompletionResultType]::ParameterValue, 'Go back to the previous session in this client''s history')
            [CompletionResult]::new('go-to-next-session', 'go-to-next-session', [CompletionResultType]::ParameterValue, 'Go forward in this client''s session history')
            [CompletionResult]::new('go-to-next-attention', 'go-to-next-attention', [CompletionResultType]::ParameterValue, 'Jump to the next pane that needs attention in any session, switching session if needed')
            [CompletionResult]::new('toggle-tray-icon', 'toggle-tray-icon', [CompletionResultType]::ParameterValue, 'Show or hide the desktop app''s tray / menu-bar icon until the app restarts (sessions and notifications continue)')
            [CompletionResult]::new('mark-pane-seen', 'mark-pane-seen', [CompletionResultType]::ParameterValue, 'Mark a pane as seen, clearing past events (the focused pane by default)')
            [CompletionResult]::new('mark-all-seen', 'mark-all-seen', [CompletionResultType]::ParameterValue, 'Mark every pane of every running session as seen')
            [CompletionResult]::new('stack-panes', 'stack-panes', [CompletionResultType]::ParameterValue, 'Stack pane ids Ids are a space separated list of pane ids. They should either be in the form of `terminal_<int>` (eg. terminal_1), `plugin_<int>` (eg. plugin_1) or bare integers in which case they''ll be considered terminals (eg. 1 is the equivalent of terminal_1)')
            [CompletionResult]::new('change-floating-pane-coordinates', 'change-floating-pane-coordinates', [CompletionResultType]::ParameterValue, 'change-floating-pane-coordinates')
            [CompletionResult]::new('toggle-pane-borderless', 'toggle-pane-borderless', [CompletionResultType]::ParameterValue, 'toggle-pane-borderless')
            [CompletionResult]::new('set-pane-borderless', 'set-pane-borderless', [CompletionResultType]::ParameterValue, 'set-pane-borderless')
            [CompletionResult]::new('set-pane-border-style', 'set-pane-border-style', [CompletionResultType]::ParameterValue, 'Change the border line style of an existing pane')
            [CompletionResult]::new('detach', 'detach', [CompletionResultType]::ParameterValue, 'Detach from the current session')
            [CompletionResult]::new('set-dark-theme', 'set-dark-theme', [CompletionResultType]::ParameterValue, 'Switch the theme to dark (uses configured `theme_dark`)')
            [CompletionResult]::new('set-light-theme', 'set-light-theme', [CompletionResultType]::ParameterValue, 'Switch the theme to light (uses configured `theme_light`)')
            [CompletionResult]::new('toggle-theme', 'toggle-theme', [CompletionResultType]::ParameterValue, 'Toggle between dark and light themes (used configured `theme_dark` and `theme_light`)')
            [CompletionResult]::new('dismiss-info-popups', 'dismiss-info-popups', [CompletionResultType]::ParameterValue, 'Close the information popups (such as `zellij prompt notify`) shown to you')
            [CompletionResult]::new('open-context-menu', 'open-context-menu', [CompletionResultType]::ParameterValue, 'Open the right-click menu for the focused pane, at that pane''s position')
            [CompletionResult]::new('switch-session', 'switch-session', [CompletionResultType]::ParameterValue, 'Switch to a different session')
            [CompletionResult]::new('set-pane-color', 'set-pane-color', [CompletionResultType]::ParameterValue, 'Set the default foreground/background color of a pane')
            [CompletionResult]::new('set-resurrect-command', 'set-resurrect-command', [CompletionResultType]::ParameterValue, 'Set the command a terminal pane will be resurrected with, instead of the detected one. The command stays in effect until cleared with --clear or until the pane is closed')
            [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
            break
        }
        'zellij;ac;help;write' {
            break
        }
        'zellij;ac;help;write-chars' {
            break
        }
        'zellij;ac;help;paste' {
            break
        }
        'zellij;ac;help;send-keys' {
            break
        }
        'zellij;ac;help;resize' {
            break
        }
        'zellij;ac;help;focus-next-pane' {
            break
        }
        'zellij;ac;help;focus-previous-pane' {
            break
        }
        'zellij;ac;help;focus-pane-id' {
            break
        }
        'zellij;ac;help;focus-last-pane' {
            break
        }
        'zellij;ac;help;move-focus' {
            break
        }
        'zellij;ac;help;move-focus-or-tab' {
            break
        }
        'zellij;ac;help;move-pane' {
            break
        }
        'zellij;ac;help;move-pane-backwards' {
            break
        }
        'zellij;ac;help;clear' {
            break
        }
        'zellij;ac;help;dump-screen' {
            break
        }
        'zellij;ac;help;dump-layout' {
            break
        }
        'zellij;ac;help;save-session' {
            break
        }
        'zellij;ac;help;edit-scrollback' {
            break
        }
        'zellij;ac;help;scroll-up' {
            break
        }
        'zellij;ac;help;scroll-down' {
            break
        }
        'zellij;ac;help;scroll-to-bottom' {
            break
        }
        'zellij;ac;help;scroll-to-top' {
            break
        }
        'zellij;ac;help;page-scroll-up' {
            break
        }
        'zellij;ac;help;page-scroll-down' {
            break
        }
        'zellij;ac;help;half-page-scroll-up' {
            break
        }
        'zellij;ac;help;half-page-scroll-down' {
            break
        }
        'zellij;ac;help;toggle-fullscreen' {
            break
        }
        'zellij;ac;help;toggle-no-ui-fullscreen' {
            break
        }
        'zellij;ac;help;toggle-pane-frames' {
            break
        }
        'zellij;ac;help;toggle-stack-list-orientation' {
            break
        }
        'zellij;ac;help;set-pane-frame-style' {
            break
        }
        'zellij;ac;help;toggle-bars' {
            break
        }
        'zellij;ac;help;hide-bars' {
            break
        }
        'zellij;ac;help;show-bars' {
            break
        }
        'zellij;ac;help;toggle-active-sync-tab' {
            break
        }
        'zellij;ac;help;new-pane' {
            break
        }
        'zellij;ac;help;edit' {
            break
        }
        'zellij;ac;help;switch-mode' {
            break
        }
        'zellij;ac;help;toggle-pane-embed-or-floating' {
            break
        }
        'zellij;ac;help;toggle-floating-panes' {
            break
        }
        'zellij;ac;help;show-floating-panes' {
            break
        }
        'zellij;ac;help;hide-floating-panes' {
            break
        }
        'zellij;ac;help;are-floating-panes-visible' {
            break
        }
        'zellij;ac;help;close-pane' {
            break
        }
        'zellij;ac;help;rename-pane' {
            break
        }
        'zellij;ac;help;undo-rename-pane' {
            break
        }
        'zellij;ac;help;go-to-next-tab' {
            break
        }
        'zellij;ac;help;go-to-previous-tab' {
            break
        }
        'zellij;ac;help;close-tab' {
            break
        }
        'zellij;ac;help;go-to-tab' {
            break
        }
        'zellij;ac;help;go-to-tab-name' {
            break
        }
        'zellij;ac;help;rename-tab' {
            break
        }
        'zellij;ac;help;undo-rename-tab' {
            break
        }
        'zellij;ac;help;go-to-tab-by-id' {
            break
        }
        'zellij;ac;help;close-tab-by-id' {
            break
        }
        'zellij;ac;help;rename-tab-by-id' {
            break
        }
        'zellij;ac;help;new-tab' {
            break
        }
        'zellij;ac;help;move-tab' {
            break
        }
        'zellij;ac;help;previous-swap-layout' {
            break
        }
        'zellij;ac;help;next-swap-layout' {
            break
        }
        'zellij;ac;help;apply-tiled-swap-layout' {
            break
        }
        'zellij;ac;help;apply-floating-swap-layout' {
            break
        }
        'zellij;ac;help;override-layout' {
            break
        }
        'zellij;ac;help;query-tab-names' {
            break
        }
        'zellij;ac;help;start-or-reload-plugin' {
            break
        }
        'zellij;ac;help;launch-or-focus-plugin' {
            break
        }
        'zellij;ac;help;launch-plugin' {
            break
        }
        'zellij;ac;help;rename-session' {
            break
        }
        'zellij;ac;help;pipe' {
            break
        }
        'zellij;ac;help;list-clients' {
            break
        }
        'zellij;ac;help;list-panes' {
            break
        }
        'zellij;ac;help;list-tabs' {
            break
        }
        'zellij;ac;help;current-tab-info' {
            break
        }
        'zellij;ac;help;toggle-pane-pinned' {
            break
        }
        'zellij;ac;help;toggle-mirror-resize' {
            break
        }
        'zellij;ac;help;mute-pane' {
            break
        }
        'zellij;ac;help;ignore-pane-output' {
            break
        }
        'zellij;ac;help;watch-pane' {
            break
        }
        'zellij;ac;help;mute-tab' {
            break
        }
        'zellij;ac;help;mute-session' {
            break
        }
        'zellij;ac;help;toggle-session' {
            break
        }
        'zellij;ac;help;go-to-previous-session' {
            break
        }
        'zellij;ac;help;go-to-next-session' {
            break
        }
        'zellij;ac;help;go-to-next-attention' {
            break
        }
        'zellij;ac;help;toggle-tray-icon' {
            break
        }
        'zellij;ac;help;mark-pane-seen' {
            break
        }
        'zellij;ac;help;mark-all-seen' {
            break
        }
        'zellij;ac;help;stack-panes' {
            break
        }
        'zellij;ac;help;change-floating-pane-coordinates' {
            break
        }
        'zellij;ac;help;toggle-pane-borderless' {
            break
        }
        'zellij;ac;help;set-pane-borderless' {
            break
        }
        'zellij;ac;help;set-pane-border-style' {
            break
        }
        'zellij;ac;help;detach' {
            break
        }
        'zellij;ac;help;set-dark-theme' {
            break
        }
        'zellij;ac;help;set-light-theme' {
            break
        }
        'zellij;ac;help;toggle-theme' {
            break
        }
        'zellij;ac;help;dismiss-info-popups' {
            break
        }
        'zellij;ac;help;open-context-menu' {
            break
        }
        'zellij;ac;help;switch-session' {
            break
        }
        'zellij;ac;help;set-pane-color' {
            break
        }
        'zellij;ac;help;set-resurrect-command' {
            break
        }
        'zellij;ac;help;help' {
            break
        }
        'zellij;list-sessions' {
            [CompletionResult]::new('-n', '-n', [CompletionResultType]::ParameterName, 'Do not add colors and formatting to the list (useful for parsing)')
            [CompletionResult]::new('--no-formatting', '--no-formatting', [CompletionResultType]::ParameterName, 'Do not add colors and formatting to the list (useful for parsing)')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'Print just the session name')
            [CompletionResult]::new('--short', '--short', [CompletionResultType]::ParameterName, 'Print just the session name')
            [CompletionResult]::new('-r', '-r', [CompletionResultType]::ParameterName, 'List the sessions in reverse order (default is ascending order)')
            [CompletionResult]::new('--reverse', '--reverse', [CompletionResultType]::ParameterName, 'List the sessions in reverse order (default is ascending order)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ls' {
            [CompletionResult]::new('-n', '-n', [CompletionResultType]::ParameterName, 'Do not add colors and formatting to the list (useful for parsing)')
            [CompletionResult]::new('--no-formatting', '--no-formatting', [CompletionResultType]::ParameterName, 'Do not add colors and formatting to the list (useful for parsing)')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'Print just the session name')
            [CompletionResult]::new('--short', '--short', [CompletionResultType]::ParameterName, 'Print just the session name')
            [CompletionResult]::new('-r', '-r', [CompletionResultType]::ParameterName, 'List the sessions in reverse order (default is ascending order)')
            [CompletionResult]::new('--reverse', '--reverse', [CompletionResultType]::ParameterName, 'List the sessions in reverse order (default is ascending order)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;list-aliases' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;la' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;attach' {
            [CompletionResult]::new('--index', '--index', [CompletionResultType]::ParameterName, 'Number of the session index in the active sessions ordered creation date')
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Authentication token for remote sessions')
            [CompletionResult]::new('--token', '--token', [CompletionResultType]::ParameterName, 'Authentication token for remote sessions')
            [CompletionResult]::new('--ca-cert', '--ca-cert', [CompletionResultType]::ParameterName, 'Path to a custom CA certificate (PEM format) for verifying the remote server')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Create a session if one does not exist')
            [CompletionResult]::new('--create', '--create', [CompletionResultType]::ParameterName, 'Create a session if one does not exist')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'If resurrecting a dead session, immediately run all its commands on startup')
            [CompletionResult]::new('--force-run-commands', '--force-run-commands', [CompletionResultType]::ParameterName, 'If resurrecting a dead session, immediately run all its commands on startup')
            [CompletionResult]::new('-r', '-r', [CompletionResultType]::ParameterName, 'Save session for automatic re-authentication (4 weeks)')
            [CompletionResult]::new('--remember', '--remember', [CompletionResultType]::ParameterName, 'Save session for automatic re-authentication (4 weeks)')
            [CompletionResult]::new('--forget', '--forget', [CompletionResultType]::ParameterName, 'Delete saved session before connecting')
            [CompletionResult]::new('--insecure', '--insecure', [CompletionResultType]::ParameterName, 'Skip TLS certificate validation (DANGEROUS — development only)')
            [CompletionResult]::new('--close-on-exit', '--close-on-exit', [CompletionResultType]::ParameterName, 'Close the initial command''s pane immediately when it exits')
            [CompletionResult]::new('--start-suspended', '--start-suspended', [CompletionResultType]::ParameterName, 'Start the initial command suspended, only running it after you first press ENTER')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'Create a detached session in the background if one does not exist')
            [CompletionResult]::new('--create-background', '--create-background', [CompletionResultType]::ParameterName, 'Create a detached session in the background if one does not exist')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('options', 'options', [CompletionResultType]::ParameterValue, 'Change the behaviour of zellij')
            [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
            break
        }
        'zellij;a' {
            [CompletionResult]::new('--index', '--index', [CompletionResultType]::ParameterName, 'Number of the session index in the active sessions ordered creation date')
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Authentication token for remote sessions')
            [CompletionResult]::new('--token', '--token', [CompletionResultType]::ParameterName, 'Authentication token for remote sessions')
            [CompletionResult]::new('--ca-cert', '--ca-cert', [CompletionResultType]::ParameterName, 'Path to a custom CA certificate (PEM format) for verifying the remote server')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Create a session if one does not exist')
            [CompletionResult]::new('--create', '--create', [CompletionResultType]::ParameterName, 'Create a session if one does not exist')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'If resurrecting a dead session, immediately run all its commands on startup')
            [CompletionResult]::new('--force-run-commands', '--force-run-commands', [CompletionResultType]::ParameterName, 'If resurrecting a dead session, immediately run all its commands on startup')
            [CompletionResult]::new('-r', '-r', [CompletionResultType]::ParameterName, 'Save session for automatic re-authentication (4 weeks)')
            [CompletionResult]::new('--remember', '--remember', [CompletionResultType]::ParameterName, 'Save session for automatic re-authentication (4 weeks)')
            [CompletionResult]::new('--forget', '--forget', [CompletionResultType]::ParameterName, 'Delete saved session before connecting')
            [CompletionResult]::new('--insecure', '--insecure', [CompletionResultType]::ParameterName, 'Skip TLS certificate validation (DANGEROUS — development only)')
            [CompletionResult]::new('--close-on-exit', '--close-on-exit', [CompletionResultType]::ParameterName, 'Close the initial command''s pane immediately when it exits')
            [CompletionResult]::new('--start-suspended', '--start-suspended', [CompletionResultType]::ParameterName, 'Start the initial command suspended, only running it after you first press ENTER')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'Create a detached session in the background if one does not exist')
            [CompletionResult]::new('--create-background', '--create-background', [CompletionResultType]::ParameterName, 'Create a detached session in the background if one does not exist')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('options', 'options', [CompletionResultType]::ParameterValue, 'Change the behaviour of zellij')
            [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
            break
        }
        'zellij;attach;options' {
            [CompletionResult]::new('--simplified-ui', '--simplified-ui', [CompletionResultType]::ParameterName, 'Allow plugins to use a more simplified layout that is compatible with more fonts (true or false)')
            [CompletionResult]::new('--theme', '--theme', [CompletionResultType]::ParameterName, 'Set the default theme')
            [CompletionResult]::new('--theme-dark', '--theme-dark', [CompletionResultType]::ParameterName, 'Theme name to apply when the host terminal reports a dark color palette (CSI 2031 / DSR 997). Requires `theme_light` to also be set; if either is missing the static `theme` remains authoritative')
            [CompletionResult]::new('--theme-light', '--theme-light', [CompletionResultType]::ParameterName, 'Theme name to apply when the host terminal reports a light color palette (CSI 2031 / DSR 997). Requires `theme_dark` to also be set; if either is missing the static `theme` remains authoritative')
            [CompletionResult]::new('--explicit-theme-hue', '--explicit-theme-hue', [CompletionResultType]::ParameterName, 'Pin the session to a dark or light appearance ("dark" or "light"), resolved before the first render and kept authoritative over ambient host terminal reports (CSI 2031 / DSR 997). When unset, the session follows the host terminal')
            [CompletionResult]::new('--default-mode', '--default-mode', [CompletionResultType]::ParameterName, 'Set the default mode')
            [CompletionResult]::new('--default-shell', '--default-shell', [CompletionResultType]::ParameterName, 'Set the default shell')
            [CompletionResult]::new('--default-cwd', '--default-cwd', [CompletionResultType]::ParameterName, 'Set the default cwd')
            [CompletionResult]::new('--default-layout', '--default-layout', [CompletionResultType]::ParameterName, 'Set the default layout')
            [CompletionResult]::new('--layout-dir', '--layout-dir', [CompletionResultType]::ParameterName, 'Set the layout_dir, defaults to subdirectory of config dir')
            [CompletionResult]::new('--theme-dir', '--theme-dir', [CompletionResultType]::ParameterName, 'Set the theme_dir, defaults to subdirectory of config dir')
            [CompletionResult]::new('--keybinds-dir', '--keybinds-dir', [CompletionResultType]::ParameterName, 'Set the keybinds_dir, defaults to subdirectory of config dir')
            [CompletionResult]::new('--keybinds-preset', '--keybinds-preset', [CompletionResultType]::ParameterName, 'Use this keybinding preset for this session: a name from the keybinds folder, a built-in preset, or a path to a preset file')
            [CompletionResult]::new('--keybinds-primary', '--keybinds-primary', [CompletionResultType]::ParameterName, 'The primary leader key for the keybinding preset (for example "Ctrl")')
            [CompletionResult]::new('--keybinds-secondary', '--keybinds-secondary', [CompletionResultType]::ParameterName, 'The secondary leader key for the keybinding preset (for example "Alt")')
            [CompletionResult]::new('--keybinds-unlock', '--keybinds-unlock', [CompletionResultType]::ParameterName, 'The unlock key for the keybinding preset (for example "Ctrl g")')
            [CompletionResult]::new('--mouse-mode', '--mouse-mode', [CompletionResultType]::ParameterName, 'Set the handling of mouse events (true or false) Can be temporarily bypassed by the [SHIFT] key')
            [CompletionResult]::new('--pane-frames', '--pane-frames', [CompletionResultType]::ParameterName, 'Set display of the pane frames (true or false)')
            [CompletionResult]::new('--pane-frame-style', '--pane-frame-style', [CompletionResultType]::ParameterName, 'pane-frame-style')
            [CompletionResult]::new('--mirror-session', '--mirror-session', [CompletionResultType]::ParameterName, 'Mirror session when multiple users are connected (true or false)')
            [CompletionResult]::new('--on-force-close', '--on-force-close', [CompletionResultType]::ParameterName, 'Set behaviour on force close (quit or detach)')
            [CompletionResult]::new('--scroll-buffer-size', '--scroll-buffer-size', [CompletionResultType]::ParameterName, 'scroll-buffer-size')
            [CompletionResult]::new('--copy-command', '--copy-command', [CompletionResultType]::ParameterName, 'Switch to using a user supplied command for clipboard instead of OSC52')
            [CompletionResult]::new('--copy-clipboard', '--copy-clipboard', [CompletionResultType]::ParameterName, 'OSC52 destination clipboard')
            [CompletionResult]::new('--copy-on-select', '--copy-on-select', [CompletionResultType]::ParameterName, 'Automatically copy when selecting text (true or false)')
            [CompletionResult]::new('--osc8-hyperlinks', '--osc8-hyperlinks', [CompletionResultType]::ParameterName, 'Enable OSC8 hyperlink output (true or false)')
            [CompletionResult]::new('--scrollback-editor', '--scrollback-editor', [CompletionResultType]::ParameterName, 'Explicit full path to open the scrollback editor (default is $EDITOR or $VISUAL)')
            [CompletionResult]::new('--session-name', '--session-name', [CompletionResultType]::ParameterName, 'The name of the session to create when starting Zellij')
            [CompletionResult]::new('--attach-to-session', '--attach-to-session', [CompletionResultType]::ParameterName, 'Whether to attach to a session specified in "session-name" if it exists')
            [CompletionResult]::new('--auto-layout', '--auto-layout', [CompletionResultType]::ParameterName, 'Whether to lay out panes in a predefined set of layouts whenever possible')
            [CompletionResult]::new('--session-serialization', '--session-serialization', [CompletionResultType]::ParameterName, 'Whether sessions should be serialized to the HD so that they can be later resurrected, default is true')
            [CompletionResult]::new('--serialize-pane-viewport', '--serialize-pane-viewport', [CompletionResultType]::ParameterName, 'Whether pane viewports are serialized along with the session, default is false')
            [CompletionResult]::new('--scrollback-lines-to-serialize', '--scrollback-lines-to-serialize', [CompletionResultType]::ParameterName, 'Scrollback lines to serialize along with the pane viewport when serializing sessions, 0 defaults to the scrollback size. If this number is higher than the scrollback size, it will also default to the scrollback size')
            [CompletionResult]::new('--styled-underlines', '--styled-underlines', [CompletionResultType]::ParameterName, 'Whether to use ANSI styled underlines')
            [CompletionResult]::new('--serialization-interval', '--serialization-interval', [CompletionResultType]::ParameterName, 'The interval at which to serialize sessions for resurrection (in seconds)')
            [CompletionResult]::new('--disable-session-metadata', '--disable-session-metadata', [CompletionResultType]::ParameterName, 'If true, will disable writing session metadata to disk')
            [CompletionResult]::new('--support-kitty-keyboard-protocol', '--support-kitty-keyboard-protocol', [CompletionResultType]::ParameterName, 'Whether to enable support for the Kitty keyboard protocol (must also be supported by the host terminal), defaults to true if the terminal supports it')
            [CompletionResult]::new('--support-kitty-graphics-protocol', '--support-kitty-graphics-protocol', [CompletionResultType]::ParameterName, 'Whether to enable support for the Kitty graphics (image) protocol (must also be supported by the host terminal), defaults to true if the terminal supports it')
            [CompletionResult]::new('--grapheme-clusters', '--grapheme-clusters', [CompletionResultType]::ParameterName, 'Count each grapheme cluster (an emoji sequence, a letter with its accents) as one unit of width, as the Unicode standard does (true or false, default true). When false, widths are counted per code point and programs may still ask for clusters with mode 2027')
            [CompletionResult]::new('--mirror-resizes-source-pane', '--mirror-resizes-source-pane', [CompletionResultType]::ParameterName, 'Whether a focused mirror of a pane may resize that pane''s program to the mirror''s size, and whether new mirrors resize their source pane by default (true or false, default true)')
            [CompletionResult]::new('--live-view-release-key', '--live-view-release-key', [CompletionResultType]::ParameterName, 'An extra key that gives typing back to a plugin while a live pane view inside it is taking the keyboard (default: none, Alt Enter, the inbox key or a click outside always do it; a key written twice means pressing it twice)')
            [CompletionResult]::new('--web-server', '--web-server', [CompletionResultType]::ParameterName, 'Whether to make sure a local web server is running when a new Zellij session starts. This web server will allow creating new sessions and attaching to existing ones that have opted in to being shared in the browser')
            [CompletionResult]::new('--web-sharing', '--web-sharing', [CompletionResultType]::ParameterName, 'Whether to allow new sessions to be shared through a local web server, assuming one is running (see the `web_server` option for more details)')
            [CompletionResult]::new('--stacked-resize', '--stacked-resize', [CompletionResultType]::ParameterName, 'Whether to stack panes when resizing beyond a certain size default is true')
            [CompletionResult]::new('--stacked-pane-list', '--stacked-pane-list', [CompletionResultType]::ParameterName, 'stacked-pane-list')
            [CompletionResult]::new('--stacked-pane-list-orientation', '--stacked-pane-list-orientation', [CompletionResultType]::ParameterName, 'Whether new stacks show their titles in a column (vertical) or in a row (horizontal) default is vertical')
            [CompletionResult]::new('--show-startup-tips', '--show-startup-tips', [CompletionResultType]::ParameterName, 'Whether to show startup tips when starting a new session default is true')
            [CompletionResult]::new('--show-release-notes', '--show-release-notes', [CompletionResultType]::ParameterName, 'Whether to show release notes on first run of a new version default is true')
            [CompletionResult]::new('--show-setup-screen', '--show-setup-screen', [CompletionResultType]::ParameterName, 'Whether to offer the desktop integration setup screen when a new session starts default is true')
            [CompletionResult]::new('--advanced-mouse-actions', '--advanced-mouse-actions', [CompletionResultType]::ParameterName, 'Whether to enable mouse hover effects and pane grouping functionality default is true')
            [CompletionResult]::new('--mouse-scroll-resize', '--mouse-scroll-resize', [CompletionResultType]::ParameterName, 'Whether Ctrl+ScrollWheel resizes panes default is true')
            [CompletionResult]::new('--scroll-mode-sync', '--scroll-mode-sync', [CompletionResultType]::ParameterName, 'Whether scrolling a pane implicitly enters (and leaving the scroll implicitly exits) Scroll mode default is true')
            [CompletionResult]::new('--mouse-hover-effects', '--mouse-hover-effects', [CompletionResultType]::ParameterName, 'Whether to enable mouse hover visual effects (frame highlight and help text) default is true')
            [CompletionResult]::new('--mouse-hover-tips', '--mouse-hover-tips', [CompletionResultType]::ParameterName, 'Whether to show mouse hover help-text tips (resize help and group shortcuts) default is true')
            [CompletionResult]::new('--visual-bell', '--visual-bell', [CompletionResultType]::ParameterName, 'Whether to show visual bell indicators (pane/tab frame flash and [!] suffix) default is true')
            [CompletionResult]::new('--focus-follows-mouse', '--focus-follows-mouse', [CompletionResultType]::ParameterName, 'Whether to focus panes on mouse hover (true or false) default is false')
            [CompletionResult]::new('--mouse-click-through', '--mouse-click-through', [CompletionResultType]::ParameterName, 'Whether clicking a pane to focus it also sends the click into the pane (true or false) default is false')
            [CompletionResult]::new('--context-menu-enabled', '--context-menu-enabled', [CompletionResultType]::ParameterName, 'Whether a right click opens the right-click menu (true or false), default is true')
            [CompletionResult]::new('--osc133-command-selection', '--osc133-command-selection', [CompletionResultType]::ParameterName, 'Whether triple-clicking inside shell-marked (OSC 133) command output selects the command and its output rather than the logical line default is true')
            [CompletionResult]::new('--word-separators', '--word-separators', [CompletionResultType]::ParameterName, 'Characters that terminate a word when double-clicking to select it, in addition to whitespace (which is always a separator) default is "[]{}<>()"')
            [CompletionResult]::new('--host-notification-protocol', '--host-notification-protocol', [CompletionResultType]::ParameterName, 'host-notification-protocol')
            [CompletionResult]::new('--post-command-discovery-hook', '--post-command-discovery-hook', [CompletionResultType]::ParameterName, 'A command to run after the discovery of running commands when serializing, for the purpose of manipulating the command (eg. with a regex) before it gets serialized')
            [CompletionResult]::new('--client-async-worker-tasks', '--client-async-worker-tasks', [CompletionResultType]::ParameterName, 'Number of background threads used by `zellij attach <url>` when it connects to a session on another machine. One set is made for that program, not one per client; the web server, browser clients and local sessions are not affected')
            [CompletionResult]::new('--nested-session-handling', '--nested-session-handling', [CompletionResultType]::ParameterName, 'How to handle a nested Zellij session detected inside a pane (ask, fullscreen, descend, never)')
            [CompletionResult]::new('--dangerously-enable-paste-buffer-read', '--dangerously-enable-paste-buffer-read', [CompletionResultType]::ParameterName, 'dangerously-enable-paste-buffer-read')
            [CompletionResult]::new('--session-indicator', '--session-indicator', [CompletionResultType]::ParameterName, 'Whether to show the other sessions indicator in the tab bar and compact bar (true or false), default is true')
            [CompletionResult]::new('--swap-layout-notification', '--swap-layout-notification', [CompletionResultType]::ParameterName, 'Whether to briefly show the new swap layout name when it is changed (true or false), default is true')
            [CompletionResult]::new('--on-quit', '--on-quit', [CompletionResultType]::ParameterName, 'What the quit action does: ask_quit (ask, Quit preselected), ask_detach (ask, Detach preselected), quit or detach. Default is ask_quit')
            [CompletionResult]::new('--bars-hidden-on-start', '--bars-hidden-on-start', [CompletionResultType]::ParameterName, 'Which bars a new session starts with hidden: bar names separated by commas (eg. tab-bar,status-bar), all or none. Default is none')
            [CompletionResult]::new('--hidden-bars-notification', '--hidden-bars-notification', [CompletionResultType]::ParameterName, 'Whether to briefly show what was hidden and how to show it again when bars are hidden (true or false), default is true')
            [CompletionResult]::new('--mode-hints-when-bars-hidden', '--mode-hints-when-bars-hidden', [CompletionResultType]::ParameterName, 'Whether to show the current mode''s keys in a corner while a bar that would show them is hidden (true or false), default is true')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;a;options' {
            [CompletionResult]::new('--simplified-ui', '--simplified-ui', [CompletionResultType]::ParameterName, 'Allow plugins to use a more simplified layout that is compatible with more fonts (true or false)')
            [CompletionResult]::new('--theme', '--theme', [CompletionResultType]::ParameterName, 'Set the default theme')
            [CompletionResult]::new('--theme-dark', '--theme-dark', [CompletionResultType]::ParameterName, 'Theme name to apply when the host terminal reports a dark color palette (CSI 2031 / DSR 997). Requires `theme_light` to also be set; if either is missing the static `theme` remains authoritative')
            [CompletionResult]::new('--theme-light', '--theme-light', [CompletionResultType]::ParameterName, 'Theme name to apply when the host terminal reports a light color palette (CSI 2031 / DSR 997). Requires `theme_dark` to also be set; if either is missing the static `theme` remains authoritative')
            [CompletionResult]::new('--explicit-theme-hue', '--explicit-theme-hue', [CompletionResultType]::ParameterName, 'Pin the session to a dark or light appearance ("dark" or "light"), resolved before the first render and kept authoritative over ambient host terminal reports (CSI 2031 / DSR 997). When unset, the session follows the host terminal')
            [CompletionResult]::new('--default-mode', '--default-mode', [CompletionResultType]::ParameterName, 'Set the default mode')
            [CompletionResult]::new('--default-shell', '--default-shell', [CompletionResultType]::ParameterName, 'Set the default shell')
            [CompletionResult]::new('--default-cwd', '--default-cwd', [CompletionResultType]::ParameterName, 'Set the default cwd')
            [CompletionResult]::new('--default-layout', '--default-layout', [CompletionResultType]::ParameterName, 'Set the default layout')
            [CompletionResult]::new('--layout-dir', '--layout-dir', [CompletionResultType]::ParameterName, 'Set the layout_dir, defaults to subdirectory of config dir')
            [CompletionResult]::new('--theme-dir', '--theme-dir', [CompletionResultType]::ParameterName, 'Set the theme_dir, defaults to subdirectory of config dir')
            [CompletionResult]::new('--keybinds-dir', '--keybinds-dir', [CompletionResultType]::ParameterName, 'Set the keybinds_dir, defaults to subdirectory of config dir')
            [CompletionResult]::new('--keybinds-preset', '--keybinds-preset', [CompletionResultType]::ParameterName, 'Use this keybinding preset for this session: a name from the keybinds folder, a built-in preset, or a path to a preset file')
            [CompletionResult]::new('--keybinds-primary', '--keybinds-primary', [CompletionResultType]::ParameterName, 'The primary leader key for the keybinding preset (for example "Ctrl")')
            [CompletionResult]::new('--keybinds-secondary', '--keybinds-secondary', [CompletionResultType]::ParameterName, 'The secondary leader key for the keybinding preset (for example "Alt")')
            [CompletionResult]::new('--keybinds-unlock', '--keybinds-unlock', [CompletionResultType]::ParameterName, 'The unlock key for the keybinding preset (for example "Ctrl g")')
            [CompletionResult]::new('--mouse-mode', '--mouse-mode', [CompletionResultType]::ParameterName, 'Set the handling of mouse events (true or false) Can be temporarily bypassed by the [SHIFT] key')
            [CompletionResult]::new('--pane-frames', '--pane-frames', [CompletionResultType]::ParameterName, 'Set display of the pane frames (true or false)')
            [CompletionResult]::new('--pane-frame-style', '--pane-frame-style', [CompletionResultType]::ParameterName, 'pane-frame-style')
            [CompletionResult]::new('--mirror-session', '--mirror-session', [CompletionResultType]::ParameterName, 'Mirror session when multiple users are connected (true or false)')
            [CompletionResult]::new('--on-force-close', '--on-force-close', [CompletionResultType]::ParameterName, 'Set behaviour on force close (quit or detach)')
            [CompletionResult]::new('--scroll-buffer-size', '--scroll-buffer-size', [CompletionResultType]::ParameterName, 'scroll-buffer-size')
            [CompletionResult]::new('--copy-command', '--copy-command', [CompletionResultType]::ParameterName, 'Switch to using a user supplied command for clipboard instead of OSC52')
            [CompletionResult]::new('--copy-clipboard', '--copy-clipboard', [CompletionResultType]::ParameterName, 'OSC52 destination clipboard')
            [CompletionResult]::new('--copy-on-select', '--copy-on-select', [CompletionResultType]::ParameterName, 'Automatically copy when selecting text (true or false)')
            [CompletionResult]::new('--osc8-hyperlinks', '--osc8-hyperlinks', [CompletionResultType]::ParameterName, 'Enable OSC8 hyperlink output (true or false)')
            [CompletionResult]::new('--scrollback-editor', '--scrollback-editor', [CompletionResultType]::ParameterName, 'Explicit full path to open the scrollback editor (default is $EDITOR or $VISUAL)')
            [CompletionResult]::new('--session-name', '--session-name', [CompletionResultType]::ParameterName, 'The name of the session to create when starting Zellij')
            [CompletionResult]::new('--attach-to-session', '--attach-to-session', [CompletionResultType]::ParameterName, 'Whether to attach to a session specified in "session-name" if it exists')
            [CompletionResult]::new('--auto-layout', '--auto-layout', [CompletionResultType]::ParameterName, 'Whether to lay out panes in a predefined set of layouts whenever possible')
            [CompletionResult]::new('--session-serialization', '--session-serialization', [CompletionResultType]::ParameterName, 'Whether sessions should be serialized to the HD so that they can be later resurrected, default is true')
            [CompletionResult]::new('--serialize-pane-viewport', '--serialize-pane-viewport', [CompletionResultType]::ParameterName, 'Whether pane viewports are serialized along with the session, default is false')
            [CompletionResult]::new('--scrollback-lines-to-serialize', '--scrollback-lines-to-serialize', [CompletionResultType]::ParameterName, 'Scrollback lines to serialize along with the pane viewport when serializing sessions, 0 defaults to the scrollback size. If this number is higher than the scrollback size, it will also default to the scrollback size')
            [CompletionResult]::new('--styled-underlines', '--styled-underlines', [CompletionResultType]::ParameterName, 'Whether to use ANSI styled underlines')
            [CompletionResult]::new('--serialization-interval', '--serialization-interval', [CompletionResultType]::ParameterName, 'The interval at which to serialize sessions for resurrection (in seconds)')
            [CompletionResult]::new('--disable-session-metadata', '--disable-session-metadata', [CompletionResultType]::ParameterName, 'If true, will disable writing session metadata to disk')
            [CompletionResult]::new('--support-kitty-keyboard-protocol', '--support-kitty-keyboard-protocol', [CompletionResultType]::ParameterName, 'Whether to enable support for the Kitty keyboard protocol (must also be supported by the host terminal), defaults to true if the terminal supports it')
            [CompletionResult]::new('--support-kitty-graphics-protocol', '--support-kitty-graphics-protocol', [CompletionResultType]::ParameterName, 'Whether to enable support for the Kitty graphics (image) protocol (must also be supported by the host terminal), defaults to true if the terminal supports it')
            [CompletionResult]::new('--grapheme-clusters', '--grapheme-clusters', [CompletionResultType]::ParameterName, 'Count each grapheme cluster (an emoji sequence, a letter with its accents) as one unit of width, as the Unicode standard does (true or false, default true). When false, widths are counted per code point and programs may still ask for clusters with mode 2027')
            [CompletionResult]::new('--mirror-resizes-source-pane', '--mirror-resizes-source-pane', [CompletionResultType]::ParameterName, 'Whether a focused mirror of a pane may resize that pane''s program to the mirror''s size, and whether new mirrors resize their source pane by default (true or false, default true)')
            [CompletionResult]::new('--live-view-release-key', '--live-view-release-key', [CompletionResultType]::ParameterName, 'An extra key that gives typing back to a plugin while a live pane view inside it is taking the keyboard (default: none, Alt Enter, the inbox key or a click outside always do it; a key written twice means pressing it twice)')
            [CompletionResult]::new('--web-server', '--web-server', [CompletionResultType]::ParameterName, 'Whether to make sure a local web server is running when a new Zellij session starts. This web server will allow creating new sessions and attaching to existing ones that have opted in to being shared in the browser')
            [CompletionResult]::new('--web-sharing', '--web-sharing', [CompletionResultType]::ParameterName, 'Whether to allow new sessions to be shared through a local web server, assuming one is running (see the `web_server` option for more details)')
            [CompletionResult]::new('--stacked-resize', '--stacked-resize', [CompletionResultType]::ParameterName, 'Whether to stack panes when resizing beyond a certain size default is true')
            [CompletionResult]::new('--stacked-pane-list', '--stacked-pane-list', [CompletionResultType]::ParameterName, 'stacked-pane-list')
            [CompletionResult]::new('--stacked-pane-list-orientation', '--stacked-pane-list-orientation', [CompletionResultType]::ParameterName, 'Whether new stacks show their titles in a column (vertical) or in a row (horizontal) default is vertical')
            [CompletionResult]::new('--show-startup-tips', '--show-startup-tips', [CompletionResultType]::ParameterName, 'Whether to show startup tips when starting a new session default is true')
            [CompletionResult]::new('--show-release-notes', '--show-release-notes', [CompletionResultType]::ParameterName, 'Whether to show release notes on first run of a new version default is true')
            [CompletionResult]::new('--show-setup-screen', '--show-setup-screen', [CompletionResultType]::ParameterName, 'Whether to offer the desktop integration setup screen when a new session starts default is true')
            [CompletionResult]::new('--advanced-mouse-actions', '--advanced-mouse-actions', [CompletionResultType]::ParameterName, 'Whether to enable mouse hover effects and pane grouping functionality default is true')
            [CompletionResult]::new('--mouse-scroll-resize', '--mouse-scroll-resize', [CompletionResultType]::ParameterName, 'Whether Ctrl+ScrollWheel resizes panes default is true')
            [CompletionResult]::new('--scroll-mode-sync', '--scroll-mode-sync', [CompletionResultType]::ParameterName, 'Whether scrolling a pane implicitly enters (and leaving the scroll implicitly exits) Scroll mode default is true')
            [CompletionResult]::new('--mouse-hover-effects', '--mouse-hover-effects', [CompletionResultType]::ParameterName, 'Whether to enable mouse hover visual effects (frame highlight and help text) default is true')
            [CompletionResult]::new('--mouse-hover-tips', '--mouse-hover-tips', [CompletionResultType]::ParameterName, 'Whether to show mouse hover help-text tips (resize help and group shortcuts) default is true')
            [CompletionResult]::new('--visual-bell', '--visual-bell', [CompletionResultType]::ParameterName, 'Whether to show visual bell indicators (pane/tab frame flash and [!] suffix) default is true')
            [CompletionResult]::new('--focus-follows-mouse', '--focus-follows-mouse', [CompletionResultType]::ParameterName, 'Whether to focus panes on mouse hover (true or false) default is false')
            [CompletionResult]::new('--mouse-click-through', '--mouse-click-through', [CompletionResultType]::ParameterName, 'Whether clicking a pane to focus it also sends the click into the pane (true or false) default is false')
            [CompletionResult]::new('--context-menu-enabled', '--context-menu-enabled', [CompletionResultType]::ParameterName, 'Whether a right click opens the right-click menu (true or false), default is true')
            [CompletionResult]::new('--osc133-command-selection', '--osc133-command-selection', [CompletionResultType]::ParameterName, 'Whether triple-clicking inside shell-marked (OSC 133) command output selects the command and its output rather than the logical line default is true')
            [CompletionResult]::new('--word-separators', '--word-separators', [CompletionResultType]::ParameterName, 'Characters that terminate a word when double-clicking to select it, in addition to whitespace (which is always a separator) default is "[]{}<>()"')
            [CompletionResult]::new('--host-notification-protocol', '--host-notification-protocol', [CompletionResultType]::ParameterName, 'host-notification-protocol')
            [CompletionResult]::new('--post-command-discovery-hook', '--post-command-discovery-hook', [CompletionResultType]::ParameterName, 'A command to run after the discovery of running commands when serializing, for the purpose of manipulating the command (eg. with a regex) before it gets serialized')
            [CompletionResult]::new('--client-async-worker-tasks', '--client-async-worker-tasks', [CompletionResultType]::ParameterName, 'Number of background threads used by `zellij attach <url>` when it connects to a session on another machine. One set is made for that program, not one per client; the web server, browser clients and local sessions are not affected')
            [CompletionResult]::new('--nested-session-handling', '--nested-session-handling', [CompletionResultType]::ParameterName, 'How to handle a nested Zellij session detected inside a pane (ask, fullscreen, descend, never)')
            [CompletionResult]::new('--dangerously-enable-paste-buffer-read', '--dangerously-enable-paste-buffer-read', [CompletionResultType]::ParameterName, 'dangerously-enable-paste-buffer-read')
            [CompletionResult]::new('--session-indicator', '--session-indicator', [CompletionResultType]::ParameterName, 'Whether to show the other sessions indicator in the tab bar and compact bar (true or false), default is true')
            [CompletionResult]::new('--swap-layout-notification', '--swap-layout-notification', [CompletionResultType]::ParameterName, 'Whether to briefly show the new swap layout name when it is changed (true or false), default is true')
            [CompletionResult]::new('--on-quit', '--on-quit', [CompletionResultType]::ParameterName, 'What the quit action does: ask_quit (ask, Quit preselected), ask_detach (ask, Detach preselected), quit or detach. Default is ask_quit')
            [CompletionResult]::new('--bars-hidden-on-start', '--bars-hidden-on-start', [CompletionResultType]::ParameterName, 'Which bars a new session starts with hidden: bar names separated by commas (eg. tab-bar,status-bar), all or none. Default is none')
            [CompletionResult]::new('--hidden-bars-notification', '--hidden-bars-notification', [CompletionResultType]::ParameterName, 'Whether to briefly show what was hidden and how to show it again when bars are hidden (true or false), default is true')
            [CompletionResult]::new('--mode-hints-when-bars-hidden', '--mode-hints-when-bars-hidden', [CompletionResultType]::ParameterName, 'Whether to show the current mode''s keys in a corner while a bar that would show them is hidden (true or false), default is true')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;attach;help' {
            [CompletionResult]::new('options', 'options', [CompletionResultType]::ParameterValue, 'Change the behaviour of zellij')
            [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
            break
        }
        'zellij;attach;help;options' {
            break
        }
        'zellij;attach;help;help' {
            break
        }
        'zellij;a;help' {
            [CompletionResult]::new('options', 'options', [CompletionResultType]::ParameterValue, 'Change the behaviour of zellij')
            [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
            break
        }
        'zellij;a;help;options' {
            break
        }
        'zellij;a;help;help' {
            break
        }
        'zellij;watch' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;w' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;kill-session' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;k' {
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;delete-session' {
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Kill the session if it''s running before deleting it')
            [CompletionResult]::new('--force', '--force', [CompletionResultType]::ParameterName, 'Kill the session if it''s running before deleting it')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;d' {
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Kill the session if it''s running before deleting it')
            [CompletionResult]::new('--force', '--force', [CompletionResultType]::ParameterName, 'Kill the session if it''s running before deleting it')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;kill-all-sessions' {
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'Automatic yes to prompts')
            [CompletionResult]::new('--yes', '--yes', [CompletionResultType]::ParameterName, 'Automatic yes to prompts')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;ka' {
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'Automatic yes to prompts')
            [CompletionResult]::new('--yes', '--yes', [CompletionResultType]::ParameterName, 'Automatic yes to prompts')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;delete-all-sessions' {
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'Automatic yes to prompts')
            [CompletionResult]::new('--yes', '--yes', [CompletionResultType]::ParameterName, 'Automatic yes to prompts')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Kill the sessions if they''re running before deleting them')
            [CompletionResult]::new('--force', '--force', [CompletionResultType]::ParameterName, 'Kill the sessions if they''re running before deleting them')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;da' {
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'Automatic yes to prompts')
            [CompletionResult]::new('--yes', '--yes', [CompletionResultType]::ParameterName, 'Automatic yes to prompts')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Kill the sessions if they''re running before deleting them')
            [CompletionResult]::new('--force', '--force', [CompletionResultType]::ParameterName, 'Kill the sessions if they''re running before deleting them')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;run' {
            [CompletionResult]::new('-d', '-d', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('--direction', '--direction', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('--cwd', '--cwd', [CompletionResultType]::ParameterName, 'Change the working directory of the new pane')
            [CompletionResult]::new('-n', '-n', [CompletionResultType]::ParameterName, 'Name of the new pane')
            [CompletionResult]::new('--name', '--name', [CompletionResultType]::ParameterName, 'Name of the new pane')
            [CompletionResult]::new('-x', '-x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--x', '--x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--y', '--y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--width', '--width', [CompletionResultType]::ParameterName, 'The width if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--height', '--height', [CompletionResultType]::ParameterName, 'The height if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--pinned', '--pinned', [CompletionResultType]::ParameterName, 'Whether to pin a floating pane so that it is always on top')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--borderless', '--borderless', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--border-style', '--border-style', [CompletionResultType]::ParameterName, 'Border line style, eg. "double" or "top:double,left:single,rounded"')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('--floating', '--floating', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--in-place', '--in-place', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--close-replaced-pane', '--close-replaced-pane', [CompletionResultType]::ParameterName, 'Close the replaced pane instead of suspending it (only effective with --in-place)')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Close the pane immediately when its command exits')
            [CompletionResult]::new('--close-on-exit', '--close-on-exit', [CompletionResultType]::ParameterName, 'Close the pane immediately when its command exits')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'Start the command suspended, only running after you first presses ENTER')
            [CompletionResult]::new('--start-suspended', '--start-suspended', [CompletionResultType]::ParameterName, 'Start the command suspended, only running after you first presses ENTER')
            [CompletionResult]::new('--notify', '--notify', [CompletionResultType]::ParameterName, 'Watch the pane: notify each time its command finishes or its output goes quiet, until the watch is turned off')
            [CompletionResult]::new('--stacked', '--stacked', [CompletionResultType]::ParameterName, 'stacked')
            [CompletionResult]::new('--blocking', '--blocking', [CompletionResultType]::ParameterName, 'Block until the command has finished and its pane has been closed')
            [CompletionResult]::new('--block-until-exit-success', '--block-until-exit-success', [CompletionResultType]::ParameterName, 'Block until the command exits successfully (exit status 0) OR its pane has been closed')
            [CompletionResult]::new('--block-until-exit-failure', '--block-until-exit-failure', [CompletionResultType]::ParameterName, 'Block until the command exits with failure (non-zero exit status) OR its pane has been closed')
            [CompletionResult]::new('--block-until-exit', '--block-until-exit', [CompletionResultType]::ParameterName, 'Block until the command exits (regardless of exit status) OR its pane has been closed')
            [CompletionResult]::new('--near-current-pane', '--near-current-pane', [CompletionResultType]::ParameterName, 'if set, will open the pane near the current one rather than following the user''s focus')
            [CompletionResult]::new('--no-focus', '--no-focus', [CompletionResultType]::ParameterName, 'if set, will open the pane without changing the focus of any client, placing it relative to the pane the command was issued from')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;r' {
            [CompletionResult]::new('-d', '-d', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('--direction', '--direction', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('--cwd', '--cwd', [CompletionResultType]::ParameterName, 'Change the working directory of the new pane')
            [CompletionResult]::new('-n', '-n', [CompletionResultType]::ParameterName, 'Name of the new pane')
            [CompletionResult]::new('--name', '--name', [CompletionResultType]::ParameterName, 'Name of the new pane')
            [CompletionResult]::new('-x', '-x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--x', '--x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--y', '--y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--width', '--width', [CompletionResultType]::ParameterName, 'The width if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--height', '--height', [CompletionResultType]::ParameterName, 'The height if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--pinned', '--pinned', [CompletionResultType]::ParameterName, 'Whether to pin a floating pane so that it is always on top')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--borderless', '--borderless', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--border-style', '--border-style', [CompletionResultType]::ParameterName, 'Border line style, eg. "double" or "top:double,left:single,rounded"')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('--floating', '--floating', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--in-place', '--in-place', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--close-replaced-pane', '--close-replaced-pane', [CompletionResultType]::ParameterName, 'Close the replaced pane instead of suspending it (only effective with --in-place)')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Close the pane immediately when its command exits')
            [CompletionResult]::new('--close-on-exit', '--close-on-exit', [CompletionResultType]::ParameterName, 'Close the pane immediately when its command exits')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'Start the command suspended, only running after you first presses ENTER')
            [CompletionResult]::new('--start-suspended', '--start-suspended', [CompletionResultType]::ParameterName, 'Start the command suspended, only running after you first presses ENTER')
            [CompletionResult]::new('--notify', '--notify', [CompletionResultType]::ParameterName, 'Watch the pane: notify each time its command finishes or its output goes quiet, until the watch is turned off')
            [CompletionResult]::new('--stacked', '--stacked', [CompletionResultType]::ParameterName, 'stacked')
            [CompletionResult]::new('--blocking', '--blocking', [CompletionResultType]::ParameterName, 'Block until the command has finished and its pane has been closed')
            [CompletionResult]::new('--block-until-exit-success', '--block-until-exit-success', [CompletionResultType]::ParameterName, 'Block until the command exits successfully (exit status 0) OR its pane has been closed')
            [CompletionResult]::new('--block-until-exit-failure', '--block-until-exit-failure', [CompletionResultType]::ParameterName, 'Block until the command exits with failure (non-zero exit status) OR its pane has been closed')
            [CompletionResult]::new('--block-until-exit', '--block-until-exit', [CompletionResultType]::ParameterName, 'Block until the command exits (regardless of exit status) OR its pane has been closed')
            [CompletionResult]::new('--near-current-pane', '--near-current-pane', [CompletionResultType]::ParameterName, 'if set, will open the pane near the current one rather than following the user''s focus')
            [CompletionResult]::new('--no-focus', '--no-focus', [CompletionResultType]::ParameterName, 'if set, will open the pane without changing the focus of any client, placing it relative to the pane the command was issued from')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;plugin' {
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Plugin configuration')
            [CompletionResult]::new('--configuration', '--configuration', [CompletionResultType]::ParameterName, 'Plugin configuration')
            [CompletionResult]::new('-x', '-x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--x', '--x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--y', '--y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--width', '--width', [CompletionResultType]::ParameterName, 'The width if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--height', '--height', [CompletionResultType]::ParameterName, 'The height if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--pinned', '--pinned', [CompletionResultType]::ParameterName, 'Whether to pin a floating pane so that it is always on top')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--borderless', '--borderless', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--border-style', '--border-style', [CompletionResultType]::ParameterName, 'Border line style, eg. "double" or "top:double,left:single,rounded"')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('--floating', '--floating', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--in-place', '--in-place', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--close-replaced-pane', '--close-replaced-pane', [CompletionResultType]::ParameterName, 'Close the replaced pane instead of suspending it (only effective with --in-place)')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'Skip the memory and HD cache and force recompile of the plugin (good for development)')
            [CompletionResult]::new('--skip-plugin-cache', '--skip-plugin-cache', [CompletionResultType]::ParameterName, 'Skip the memory and HD cache and force recompile of the plugin (good for development)')
            [CompletionResult]::new('--no-focus', '--no-focus', [CompletionResultType]::ParameterName, 'if set, will open the plugin pane without changing the focus of any client, placing it relative to the pane the command was issued from')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;p' {
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Plugin configuration')
            [CompletionResult]::new('--configuration', '--configuration', [CompletionResultType]::ParameterName, 'Plugin configuration')
            [CompletionResult]::new('-x', '-x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--x', '--x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--y', '--y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--width', '--width', [CompletionResultType]::ParameterName, 'The width if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--height', '--height', [CompletionResultType]::ParameterName, 'The height if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--pinned', '--pinned', [CompletionResultType]::ParameterName, 'Whether to pin a floating pane so that it is always on top')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--borderless', '--borderless', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--border-style', '--border-style', [CompletionResultType]::ParameterName, 'Border line style, eg. "double" or "top:double,left:single,rounded"')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('--floating', '--floating', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--in-place', '--in-place', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--close-replaced-pane', '--close-replaced-pane', [CompletionResultType]::ParameterName, 'Close the replaced pane instead of suspending it (only effective with --in-place)')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'Skip the memory and HD cache and force recompile of the plugin (good for development)')
            [CompletionResult]::new('--skip-plugin-cache', '--skip-plugin-cache', [CompletionResultType]::ParameterName, 'Skip the memory and HD cache and force recompile of the plugin (good for development)')
            [CompletionResult]::new('--no-focus', '--no-focus', [CompletionResultType]::ParameterName, 'if set, will open the plugin pane without changing the focus of any client, placing it relative to the pane the command was issued from')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;edit' {
            [CompletionResult]::new('-l', '-l', [CompletionResultType]::ParameterName, 'Open the file in the specified line number')
            [CompletionResult]::new('--line-number', '--line-number', [CompletionResultType]::ParameterName, 'Open the file in the specified line number')
            [CompletionResult]::new('-d', '-d', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('--direction', '--direction', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('--cwd', '--cwd', [CompletionResultType]::ParameterName, 'Change the working directory of the editor')
            [CompletionResult]::new('-x', '-x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--x', '--x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--y', '--y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--width', '--width', [CompletionResultType]::ParameterName, 'The width if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--height', '--height', [CompletionResultType]::ParameterName, 'The height if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--pinned', '--pinned', [CompletionResultType]::ParameterName, 'Whether to pin a floating pane so that it is always on top')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--borderless', '--borderless', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--border-style', '--border-style', [CompletionResultType]::ParameterName, 'Border line style, eg. "double" or "top:double,left:single,rounded"')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--in-place', '--in-place', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--close-replaced-pane', '--close-replaced-pane', [CompletionResultType]::ParameterName, 'Close the replaced pane instead of suspending it (only effective with --in-place)')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('--floating', '--floating', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('--near-current-pane', '--near-current-pane', [CompletionResultType]::ParameterName, 'if set, will open the pane near the current one rather than following the user''s focus')
            [CompletionResult]::new('--no-focus', '--no-focus', [CompletionResultType]::ParameterName, 'if set, will open the pane without changing the focus of any client, placing it relative to the pane the command was issued from')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;e' {
            [CompletionResult]::new('-l', '-l', [CompletionResultType]::ParameterName, 'Open the file in the specified line number')
            [CompletionResult]::new('--line-number', '--line-number', [CompletionResultType]::ParameterName, 'Open the file in the specified line number')
            [CompletionResult]::new('-d', '-d', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('--direction', '--direction', [CompletionResultType]::ParameterName, 'Direction to open the new pane in')
            [CompletionResult]::new('--cwd', '--cwd', [CompletionResultType]::ParameterName, 'Change the working directory of the editor')
            [CompletionResult]::new('-x', '-x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--x', '--x', [CompletionResultType]::ParameterName, 'The x coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('-y', '-y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--y', '--y', [CompletionResultType]::ParameterName, 'The y coordinates if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--width', '--width', [CompletionResultType]::ParameterName, 'The width if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--height', '--height', [CompletionResultType]::ParameterName, 'The height if the pane is floating as a bare integer (eg. 1) or percent (eg. 10%)')
            [CompletionResult]::new('--pinned', '--pinned', [CompletionResultType]::ParameterName, 'Whether to pin a floating pane so that it is always on top')
            [CompletionResult]::new('-b', '-b', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--borderless', '--borderless', [CompletionResultType]::ParameterName, 'start this pane without a border (warning: will make it impossible to move with the mouse)')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Target a specific tab by ID')
            [CompletionResult]::new('--border-style', '--border-style', [CompletionResultType]::ParameterName, 'Border line style, eg. "double" or "top:double,left:single,rounded"')
            [CompletionResult]::new('-i', '-i', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--in-place', '--in-place', [CompletionResultType]::ParameterName, 'Open the new pane in place of the current pane, temporarily suspending it')
            [CompletionResult]::new('--close-replaced-pane', '--close-replaced-pane', [CompletionResultType]::ParameterName, 'Close the replaced pane instead of suspending it (only effective with --in-place)')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('--floating', '--floating', [CompletionResultType]::ParameterName, 'Open the new pane in floating mode')
            [CompletionResult]::new('--near-current-pane', '--near-current-pane', [CompletionResultType]::ParameterName, 'if set, will open the pane near the current one rather than following the user''s focus')
            [CompletionResult]::new('--no-focus', '--no-focus', [CompletionResultType]::ParameterName, 'if set, will open the pane without changing the focus of any client, placing it relative to the pane the command was issued from')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;pipe' {
            [CompletionResult]::new('-n', '-n', [CompletionResultType]::ParameterName, 'The name of the pipe')
            [CompletionResult]::new('--name', '--name', [CompletionResultType]::ParameterName, 'The name of the pipe')
            [CompletionResult]::new('-a', '-a', [CompletionResultType]::ParameterName, 'The args of the pipe')
            [CompletionResult]::new('--args', '--args', [CompletionResultType]::ParameterName, 'The args of the pipe')
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'The plugin url (eg. file:/tmp/my-plugin.wasm) to direct this pipe to, if not specified, will be sent to all plugins, if specified and is not running, the plugin will be launched')
            [CompletionResult]::new('--plugin', '--plugin', [CompletionResultType]::ParameterName, 'The plugin url (eg. file:/tmp/my-plugin.wasm) to direct this pipe to, if not specified, will be sent to all plugins, if specified and is not running, the plugin will be launched')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'The plugin configuration (note: the same plugin with different configuration is considered a different plugin for the purposes of determining the pipe destination)')
            [CompletionResult]::new('--plugin-configuration', '--plugin-configuration', [CompletionResultType]::ParameterName, 'The plugin configuration (note: the same plugin with different configuration is considered a different plugin for the purposes of determining the pipe destination)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;subscribe' {
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Pane ID(s) to subscribe to (e.g. terminal_1, plugin_2, or bare number like 1)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Pane ID(s) to subscribe to (e.g. terminal_1, plugin_2, or bare number like 1)')
            [CompletionResult]::new('-s', '-s', [CompletionResultType]::ParameterName, 'Include scrollback lines in initial delivery. Bare --scrollback = all scrollback, --scrollback N = last N lines')
            [CompletionResult]::new('--scrollback', '--scrollback', [CompletionResultType]::ParameterName, 'Include scrollback lines in initial delivery. Bare --scrollback = all scrollback, --scrollback N = last N lines')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'Output format')
            [CompletionResult]::new('--format', '--format', [CompletionResultType]::ParameterName, 'Output format')
            [CompletionResult]::new('--ansi', '--ansi', [CompletionResultType]::ParameterName, 'Preserve ANSI styling in the output')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;events' {
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Only emit events of these types (e.g. --type pane_focused tab_created)')
            [CompletionResult]::new('--type', '--type', [CompletionResultType]::ParameterName, 'Only emit events of these types (e.g. --type pane_focused tab_created)')
            [CompletionResult]::new('-p', '-p', [CompletionResultType]::ParameterName, 'Only emit events about these panes (e.g. terminal_1, plugin_2, or a bare number like 1)')
            [CompletionResult]::new('--pane-id', '--pane-id', [CompletionResultType]::ParameterName, 'Only emit events about these panes (e.g. terminal_1, plugin_2, or a bare number like 1)')
            [CompletionResult]::new('--tab-id', '--tab-id', [CompletionResultType]::ParameterName, 'Only emit events about these tabs or panes in them (stable tab ids, as shown by list-tabs)')
            [CompletionResult]::new('--no-initial-state', '--no-initial-state', [CompletionResultType]::ParameterName, 'Do not emit the initial_state event describing the session when listening starts')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;prompt' {
            [CompletionResult]::new('--title', '--title', [CompletionResultType]::ParameterName, 'Title shown at the top of the popup (e.g. --title "Git")')
            [CompletionResult]::new('--timeout', '--timeout', [CompletionResultType]::ParameterName, 'How long the popup stays open; an unanswered prompt then exits 124 and a notice just closes (e.g. --timeout 30s)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('confirm', 'confirm', [CompletionResultType]::ParameterValue, 'Ask a yes/no question; the exit code is the answer (e.g. zellij prompt confirm "Force push?" --yes Push --no Cancel)')
            [CompletionResult]::new('choose', 'choose', [CompletionResultType]::ParameterValue, 'Choose one or more items from the arguments or from stdin, one per line (e.g. git branch | zellij prompt choose)')
            [CompletionResult]::new('input', 'input', [CompletionResultType]::ParameterValue, 'Ask for a line of text (e.g. zellij prompt input "Commit message" --required)')
            [CompletionResult]::new('number', 'number', [CompletionResultType]::ParameterValue, 'Ask for a whole number (e.g. zellij prompt number Port --min 1 --max 65535 --default 8080)')
            [CompletionResult]::new('toggle', 'toggle', [CompletionResultType]::ParameterValue, 'Ask for on or off; prints true or false (e.g. zellij prompt toggle "Enable CI" --default on)')
            [CompletionResult]::new('select', 'select', [CompletionResultType]::ParameterValue, 'Choose one value from a dropdown (e.g. zellij prompt select License MIT Apache-2.0)')
            [CompletionResult]::new('menu', 'menu', [CompletionResultType]::ParameterValue, 'Show a menu and print the chosen item (e.g. zellij prompt menu Open Rename Delete)')
            [CompletionResult]::new('form', 'form', [CompletionResultType]::ParameterValue, 'Show several fields described in JSON and print one JSON object (e.g. zellij prompt form --spec form.json)')
            [CompletionResult]::new('notify', 'notify', [CompletionResultType]::ParameterValue, 'Show a notice that does not take the keyboard and return at once with exit 0 (e.g. zellij prompt notify "Build finished" --timeout 5s)')
            [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
            break
        }
        'zellij;prompt;confirm' {
            [CompletionResult]::new('--yes', '--yes', [CompletionResultType]::ParameterName, 'Label of the confirming button (e.g. --yes Push)')
            [CompletionResult]::new('--no', '--no', [CompletionResultType]::ParameterName, 'Label of the refusing button (e.g. --no Cancel)')
            [CompletionResult]::new('--default', '--default', [CompletionResultType]::ParameterName, 'Initial value, and the answer used when --timeout runs out (e.g. --default 8080)')
            [CompletionResult]::new('--outside-click', '--outside-click', [CompletionResultType]::ParameterName, 'What a click outside the popup does: block (ignore it) or close (cancel the prompt) (e.g. --outside-click close)')
            [CompletionResult]::new('--title', '--title', [CompletionResultType]::ParameterName, 'Title shown at the top of the popup (e.g. --title "Git")')
            [CompletionResult]::new('--timeout', '--timeout', [CompletionResultType]::ParameterName, 'How long the popup stays open; an unanswered prompt then exits 124 and a notice just closes (e.g. --timeout 30s)')
            [CompletionResult]::new('--json', '--json', [CompletionResultType]::ParameterName, 'Print JSON with the result and why the prompt ended (e.g. {"result":"cancelled"})')
            [CompletionResult]::new('--at-mouse', '--at-mouse', [CompletionResultType]::ParameterName, 'Open the popup where the mouse pointer last was, or at your cursor if the mouse has not moved yet (e.g. --at-mouse)')
            [CompletionResult]::new('--at-cursor', '--at-cursor', [CompletionResultType]::ParameterName, 'Open the popup just below your cursor, in the pane you are focused on (e.g. --at-cursor)')
            [CompletionResult]::new('--at-center', '--at-center', [CompletionResultType]::ParameterName, 'Open the popup in the middle of the screen instead of over the calling pane (e.g. --at-center)')
            [CompletionResult]::new('--capture-all-keys', '--capture-all-keys', [CompletionResultType]::ParameterName, 'Send every key to the prompt, including the ones bound to Zellij actions (e.g. --capture-all-keys)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;prompt;choose' {
            [CompletionResult]::new('--item', '--item', [CompletionResultType]::ParameterName, 'An item written as value=Label (e.g. --item "rm=Delete file")')
            [CompletionResult]::new('--selected', '--selected', [CompletionResultType]::ParameterName, 'An item ticked in advance (e.g. --selected b)')
            [CompletionResult]::new('--default', '--default', [CompletionResultType]::ParameterName, 'Initial value, and the answer used when --timeout runs out (e.g. --default 8080)')
            [CompletionResult]::new('--outside-click', '--outside-click', [CompletionResultType]::ParameterName, 'What a click outside the popup does: block (ignore it) or close (cancel the prompt) (e.g. --outside-click close)')
            [CompletionResult]::new('--title', '--title', [CompletionResultType]::ParameterName, 'Title shown at the top of the popup (e.g. --title "Git")')
            [CompletionResult]::new('--timeout', '--timeout', [CompletionResultType]::ParameterName, 'How long the popup stays open; an unanswered prompt then exits 124 and a notice just closes (e.g. --timeout 30s)')
            [CompletionResult]::new('--multi', '--multi', [CompletionResultType]::ParameterName, 'Allow ticking several items (e.g. zellij prompt choose --multi a b c)')
            [CompletionResult]::new('--labels', '--labels', [CompletionResultType]::ParameterName, 'Each stdin line is value<TAB>label (e.g. printf ''main\tMain branch\n'' | zellij prompt choose --labels)')
            [CompletionResult]::new('-0', '-0', [CompletionResultType]::ParameterName, 'Input and output are NUL-separated (e.g. find . -print0 | zellij prompt choose -0)')
            [CompletionResult]::new('--null', '--null', [CompletionResultType]::ParameterName, 'Input and output are NUL-separated (e.g. find . -print0 | zellij prompt choose -0)')
            [CompletionResult]::new('--json', '--json', [CompletionResultType]::ParameterName, 'Print JSON with the result and why the prompt ended (e.g. {"result":"cancelled"})')
            [CompletionResult]::new('--at-mouse', '--at-mouse', [CompletionResultType]::ParameterName, 'Open the popup where the mouse pointer last was, or at your cursor if the mouse has not moved yet (e.g. --at-mouse)')
            [CompletionResult]::new('--at-cursor', '--at-cursor', [CompletionResultType]::ParameterName, 'Open the popup just below your cursor, in the pane you are focused on (e.g. --at-cursor)')
            [CompletionResult]::new('--at-center', '--at-center', [CompletionResultType]::ParameterName, 'Open the popup in the middle of the screen instead of over the calling pane (e.g. --at-center)')
            [CompletionResult]::new('--capture-all-keys', '--capture-all-keys', [CompletionResultType]::ParameterName, 'Send every key to the prompt, including the ones bound to Zellij actions (e.g. --capture-all-keys)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;prompt;input' {
            [CompletionResult]::new('--placeholder', '--placeholder', [CompletionResultType]::ParameterName, 'Text shown while the field is empty (e.g. --placeholder "what changed")')
            [CompletionResult]::new('--validate', '--validate', [CompletionResultType]::ParameterName, 'A regular expression the answer must match (e.g. --validate ''^[a-z-]+$'')')
            [CompletionResult]::new('--default', '--default', [CompletionResultType]::ParameterName, 'Initial value, and the answer used when --timeout runs out (e.g. --default 8080)')
            [CompletionResult]::new('--outside-click', '--outside-click', [CompletionResultType]::ParameterName, 'What a click outside the popup does: block (ignore it) or close (cancel the prompt) (e.g. --outside-click close)')
            [CompletionResult]::new('--title', '--title', [CompletionResultType]::ParameterName, 'Title shown at the top of the popup (e.g. --title "Git")')
            [CompletionResult]::new('--timeout', '--timeout', [CompletionResultType]::ParameterName, 'How long the popup stays open; an unanswered prompt then exits 124 and a notice just closes (e.g. --timeout 30s)')
            [CompletionResult]::new('--required', '--required', [CompletionResultType]::ParameterName, 'Refuse an empty answer (e.g. --required)')
            [CompletionResult]::new('--json', '--json', [CompletionResultType]::ParameterName, 'Print JSON with the result and why the prompt ended (e.g. {"result":"cancelled"})')
            [CompletionResult]::new('--at-mouse', '--at-mouse', [CompletionResultType]::ParameterName, 'Open the popup where the mouse pointer last was, or at your cursor if the mouse has not moved yet (e.g. --at-mouse)')
            [CompletionResult]::new('--at-cursor', '--at-cursor', [CompletionResultType]::ParameterName, 'Open the popup just below your cursor, in the pane you are focused on (e.g. --at-cursor)')
            [CompletionResult]::new('--at-center', '--at-center', [CompletionResultType]::ParameterName, 'Open the popup in the middle of the screen instead of over the calling pane (e.g. --at-center)')
            [CompletionResult]::new('--capture-all-keys', '--capture-all-keys', [CompletionResultType]::ParameterName, 'Send every key to the prompt, including the ones bound to Zellij actions (e.g. --capture-all-keys)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;prompt;number' {
            [CompletionResult]::new('--min', '--min', [CompletionResultType]::ParameterName, 'Smallest allowed value (e.g. --min 1)')
            [CompletionResult]::new('--max', '--max', [CompletionResultType]::ParameterName, 'Largest allowed value (e.g. --max 65535)')
            [CompletionResult]::new('--step', '--step', [CompletionResultType]::ParameterName, 'Step used by the arrow keys (e.g. --step 10)')
            [CompletionResult]::new('--default', '--default', [CompletionResultType]::ParameterName, 'Initial value, and the answer used when --timeout runs out (e.g. --default 8080)')
            [CompletionResult]::new('--outside-click', '--outside-click', [CompletionResultType]::ParameterName, 'What a click outside the popup does: block (ignore it) or close (cancel the prompt) (e.g. --outside-click close)')
            [CompletionResult]::new('--title', '--title', [CompletionResultType]::ParameterName, 'Title shown at the top of the popup (e.g. --title "Git")')
            [CompletionResult]::new('--timeout', '--timeout', [CompletionResultType]::ParameterName, 'How long the popup stays open; an unanswered prompt then exits 124 and a notice just closes (e.g. --timeout 30s)')
            [CompletionResult]::new('--json', '--json', [CompletionResultType]::ParameterName, 'Print JSON with the result and why the prompt ended (e.g. {"result":"cancelled"})')
            [CompletionResult]::new('--at-mouse', '--at-mouse', [CompletionResultType]::ParameterName, 'Open the popup where the mouse pointer last was, or at your cursor if the mouse has not moved yet (e.g. --at-mouse)')
            [CompletionResult]::new('--at-cursor', '--at-cursor', [CompletionResultType]::ParameterName, 'Open the popup just below your cursor, in the pane you are focused on (e.g. --at-cursor)')
            [CompletionResult]::new('--at-center', '--at-center', [CompletionResultType]::ParameterName, 'Open the popup in the middle of the screen instead of over the calling pane (e.g. --at-center)')
            [CompletionResult]::new('--capture-all-keys', '--capture-all-keys', [CompletionResultType]::ParameterName, 'Send every key to the prompt, including the ones bound to Zellij actions (e.g. --capture-all-keys)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;prompt;toggle' {
            [CompletionResult]::new('--default', '--default', [CompletionResultType]::ParameterName, 'Initial value, and the answer used when --timeout runs out (e.g. --default 8080)')
            [CompletionResult]::new('--outside-click', '--outside-click', [CompletionResultType]::ParameterName, 'What a click outside the popup does: block (ignore it) or close (cancel the prompt) (e.g. --outside-click close)')
            [CompletionResult]::new('--title', '--title', [CompletionResultType]::ParameterName, 'Title shown at the top of the popup (e.g. --title "Git")')
            [CompletionResult]::new('--timeout', '--timeout', [CompletionResultType]::ParameterName, 'How long the popup stays open; an unanswered prompt then exits 124 and a notice just closes (e.g. --timeout 30s)')
            [CompletionResult]::new('--json', '--json', [CompletionResultType]::ParameterName, 'Print JSON with the result and why the prompt ended (e.g. {"result":"cancelled"})')
            [CompletionResult]::new('--at-mouse', '--at-mouse', [CompletionResultType]::ParameterName, 'Open the popup where the mouse pointer last was, or at your cursor if the mouse has not moved yet (e.g. --at-mouse)')
            [CompletionResult]::new('--at-cursor', '--at-cursor', [CompletionResultType]::ParameterName, 'Open the popup just below your cursor, in the pane you are focused on (e.g. --at-cursor)')
            [CompletionResult]::new('--at-center', '--at-center', [CompletionResultType]::ParameterName, 'Open the popup in the middle of the screen instead of over the calling pane (e.g. --at-center)')
            [CompletionResult]::new('--capture-all-keys', '--capture-all-keys', [CompletionResultType]::ParameterName, 'Send every key to the prompt, including the ones bound to Zellij actions (e.g. --capture-all-keys)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;prompt;select' {
            [CompletionResult]::new('--default', '--default', [CompletionResultType]::ParameterName, 'Initial value, and the answer used when --timeout runs out (e.g. --default 8080)')
            [CompletionResult]::new('--outside-click', '--outside-click', [CompletionResultType]::ParameterName, 'What a click outside the popup does: block (ignore it) or close (cancel the prompt) (e.g. --outside-click close)')
            [CompletionResult]::new('--title', '--title', [CompletionResultType]::ParameterName, 'Title shown at the top of the popup (e.g. --title "Git")')
            [CompletionResult]::new('--timeout', '--timeout', [CompletionResultType]::ParameterName, 'How long the popup stays open; an unanswered prompt then exits 124 and a notice just closes (e.g. --timeout 30s)')
            [CompletionResult]::new('--json', '--json', [CompletionResultType]::ParameterName, 'Print JSON with the result and why the prompt ended (e.g. {"result":"cancelled"})')
            [CompletionResult]::new('--at-mouse', '--at-mouse', [CompletionResultType]::ParameterName, 'Open the popup where the mouse pointer last was, or at your cursor if the mouse has not moved yet (e.g. --at-mouse)')
            [CompletionResult]::new('--at-cursor', '--at-cursor', [CompletionResultType]::ParameterName, 'Open the popup just below your cursor, in the pane you are focused on (e.g. --at-cursor)')
            [CompletionResult]::new('--at-center', '--at-center', [CompletionResultType]::ParameterName, 'Open the popup in the middle of the screen instead of over the calling pane (e.g. --at-center)')
            [CompletionResult]::new('--capture-all-keys', '--capture-all-keys', [CompletionResultType]::ParameterName, 'Send every key to the prompt, including the ones bound to Zellij actions (e.g. --capture-all-keys)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;prompt;menu' {
            [CompletionResult]::new('--item', '--item', [CompletionResultType]::ParameterName, 'An item written as value=Label (e.g. --item "rm=Delete")')
            [CompletionResult]::new('--default', '--default', [CompletionResultType]::ParameterName, 'Initial value, and the answer used when --timeout runs out (e.g. --default 8080)')
            [CompletionResult]::new('--outside-click', '--outside-click', [CompletionResultType]::ParameterName, 'What a click outside the popup does: block (ignore it) or close (cancel the prompt) (e.g. --outside-click close)')
            [CompletionResult]::new('--title', '--title', [CompletionResultType]::ParameterName, 'Title shown at the top of the popup (e.g. --title "Git")')
            [CompletionResult]::new('--timeout', '--timeout', [CompletionResultType]::ParameterName, 'How long the popup stays open; an unanswered prompt then exits 124 and a notice just closes (e.g. --timeout 30s)')
            [CompletionResult]::new('--json', '--json', [CompletionResultType]::ParameterName, 'Print JSON with the result and why the prompt ended (e.g. {"result":"cancelled"})')
            [CompletionResult]::new('--at-mouse', '--at-mouse', [CompletionResultType]::ParameterName, 'Open the popup where the mouse pointer last was, or at your cursor if the mouse has not moved yet (e.g. --at-mouse)')
            [CompletionResult]::new('--at-cursor', '--at-cursor', [CompletionResultType]::ParameterName, 'Open the popup just below your cursor, in the pane you are focused on (e.g. --at-cursor)')
            [CompletionResult]::new('--at-center', '--at-center', [CompletionResultType]::ParameterName, 'Open the popup in the middle of the screen instead of over the calling pane (e.g. --at-center)')
            [CompletionResult]::new('--capture-all-keys', '--capture-all-keys', [CompletionResultType]::ParameterName, 'Send every key to the prompt, including the ones bound to Zellij actions (e.g. --capture-all-keys)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;prompt;form' {
            [CompletionResult]::new('--spec', '--spec', [CompletionResultType]::ParameterName, 'File with the form description; read from stdin when not given (e.g. --spec form.json)')
            [CompletionResult]::new('--default', '--default', [CompletionResultType]::ParameterName, 'Initial value, and the answer used when --timeout runs out (e.g. --default 8080)')
            [CompletionResult]::new('--outside-click', '--outside-click', [CompletionResultType]::ParameterName, 'What a click outside the popup does: block (ignore it) or close (cancel the prompt) (e.g. --outside-click close)')
            [CompletionResult]::new('--title', '--title', [CompletionResultType]::ParameterName, 'Title shown at the top of the popup (e.g. --title "Git")')
            [CompletionResult]::new('--timeout', '--timeout', [CompletionResultType]::ParameterName, 'How long the popup stays open; an unanswered prompt then exits 124 and a notice just closes (e.g. --timeout 30s)')
            [CompletionResult]::new('--json', '--json', [CompletionResultType]::ParameterName, 'Print JSON with the result and why the prompt ended (e.g. {"result":"cancelled"})')
            [CompletionResult]::new('--at-mouse', '--at-mouse', [CompletionResultType]::ParameterName, 'Open the popup where the mouse pointer last was, or at your cursor if the mouse has not moved yet (e.g. --at-mouse)')
            [CompletionResult]::new('--at-cursor', '--at-cursor', [CompletionResultType]::ParameterName, 'Open the popup just below your cursor, in the pane you are focused on (e.g. --at-cursor)')
            [CompletionResult]::new('--at-center', '--at-center', [CompletionResultType]::ParameterName, 'Open the popup in the middle of the screen instead of over the calling pane (e.g. --at-center)')
            [CompletionResult]::new('--capture-all-keys', '--capture-all-keys', [CompletionResultType]::ParameterName, 'Send every key to the prompt, including the ones bound to Zellij actions (e.g. --capture-all-keys)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;prompt;notify' {
            [CompletionResult]::new('--at', '--at', [CompletionResultType]::ParameterName, 'Where to show it: top-right, top-left, bottom-right, bottom-left, pane, center, mouse or cursor (e.g. --at bottom-right)')
            [CompletionResult]::new('--title', '--title', [CompletionResultType]::ParameterName, 'Title shown at the top of the popup (e.g. --title "Git")')
            [CompletionResult]::new('--timeout', '--timeout', [CompletionResultType]::ParameterName, 'How long the popup stays open; an unanswered prompt then exits 124 and a notice just closes (e.g. --timeout 30s)')
            [CompletionResult]::new('--no-pane-name', '--no-pane-name', [CompletionResultType]::ParameterName, 'Leave out the line with the name of the pane that sent the notice (e.g. --no-pane-name)')
            [CompletionResult]::new('--no-tab-name', '--no-tab-name', [CompletionResultType]::ParameterName, 'Leave out the line with the tab name, shown when the pane that sent the notice is in another tab (e.g. --no-tab-name)')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            break
        }
        'zellij;prompt;help' {
            [CompletionResult]::new('confirm', 'confirm', [CompletionResultType]::ParameterValue, 'Ask a yes/no question; the exit code is the answer (e.g. zellij prompt confirm "Force push?" --yes Push --no Cancel)')
            [CompletionResult]::new('choose', 'choose', [CompletionResultType]::ParameterValue, 'Choose one or more items from the arguments or from stdin, one per line (e.g. git branch | zellij prompt choose)')
            [CompletionResult]::new('input', 'input', [CompletionResultType]::ParameterValue, 'Ask for a line of text (e.g. zellij prompt input "Commit message" --required)')
            [CompletionResult]::new('number', 'number', [CompletionResultType]::ParameterValue, 'Ask for a whole number (e.g. zellij prompt number Port --min 1 --max 65535 --default 8080)')
            [CompletionResult]::new('toggle', 'toggle', [CompletionResultType]::ParameterValue, 'Ask for on or off; prints true or false (e.g. zellij prompt toggle "Enable CI" --default on)')
            [CompletionResult]::new('select', 'select', [CompletionResultType]::ParameterValue, 'Choose one value from a dropdown (e.g. zellij prompt select License MIT Apache-2.0)')
            [CompletionResult]::new('menu', 'menu', [CompletionResultType]::ParameterValue, 'Show a menu and print the chosen item (e.g. zellij prompt menu Open Rename Delete)')
            [CompletionResult]::new('form', 'form', [CompletionResultType]::ParameterValue, 'Show several fields described in JSON and print one JSON object (e.g. zellij prompt form --spec form.json)')
            [CompletionResult]::new('notify', 'notify', [CompletionResultType]::ParameterValue, 'Show a notice that does not take the keyboard and return at once with exit 0 (e.g. zellij prompt notify "Build finished" --timeout 5s)')
            [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
            break
        }
        'zellij;prompt;help;confirm' {
            break
        }
        'zellij;prompt;help;choose' {
            break
        }
        'zellij;prompt;help;input' {
            break
        }
        'zellij;prompt;help;number' {
            break
        }
        'zellij;prompt;help;toggle' {
            break
        }
        'zellij;prompt;help;select' {
            break
        }
        'zellij;prompt;help;menu' {
            break
        }
        'zellij;prompt;help;form' {
            break
        }
        'zellij;prompt;help;notify' {
            break
        }
        'zellij;prompt;help;help' {
            break
        }
        'zellij;terminal' {
            [CompletionResult]::new('--index', '--index', [CompletionResultType]::ParameterName, 'Number of the session index in the active sessions ordered creation date')
            [CompletionResult]::new('-t', '-t', [CompletionResultType]::ParameterName, 'Authentication token for remote sessions')
            [CompletionResult]::new('--token', '--token', [CompletionResultType]::ParameterName, 'Authentication token for remote sessions')
            [CompletionResult]::new('--ca-cert', '--ca-cert', [CompletionResultType]::ParameterName, 'Path to a custom CA certificate (PEM format) for verifying the remote server')
            [CompletionResult]::new('--record', '--record', [CompletionResultType]::ParameterName, 'Record the received message stream to a fixture file')
            [CompletionResult]::new('--rows', '--rows', [CompletionResultType]::ParameterName, 'Rows to advertise while headless')
            [CompletionResult]::new('--cols', '--cols', [CompletionResultType]::ParameterName, 'Columns to advertise while headless')
            [CompletionResult]::new('--cell-width', '--cell-width', [CompletionResultType]::ParameterName, 'Character cell width in pixels to advertise while headless')
            [CompletionResult]::new('--cell-height', '--cell-height', [CompletionResultType]::ParameterName, 'Character cell height in pixels to advertise while headless')
            [CompletionResult]::new('--duration-secs', '--duration-secs', [CompletionResultType]::ParameterName, 'Detach after this many seconds')
            [CompletionResult]::new('--startup-mode', '--startup-mode', [CompletionResultType]::ParameterName, 'Open the window windowed, maximized, fullscreen, or the way the last one was closed (remember), overriding startup_mode in the terminal section of the configuration')
            [CompletionResult]::new('--socket-dir', '--socket-dir', [CompletionResultType]::ParameterName, 'Use this folder for session sockets instead of the default, so this window, its desktop app and its sessions are separate from every other Zellij (same as setting ZELLIJ_SOCKET_DIR)')
            [CompletionResult]::new('-e', '-e', [CompletionResultType]::ParameterName, 'Run this command (and every argument after it) as the first pane, close the pane when it exits, and wait for it, exiting with its exit code (as terminal emulators do)')
            [CompletionResult]::new('--working-directory', '--working-directory', [CompletionResultType]::ParameterName, 'Start in this folder instead of the current one')
            [CompletionResult]::new('-c', '-c', [CompletionResultType]::ParameterName, 'Create a session if one does not exist')
            [CompletionResult]::new('--create', '--create', [CompletionResultType]::ParameterName, 'Create a session if one does not exist')
            [CompletionResult]::new('-f', '-f', [CompletionResultType]::ParameterName, 'If resurrecting a dead session, immediately run all its commands on startup')
            [CompletionResult]::new('--force-run-commands', '--force-run-commands', [CompletionResultType]::ParameterName, 'If resurrecting a dead session, immediately run all its commands on startup')
            [CompletionResult]::new('-r', '-r', [CompletionResultType]::ParameterName, 'Save session for automatic re-authentication (4 weeks)')
            [CompletionResult]::new('--remember', '--remember', [CompletionResultType]::ParameterName, 'Save session for automatic re-authentication (4 weeks)')
            [CompletionResult]::new('--forget', '--forget', [CompletionResultType]::ParameterName, 'Delete saved session before connecting')
            [CompletionResult]::new('--insecure', '--insecure', [CompletionResultType]::ParameterName, 'Skip TLS certificate validation (DANGEROUS — development only)')
            [CompletionResult]::new('--close-on-exit', '--close-on-exit', [CompletionResultType]::ParameterName, 'Close the initial command''s pane immediately when it exits')
            [CompletionResult]::new('--start-suspended', '--start-suspended', [CompletionResultType]::ParameterName, 'Start the initial command suspended, only running it after you first press ENTER')
            [CompletionResult]::new('--watch', '--watch', [CompletionResultType]::ParameterName, 'Follow the screen of the session''s first client, read-only')
            [CompletionResult]::new('--headless', '--headless', [CompletionResultType]::ParameterName, 'Render nothing and open no window; for fixture capture and debugging')
            [CompletionResult]::new('--standalone', '--standalone', [CompletionResultType]::ParameterName, 'Open this window on its own instead of handing it to the running desktop app (no tray, no notifications from this process)')
            [CompletionResult]::new('--inbox', '--inbox', [CompletionResultType]::ParameterName, 'Show or hide the inbox panel of the running desktop app (starting it if needed), for a desktop keyboard shortcut')
            [CompletionResult]::new('--sessions', '--sessions', [CompletionResultType]::ParameterName, 'Show or hide the sessions panel of the running desktop app (starting it if needed), for a desktop keyboard shortcut')
            [CompletionResult]::new('--hold', '--hold', [CompletionResultType]::ParameterName, 'Keep the command''s pane open after the command exits, showing its output (requires a command)')
            [CompletionResult]::new('--background', '--background', [CompletionResultType]::ParameterName, 'Start the desktop app without opening a window')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help')
            [CompletionResult]::new('options', 'options', [CompletionResultType]::ParameterValue, 'Change the behaviour of zellij')
            [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
            break
        }
        'zellij;terminal;options' {
            [CompletionResult]::new('--simplified-ui', '--simplified-ui', [CompletionResultType]::ParameterName, 'Allow plugins to use a more simplified layout that is compatible with more fonts (true or false)')
            [CompletionResult]::new('--theme', '--theme', [CompletionResultType]::ParameterName, 'Set the default theme')
            [CompletionResult]::new('--theme-dark', '--theme-dark', [CompletionResultType]::ParameterName, 'Theme name to apply when the host terminal reports a dark color palette (CSI 2031 / DSR 997). Requires `theme_light` to also be set; if either is missing the static `theme` remains authoritative')
            [CompletionResult]::new('--theme-light', '--theme-light', [CompletionResultType]::ParameterName, 'Theme name to apply when the host terminal reports a light color palette (CSI 2031 / DSR 997). Requires `theme_dark` to also be set; if either is missing the static `theme` remains authoritative')
            [CompletionResult]::new('--explicit-theme-hue', '--explicit-theme-hue', [CompletionResultType]::ParameterName, 'Pin the session to a dark or light appearance ("dark" or "light"), resolved before the first render and kept authoritative over ambient host terminal reports (CSI 2031 / DSR 997). When unset, the session follows the host terminal')
            [CompletionResult]::new('--default-mode', '--default-mode', [CompletionResultType]::ParameterName, 'Set the default mode')
            [CompletionResult]::new('--default-shell', '--default-shell', [CompletionResultType]::ParameterName, 'Set the default shell')
            [CompletionResult]::new('--default-cwd', '--default-cwd', [CompletionResultType]::ParameterName, 'Set the default cwd')
            [CompletionResult]::new('--default-layout', '--default-layout', [CompletionResultType]::ParameterName, 'Set the default layout')
            [CompletionResult]::new('--layout-dir', '--layout-dir', [CompletionResultType]::ParameterName, 'Set the layout_dir, defaults to subdirectory of config dir')
            [CompletionResult]::new('--theme-dir', '--theme-dir', [CompletionResultType]::ParameterName, 'Set the theme_dir, defaults to subdirectory of config dir')
            [CompletionResult]::new('--keybinds-dir', '--keybinds-dir', [CompletionResultType]::ParameterName, 'Set the keybinds_dir, defaults to subdirectory of config dir')
            [CompletionResult]::new('--keybinds-preset', '--keybinds-preset', [CompletionResultType]::ParameterName, 'Use this keybinding preset for this session: a name from the keybinds folder, a built-in preset, or a path to a preset file')
            [CompletionResult]::new('--keybinds-primary', '--keybinds-primary', [CompletionResultType]::ParameterName, 'The primary leader key for the keybinding preset (for example "Ctrl")')
            [CompletionResult]::new('--keybinds-secondary', '--keybinds-secondary', [CompletionResultType]::ParameterName, 'The secondary leader key for the keybinding preset (for example "Alt")')
            [CompletionResult]::new('--keybinds-unlock', '--keybinds-unlock', [CompletionResultType]::ParameterName, 'The unlock key for the keybinding preset (for example "Ctrl g")')
            [CompletionResult]::new('--mouse-mode', '--mouse-mode', [CompletionResultType]::ParameterName, 'Set the handling of mouse events (true or false) Can be temporarily bypassed by the [SHIFT] key')
            [CompletionResult]::new('--pane-frames', '--pane-frames', [CompletionResultType]::ParameterName, 'Set display of the pane frames (true or false)')
            [CompletionResult]::new('--pane-frame-style', '--pane-frame-style', [CompletionResultType]::ParameterName, 'pane-frame-style')
            [CompletionResult]::new('--mirror-session', '--mirror-session', [CompletionResultType]::ParameterName, 'Mirror session when multiple users are connected (true or false)')
            [CompletionResult]::new('--on-force-close', '--on-force-close', [CompletionResultType]::ParameterName, 'Set behaviour on force close (quit or detach)')
            [CompletionResult]::new('--scroll-buffer-size', '--scroll-buffer-size', [CompletionResultType]::ParameterName, 'scroll-buffer-size')
            [CompletionResult]::new('--copy-command', '--copy-command', [CompletionResultType]::ParameterName, 'Switch to using a user supplied command for clipboard instead of OSC52')
            [CompletionResult]::new('--copy-clipboard', '--copy-clipboard', [CompletionResultType]::ParameterName, 'OSC52 destination clipboard')
            [CompletionResult]::new('--copy-on-select', '--copy-on-select', [CompletionResultType]::ParameterName, 'Automatically copy when selecting text (true or false)')
            [CompletionResult]::new('--osc8-hyperlinks', '--osc8-hyperlinks', [CompletionResultType]::ParameterName, 'Enable OSC8 hyperlink output (true or false)')
            [CompletionResult]::new('--scrollback-editor', '--scrollback-editor', [CompletionResultType]::ParameterName, 'Explicit full path to open the scrollback editor (default is $EDITOR or $VISUAL)')
            [CompletionResult]::new('--session-name', '--session-name', [CompletionResultType]::ParameterName, 'The name of the session to create when starting Zellij')
            [CompletionResult]::new('--attach-to-session', '--attach-to-session', [CompletionResultType]::ParameterName, 'Whether to attach to a session specified in "session-name" if it exists')
            [CompletionResult]::new('--auto-layout', '--auto-layout', [CompletionResultType]::ParameterName, 'Whether to lay out panes in a predefined set of layouts whenever possible')
            [CompletionResult]::new('--session-serialization', '--session-serialization', [CompletionResultType]::ParameterName, 'Whether sessions should be serialized to the HD so that they can be later resurrected, default is true')
            [CompletionResult]::new('--serialize-pane-viewport', '--serialize-pane-viewport', [CompletionResultType]::ParameterName, 'Whether pane viewports are serialized along with the session, default is false')
            [CompletionResult]::new('--scrollback-lines-to-serialize', '--scrollback-lines-to-serialize', [CompletionResultType]::ParameterName, 'Scrollback lines to serialize along with the pane viewport when serializing sessions, 0 defaults to the scrollback size. If this number is higher than the scrollback size, it will also default to the scrollback size')
            [CompletionResult]::new('--styled-underlines', '--styled-underlines', [CompletionResultType]::ParameterName, 'Whether to use ANSI styled underlines')
            [CompletionResult]::new('--serialization-interval', '--serialization-interval', [CompletionResultType]::ParameterName, 'The interval at which to serialize sessions for resurrection (in seconds)')
            [CompletionResult]::new('--disable-session-metadata', '--disable-session-metadata', [CompletionResultType]::ParameterName, 'If true, will disable writing session metadata to disk')
            [CompletionResult]::new('--support-kitty-keyboard-protocol', '--support-kitty-keyboard-protocol', [CompletionResultType]::ParameterName, 'Whether to enable support for the Kitty keyboard protocol (must also be supported by the host terminal), defaults to true if the terminal supports it')
            [CompletionResult]::new('--support-kitty-graphics-protocol', '--support-kitty-graphics-protocol', [CompletionResultType]::ParameterName, 'Whether to enable support for the Kitty graphics (image) protocol (must also be supported by the host terminal), defaults to true if the terminal supports it')
            [CompletionResult]::new('--grapheme-clusters', '--grapheme-clusters', [CompletionResultType]::ParameterName, 'Count each grapheme cluster (an emoji sequence, a letter with its accents) as one unit of width, as the Unicode standard does (true or false, default true). When false, widths are counted per code point and programs may still ask for clusters with mode 2027')
            [CompletionResult]::new('--mirror-resizes-source-pane', '--mirror-resizes-source-pane', [CompletionResultType]::ParameterName, 'Whether a focused mirror of a pane may resize that pane''s program to the mirror''s size, and whether new mirrors resize their source pane by default (true or false, default true)')
            [CompletionResult]::new('--live-view-release-key', '--live-view-release-key', [CompletionResultType]::ParameterName, 'An extra key that gives typing back to a plugin while a live pane view inside it is taking the keyboard (default: none, Alt Enter, the inbox key or a click outside always do it; a key written twice means pressing it twice)')
            [CompletionResult]::new('--web-server', '--web-server', [CompletionResultType]::ParameterName, 'Whether to make sure a local web server is running when a new Zellij session starts. This web server will allow creating new sessions and attaching to existing ones that have opted in to being shared in the browser')
            [CompletionResult]::new('--web-sharing', '--web-sharing', [CompletionResultType]::ParameterName, 'Whether to allow new sessions to be shared through a local web server, assuming one is running (see the `web_server` option for more details)')
            [CompletionResult]::new('--stacked-resize', '--stacked-resize', [CompletionResultType]::ParameterName, 'Whether to stack panes when resizing beyond a certain size default is true')
            [CompletionResult]::new('--stacked-pane-list', '--stacked-pane-list', [CompletionResultType]::ParameterName, 'stacked-pane-list')
            [CompletionResult]::new('--stacked-pane-list-orientation', '--stacked-pane-list-orientation', [CompletionResultType]::ParameterName, 'Whether new stacks show their titles in a column (vertical) or in a row (horizontal) default is vertical')
            [CompletionResult]::new('--show-startup-tips', '--show-startup-tips', [CompletionResultType]::ParameterName, 'Whether to show startup tips when starting a new session default is true')
            [CompletionResult]::new('--show-release-notes', '--show-release-notes', [CompletionResultType]::ParameterName, 'Whether to show release notes on first run of a new version default is true')
            [CompletionResult]::new('--show-setup-screen', '--show-setup-screen', [CompletionResultType]::ParameterName, 'Whether to offer the desktop integration setup screen when a new session starts default is true')
            [CompletionResult]::new('--advanced-mouse-actions', '--advanced-mouse-actions', [CompletionResultType]::ParameterName, 'Whether to enable mouse hover effects and pane grouping functionality default is true')
            [CompletionResult]::new('--mouse-scroll-resize', '--mouse-scroll-resize', [CompletionResultType]::ParameterName, 'Whether Ctrl+ScrollWheel resizes panes default is true')
            [CompletionResult]::new('--scroll-mode-sync', '--scroll-mode-sync', [CompletionResultType]::ParameterName, 'Whether scrolling a pane implicitly enters (and leaving the scroll implicitly exits) Scroll mode default is true')
            [CompletionResult]::new('--mouse-hover-effects', '--mouse-hover-effects', [CompletionResultType]::ParameterName, 'Whether to enable mouse hover visual effects (frame highlight and help text) default is true')
            [CompletionResult]::new('--mouse-hover-tips', '--mouse-hover-tips', [CompletionResultType]::ParameterName, 'Whether to show mouse hover help-text tips (resize help and group shortcuts) default is true')
            [CompletionResult]::new('--visual-bell', '--visual-bell', [CompletionResultType]::ParameterName, 'Whether to show visual bell indicators (pane/tab frame flash and [!] suffix) default is true')
            [CompletionResult]::new('--focus-follows-mouse', '--focus-follows-mouse', [CompletionResultType]::ParameterName, 'Whether to focus panes on mouse hover (true or false) default is false')
            [CompletionResult]::new('--mouse-click-through', '--mouse-click-through', [CompletionResultType]::ParameterName, 'Whether clicking a pane to focus it also sends the click into the pane (true or false) default is false')
            [CompletionResult]::new('--context-menu-enabled', '--context-menu-enabled', [CompletionResultType]::ParameterName, 'Whether a right click opens the right-click menu (true or false), default is true')
            [CompletionResult]::new('--osc133-command-selection', '--osc133-command-selection', [CompletionResultType]::ParameterName, 'Whether triple-clicking inside shell-marked (OSC 133) command output selects the command and its output rather than the logical line default is true')
            [CompletionResult]::new('--word-separators', '--word-separators', [CompletionResultType]::ParameterName, 'Characters that terminate a word when double-clicking to select it, in addition to whitespace (which is always a separator) default is "[]{}<>()"')
            [CompletionResult]::new('--host-notification-protocol', '--host-notification-protocol', [CompletionResultType]::ParameterName, 'host-notification-protocol')
            [CompletionResult]::new('--post-command-discovery-hook', '--post-command-discovery-hook', [CompletionResultType]::ParameterName, 'A command to run after the discovery of running commands when serializing, for the purpose of manipulating the command (eg. with a regex) before it gets serialized')
            [CompletionResult]::new('--client-async-worker-tasks', '--client-async-worker-tasks', [CompletionResultType]::ParameterName, 'Number of background threads used by `zellij attach <url>` when it connects to a session on another machine. One set is made for that program, not one per client; the web server, browser clients and local sessions are not affected')
            [CompletionResult]::new('--nested-session-handling', '--nested-session-handling', [CompletionResultType]::ParameterName, 'How to handle a nested Zellij session detected inside a pane (ask, fullscreen, descend, never)')
            [CompletionResult]::new('--dangerously-enable-paste-buffer-read', '--dangerously-enable-paste-buffer-read', [CompletionResultType]::ParameterName, 'dangerously-enable-paste-buffer-read')
            [CompletionResult]::new('--session-indicator', '--session-indicator', [CompletionResultType]::ParameterName, 'Whether to show the other sessions indicator in the tab bar and compact bar (true or false), default is true')
            [CompletionResult]::new('--swap-layout-notification', '--swap-layout-notification', [CompletionResultType]::ParameterName, 'Whether to briefly show the new swap layout name when it is changed (true or false), default is true')
            [CompletionResult]::new('--on-quit', '--on-quit', [CompletionResultType]::ParameterName, 'What the quit action does: ask_quit (ask, Quit preselected), ask_detach (ask, Detach preselected), quit or detach. Default is ask_quit')
            [CompletionResult]::new('--bars-hidden-on-start', '--bars-hidden-on-start', [CompletionResultType]::ParameterName, 'Which bars a new session starts with hidden: bar names separated by commas (eg. tab-bar,status-bar), all or none. Default is none')
            [CompletionResult]::new('--hidden-bars-notification', '--hidden-bars-notification', [CompletionResultType]::ParameterName, 'Whether to briefly show what was hidden and how to show it again when bars are hidden (true or false), default is true')
            [CompletionResult]::new('--mode-hints-when-bars-hidden', '--mode-hints-when-bars-hidden', [CompletionResultType]::ParameterName, 'Whether to show the current mode''s keys in a corner while a bar that would show them is hidden (true or false), default is true')
            [CompletionResult]::new('-h', '-h', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            [CompletionResult]::new('--help', '--help', [CompletionResultType]::ParameterName, 'Print help (see more with ''--help'')')
            break
        }
        'zellij;terminal;help' {
            [CompletionResult]::new('options', 'options', [CompletionResultType]::ParameterValue, 'Change the behaviour of zellij')
            [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
            break
        }
        'zellij;terminal;help;options' {
            break
        }
        'zellij;terminal;help;help' {
            break
        }
        'zellij;help' {
            [CompletionResult]::new('options', 'options', [CompletionResultType]::ParameterValue, 'Change the behaviour of zellij')
            [CompletionResult]::new('setup', 'setup', [CompletionResultType]::ParameterValue, 'Setup zellij and check its configuration')
            [CompletionResult]::new('web', 'web', [CompletionResultType]::ParameterValue, 'Run a web server to serve terminal sessions')
            [CompletionResult]::new('action', 'action', [CompletionResultType]::ParameterValue, 'Send actions to a specific session')
            [CompletionResult]::new('list-sessions', 'list-sessions', [CompletionResultType]::ParameterValue, 'List active sessions')
            [CompletionResult]::new('list-aliases', 'list-aliases', [CompletionResultType]::ParameterValue, 'List existing plugin aliases')
            [CompletionResult]::new('attach', 'attach', [CompletionResultType]::ParameterValue, 'Attach to a session')
            [CompletionResult]::new('watch', 'watch', [CompletionResultType]::ParameterValue, 'Watch a session (read-only)')
            [CompletionResult]::new('kill-session', 'kill-session', [CompletionResultType]::ParameterValue, 'Kill a specific session')
            [CompletionResult]::new('delete-session', 'delete-session', [CompletionResultType]::ParameterValue, 'Delete a specific session')
            [CompletionResult]::new('kill-all-sessions', 'kill-all-sessions', [CompletionResultType]::ParameterValue, 'Kill all sessions')
            [CompletionResult]::new('delete-all-sessions', 'delete-all-sessions', [CompletionResultType]::ParameterValue, 'Delete all sessions')
            [CompletionResult]::new('run', 'run', [CompletionResultType]::ParameterValue, 'Run a command in a new pane Returns: Created pane ID (format: terminal_<id>)')
            [CompletionResult]::new('plugin', 'plugin', [CompletionResultType]::ParameterValue, 'Load a plugin Returns: Created pane ID (format: plugin_<id>)')
            [CompletionResult]::new('edit', 'edit', [CompletionResultType]::ParameterValue, 'Edit file with default $EDITOR / $VISUAL Returns: Created pane ID (format: terminal_<id>)')
            [CompletionResult]::new('pipe', 'pipe', [CompletionResultType]::ParameterValue, 'Send data to one or more plugins, launch them if they are not running')
            [CompletionResult]::new('subscribe', 'subscribe', [CompletionResultType]::ParameterValue, 'Subscribe to pane render updates (viewport and scrollback)')
            [CompletionResult]::new('events', 'events', [CompletionResultType]::ParameterValue, 'Stream structured session events (pane, tab, focus, mode, client and session changes) as JSON lines')
            [CompletionResult]::new('prompt', 'prompt', [CompletionResultType]::ParameterValue, 'Show a UI element to the person at the terminal and print their answer (e.g. zellij prompt confirm "Deploy?")')
            [CompletionResult]::new('terminal', 'terminal', [CompletionResultType]::ParameterValue, 'Open a session in the Zellij terminal, without another terminal emulator')
            [CompletionResult]::new('help', 'help', [CompletionResultType]::ParameterValue, 'Print this message or the help of the given subcommand(s)')
            break
        }
        'zellij;help;options' {
            break
        }
        'zellij;help;setup' {
            break
        }
        'zellij;help;web' {
            break
        }
        'zellij;help;action' {
            [CompletionResult]::new('write', 'write', [CompletionResultType]::ParameterValue, 'Write bytes to the terminal')
            [CompletionResult]::new('write-chars', 'write-chars', [CompletionResultType]::ParameterValue, 'Write characters to the terminal')
            [CompletionResult]::new('paste', 'paste', [CompletionResultType]::ParameterValue, 'Paste text to the terminal (using bracketed paste mode)')
            [CompletionResult]::new('send-keys', 'send-keys', [CompletionResultType]::ParameterValue, 'Send one or more keys to the terminal (e.g., "Ctrl a", "F1", "Alt Shift b")')
            [CompletionResult]::new('resize', 'resize', [CompletionResultType]::ParameterValue, '[increase|decrease] the focused panes area at the [left|down|up|right] border')
            [CompletionResult]::new('focus-next-pane', 'focus-next-pane', [CompletionResultType]::ParameterValue, 'Change focus to the next pane')
            [CompletionResult]::new('focus-previous-pane', 'focus-previous-pane', [CompletionResultType]::ParameterValue, 'Change focus to the previous pane')
            [CompletionResult]::new('focus-pane-id', 'focus-pane-id', [CompletionResultType]::ParameterValue, 'Focus a specific pane by its ID')
            [CompletionResult]::new('focus-last-pane', 'focus-last-pane', [CompletionResultType]::ParameterValue, 'Change focus to the last focused frame')
            [CompletionResult]::new('move-focus', 'move-focus', [CompletionResultType]::ParameterValue, 'Move the focused pane in the specified direction. [right|left|up|down]')
            [CompletionResult]::new('move-focus-or-tab', 'move-focus-or-tab', [CompletionResultType]::ParameterValue, 'Move focus to the pane or tab (if on screen edge) in the specified direction [right|left|up|down]')
            [CompletionResult]::new('move-pane', 'move-pane', [CompletionResultType]::ParameterValue, 'Change the location of the focused pane in the specified direction or rotate forwrads [right|left|up|down]')
            [CompletionResult]::new('move-pane-backwards', 'move-pane-backwards', [CompletionResultType]::ParameterValue, 'Rotate the location of the previous pane backwards')
            [CompletionResult]::new('clear', 'clear', [CompletionResultType]::ParameterValue, 'Clear all buffers for a focused pane')
            [CompletionResult]::new('dump-screen', 'dump-screen', [CompletionResultType]::ParameterValue, 'Dumps the viewport and optionally scrollback of a pane to a file or STDOUT')
            [CompletionResult]::new('dump-layout', 'dump-layout', [CompletionResultType]::ParameterValue, 'Dump current layout to stdout')
            [CompletionResult]::new('save-session', 'save-session', [CompletionResultType]::ParameterValue, 'Save the current session state to disk immediately')
            [CompletionResult]::new('edit-scrollback', 'edit-scrollback', [CompletionResultType]::ParameterValue, 'Open the pane scrollback in your default editor')
            [CompletionResult]::new('scroll-up', 'scroll-up', [CompletionResultType]::ParameterValue, 'Scroll up in the focused pane')
            [CompletionResult]::new('scroll-down', 'scroll-down', [CompletionResultType]::ParameterValue, 'Scroll down in focus pane')
            [CompletionResult]::new('scroll-to-bottom', 'scroll-to-bottom', [CompletionResultType]::ParameterValue, 'Scroll down to bottom in focus pane')
            [CompletionResult]::new('scroll-to-top', 'scroll-to-top', [CompletionResultType]::ParameterValue, 'Scroll up to top in focus pane')
            [CompletionResult]::new('page-scroll-up', 'page-scroll-up', [CompletionResultType]::ParameterValue, 'Scroll up one page in focus pane')
            [CompletionResult]::new('page-scroll-down', 'page-scroll-down', [CompletionResultType]::ParameterValue, 'Scroll down one page in focus pane')
            [CompletionResult]::new('half-page-scroll-up', 'half-page-scroll-up', [CompletionResultType]::ParameterValue, 'Scroll up half page in focus pane')
            [CompletionResult]::new('half-page-scroll-down', 'half-page-scroll-down', [CompletionResultType]::ParameterValue, 'Scroll down half page in focus pane')
            [CompletionResult]::new('toggle-fullscreen', 'toggle-fullscreen', [CompletionResultType]::ParameterValue, 'Toggle between fullscreen focus pane and normal layout')
            [CompletionResult]::new('toggle-no-ui-fullscreen', 'toggle-no-ui-fullscreen', [CompletionResultType]::ParameterValue, 'Toggle between fullscreen over the entire display (including the UI bars) and normal layout')
            [CompletionResult]::new('toggle-pane-frames', 'toggle-pane-frames', [CompletionResultType]::ParameterValue, 'Toggle frames around panes in the UI')
            [CompletionResult]::new('toggle-stack-list-orientation', 'toggle-stack-list-orientation', [CompletionResultType]::ParameterValue, 'Switch the focused stack between showing its titles in a column (vertical) and in a row (horizontal)')
            [CompletionResult]::new('set-pane-frame-style', 'set-pane-frame-style', [CompletionResultType]::ParameterValue, 'set-pane-frame-style')
            [CompletionResult]::new('toggle-bars', 'toggle-bars', [CompletionResultType]::ParameterValue, 'Show all bars if any are hidden, otherwise hide the named bars (all bars if none are named)')
            [CompletionResult]::new('hide-bars', 'hide-bars', [CompletionResultType]::ParameterValue, 'Hide the named bars (all bars if none are named) in every tab')
            [CompletionResult]::new('show-bars', 'show-bars', [CompletionResultType]::ParameterValue, 'Show all hidden bars')
            [CompletionResult]::new('toggle-active-sync-tab', 'toggle-active-sync-tab', [CompletionResultType]::ParameterValue, 'Toggle between sending text commands to all panes on the current tab and normal mode')
            [CompletionResult]::new('new-pane', 'new-pane', [CompletionResultType]::ParameterValue, 'Open a new pane in the specified direction [right|down] If no direction is specified, will try to use the biggest available space. Returns: Created pane ID (format: terminal_<id> or plugin_<id>)')
            [CompletionResult]::new('edit', 'edit', [CompletionResultType]::ParameterValue, 'Open the specified file in a new zellij pane with your default EDITOR Returns: Created pane ID (format: terminal_<id>)')
            [CompletionResult]::new('switch-mode', 'switch-mode', [CompletionResultType]::ParameterValue, 'Switch input mode of all connected clients [locked|pane|tab|resize|move|search|session]')
            [CompletionResult]::new('toggle-pane-embed-or-floating', 'toggle-pane-embed-or-floating', [CompletionResultType]::ParameterValue, 'Embed focused pane if floating or float focused pane if embedded')
            [CompletionResult]::new('toggle-floating-panes', 'toggle-floating-panes', [CompletionResultType]::ParameterValue, 'Toggle the visibility of all floating panes in the current Tab, open one if none exist')
            [CompletionResult]::new('show-floating-panes', 'show-floating-panes', [CompletionResultType]::ParameterValue, 'Show all floating panes in the specified tab (or active tab if tab_id is not provided)')
            [CompletionResult]::new('hide-floating-panes', 'hide-floating-panes', [CompletionResultType]::ParameterValue, 'Hide all floating panes in the specified tab (or active tab if tab_id is not provided)')
            [CompletionResult]::new('are-floating-panes-visible', 'are-floating-panes-visible', [CompletionResultType]::ParameterValue, 'Check if floating panes are visible in the specified tab (or active tab)')
            [CompletionResult]::new('close-pane', 'close-pane', [CompletionResultType]::ParameterValue, 'Close the focused pane')
            [CompletionResult]::new('rename-pane', 'rename-pane', [CompletionResultType]::ParameterValue, 'Renames the focused pane')
            [CompletionResult]::new('undo-rename-pane', 'undo-rename-pane', [CompletionResultType]::ParameterValue, 'Remove a previously set pane name')
            [CompletionResult]::new('go-to-next-tab', 'go-to-next-tab', [CompletionResultType]::ParameterValue, 'Go to the next tab')
            [CompletionResult]::new('go-to-previous-tab', 'go-to-previous-tab', [CompletionResultType]::ParameterValue, 'Go to the previous tab')
            [CompletionResult]::new('close-tab', 'close-tab', [CompletionResultType]::ParameterValue, 'Close the current tab')
            [CompletionResult]::new('go-to-tab', 'go-to-tab', [CompletionResultType]::ParameterValue, 'Go to tab with index [index]')
            [CompletionResult]::new('go-to-tab-name', 'go-to-tab-name', [CompletionResultType]::ParameterValue, 'Go to tab with name [name]')
            [CompletionResult]::new('rename-tab', 'rename-tab', [CompletionResultType]::ParameterValue, 'Renames the focused pane')
            [CompletionResult]::new('undo-rename-tab', 'undo-rename-tab', [CompletionResultType]::ParameterValue, 'Remove a previously set tab name')
            [CompletionResult]::new('go-to-tab-by-id', 'go-to-tab-by-id', [CompletionResultType]::ParameterValue, 'Go to tab with stable ID')
            [CompletionResult]::new('close-tab-by-id', 'close-tab-by-id', [CompletionResultType]::ParameterValue, 'Close tab with stable ID')
            [CompletionResult]::new('rename-tab-by-id', 'rename-tab-by-id', [CompletionResultType]::ParameterValue, 'Rename tab by stable ID')
            [CompletionResult]::new('new-tab', 'new-tab', [CompletionResultType]::ParameterValue, 'Create a new tab, optionally with a specified tab layout and name')
            [CompletionResult]::new('move-tab', 'move-tab', [CompletionResultType]::ParameterValue, 'Move the focused tab in the specified direction. [right|left]')
            [CompletionResult]::new('previous-swap-layout', 'previous-swap-layout', [CompletionResultType]::ParameterValue, 'previous-swap-layout')
            [CompletionResult]::new('next-swap-layout', 'next-swap-layout', [CompletionResultType]::ParameterValue, 'next-swap-layout')
            [CompletionResult]::new('apply-tiled-swap-layout', 'apply-tiled-swap-layout', [CompletionResultType]::ParameterValue, 'Apply the tiled swap layout with the given name, leaving floating pane visibility and focus untouched')
            [CompletionResult]::new('apply-floating-swap-layout', 'apply-floating-swap-layout', [CompletionResultType]::ParameterValue, 'Apply the floating swap layout with the given name, leaving floating pane visibility and focus untouched')
            [CompletionResult]::new('override-layout', 'override-layout', [CompletionResultType]::ParameterValue, 'Override the layout of the active tab')
            [CompletionResult]::new('query-tab-names', 'query-tab-names', [CompletionResultType]::ParameterValue, 'Query all tab names')
            [CompletionResult]::new('start-or-reload-plugin', 'start-or-reload-plugin', [CompletionResultType]::ParameterValue, 'start-or-reload-plugin')
            [CompletionResult]::new('launch-or-focus-plugin', 'launch-or-focus-plugin', [CompletionResultType]::ParameterValue, 'Returns: Plugin pane ID (format: plugin_<id>) when creating or focusing plugin')
            [CompletionResult]::new('launch-plugin', 'launch-plugin', [CompletionResultType]::ParameterValue, 'Returns: Plugin pane ID (format: plugin_<id>)')
            [CompletionResult]::new('rename-session', 'rename-session', [CompletionResultType]::ParameterValue, 'rename-session')
            [CompletionResult]::new('pipe', 'pipe', [CompletionResultType]::ParameterValue, 'Send data to one or more plugins, launch them if they are not running')
            [CompletionResult]::new('list-clients', 'list-clients', [CompletionResultType]::ParameterValue, 'list-clients')
            [CompletionResult]::new('list-panes', 'list-panes', [CompletionResultType]::ParameterValue, 'List all panes in the current session')
            [CompletionResult]::new('list-tabs', 'list-tabs', [CompletionResultType]::ParameterValue, 'List all tabs with their information')
            [CompletionResult]::new('current-tab-info', 'current-tab-info', [CompletionResultType]::ParameterValue, 'Get information about the currently active tab')
            [CompletionResult]::new('toggle-pane-pinned', 'toggle-pane-pinned', [CompletionResultType]::ParameterValue, 'toggle-pane-pinned')
            [CompletionResult]::new('toggle-mirror-resize', 'toggle-mirror-resize', [CompletionResultType]::ParameterValue, 'Toggle whether the live view in the focused plugin pane resizes the program of the pane it shows')
            [CompletionResult]::new('mute-pane', 'mute-pane', [CompletionResultType]::ParameterValue, 'Mute or unmute the attention status of a pane (the focused pane by default)')
            [CompletionResult]::new('ignore-pane-output', 'ignore-pane-output', [CompletionResultType]::ParameterValue, 'Stop or start reporting new output of a pane (the focused pane by default)')
            [CompletionResult]::new('watch-pane', 'watch-pane', [CompletionResultType]::ParameterValue, 'Watch a pane: notify each time its command finishes or its output goes quiet, until turned off again (toggles; the focused pane by default)')
            [CompletionResult]::new('mute-tab', 'mute-tab', [CompletionResultType]::ParameterValue, 'Mute or unmute the attention status of all panes in a tab (the active tab by default)')
            [CompletionResult]::new('mute-session', 'mute-session', [CompletionResultType]::ParameterValue, 'Mute or unmute the attention status of the whole session')
            [CompletionResult]::new('toggle-session', 'toggle-session', [CompletionResultType]::ParameterValue, 'Switch to the session this client was in before (run again to return), or to the next running session if there is none')
            [CompletionResult]::new('go-to-previous-session', 'go-to-previous-session', [CompletionResultType]::ParameterValue, 'Go back to the previous session in this client''s history')
            [CompletionResult]::new('go-to-next-session', 'go-to-next-session', [CompletionResultType]::ParameterValue, 'Go forward in this client''s session history')
            [CompletionResult]::new('go-to-next-attention', 'go-to-next-attention', [CompletionResultType]::ParameterValue, 'Jump to the next pane that needs attention in any session, switching session if needed')
            [CompletionResult]::new('toggle-tray-icon', 'toggle-tray-icon', [CompletionResultType]::ParameterValue, 'Show or hide the desktop app''s tray / menu-bar icon until the app restarts (sessions and notifications continue)')
            [CompletionResult]::new('mark-pane-seen', 'mark-pane-seen', [CompletionResultType]::ParameterValue, 'Mark a pane as seen, clearing past events (the focused pane by default)')
            [CompletionResult]::new('mark-all-seen', 'mark-all-seen', [CompletionResultType]::ParameterValue, 'Mark every pane of every running session as seen')
            [CompletionResult]::new('stack-panes', 'stack-panes', [CompletionResultType]::ParameterValue, 'Stack pane ids Ids are a space separated list of pane ids. They should either be in the form of `terminal_<int>` (eg. terminal_1), `plugin_<int>` (eg. plugin_1) or bare integers in which case they''ll be considered terminals (eg. 1 is the equivalent of terminal_1)')
            [CompletionResult]::new('change-floating-pane-coordinates', 'change-floating-pane-coordinates', [CompletionResultType]::ParameterValue, 'change-floating-pane-coordinates')
            [CompletionResult]::new('toggle-pane-borderless', 'toggle-pane-borderless', [CompletionResultType]::ParameterValue, 'toggle-pane-borderless')
            [CompletionResult]::new('set-pane-borderless', 'set-pane-borderless', [CompletionResultType]::ParameterValue, 'set-pane-borderless')
            [CompletionResult]::new('set-pane-border-style', 'set-pane-border-style', [CompletionResultType]::ParameterValue, 'Change the border line style of an existing pane')
            [CompletionResult]::new('detach', 'detach', [CompletionResultType]::ParameterValue, 'Detach from the current session')
            [CompletionResult]::new('set-dark-theme', 'set-dark-theme', [CompletionResultType]::ParameterValue, 'Switch the theme to dark (uses configured `theme_dark`)')
            [CompletionResult]::new('set-light-theme', 'set-light-theme', [CompletionResultType]::ParameterValue, 'Switch the theme to light (uses configured `theme_light`)')
            [CompletionResult]::new('toggle-theme', 'toggle-theme', [CompletionResultType]::ParameterValue, 'Toggle between dark and light themes (used configured `theme_dark` and `theme_light`)')
            [CompletionResult]::new('dismiss-info-popups', 'dismiss-info-popups', [CompletionResultType]::ParameterValue, 'Close the information popups (such as `zellij prompt notify`) shown to you')
            [CompletionResult]::new('open-context-menu', 'open-context-menu', [CompletionResultType]::ParameterValue, 'Open the right-click menu for the focused pane, at that pane''s position')
            [CompletionResult]::new('switch-session', 'switch-session', [CompletionResultType]::ParameterValue, 'Switch to a different session')
            [CompletionResult]::new('set-pane-color', 'set-pane-color', [CompletionResultType]::ParameterValue, 'Set the default foreground/background color of a pane')
            [CompletionResult]::new('set-resurrect-command', 'set-resurrect-command', [CompletionResultType]::ParameterValue, 'Set the command a terminal pane will be resurrected with, instead of the detected one. The command stays in effect until cleared with --clear or until the pane is closed')
            break
        }
        'zellij;help;action;write' {
            break
        }
        'zellij;help;action;write-chars' {
            break
        }
        'zellij;help;action;paste' {
            break
        }
        'zellij;help;action;send-keys' {
            break
        }
        'zellij;help;action;resize' {
            break
        }
        'zellij;help;action;focus-next-pane' {
            break
        }
        'zellij;help;action;focus-previous-pane' {
            break
        }
        'zellij;help;action;focus-pane-id' {
            break
        }
        'zellij;help;action;focus-last-pane' {
            break
        }
        'zellij;help;action;move-focus' {
            break
        }
        'zellij;help;action;move-focus-or-tab' {
            break
        }
        'zellij;help;action;move-pane' {
            break
        }
        'zellij;help;action;move-pane-backwards' {
            break
        }
        'zellij;help;action;clear' {
            break
        }
        'zellij;help;action;dump-screen' {
            break
        }
        'zellij;help;action;dump-layout' {
            break
        }
        'zellij;help;action;save-session' {
            break
        }
        'zellij;help;action;edit-scrollback' {
            break
        }
        'zellij;help;action;scroll-up' {
            break
        }
        'zellij;help;action;scroll-down' {
            break
        }
        'zellij;help;action;scroll-to-bottom' {
            break
        }
        'zellij;help;action;scroll-to-top' {
            break
        }
        'zellij;help;action;page-scroll-up' {
            break
        }
        'zellij;help;action;page-scroll-down' {
            break
        }
        'zellij;help;action;half-page-scroll-up' {
            break
        }
        'zellij;help;action;half-page-scroll-down' {
            break
        }
        'zellij;help;action;toggle-fullscreen' {
            break
        }
        'zellij;help;action;toggle-no-ui-fullscreen' {
            break
        }
        'zellij;help;action;toggle-pane-frames' {
            break
        }
        'zellij;help;action;toggle-stack-list-orientation' {
            break
        }
        'zellij;help;action;set-pane-frame-style' {
            break
        }
        'zellij;help;action;toggle-bars' {
            break
        }
        'zellij;help;action;hide-bars' {
            break
        }
        'zellij;help;action;show-bars' {
            break
        }
        'zellij;help;action;toggle-active-sync-tab' {
            break
        }
        'zellij;help;action;new-pane' {
            break
        }
        'zellij;help;action;edit' {
            break
        }
        'zellij;help;action;switch-mode' {
            break
        }
        'zellij;help;action;toggle-pane-embed-or-floating' {
            break
        }
        'zellij;help;action;toggle-floating-panes' {
            break
        }
        'zellij;help;action;show-floating-panes' {
            break
        }
        'zellij;help;action;hide-floating-panes' {
            break
        }
        'zellij;help;action;are-floating-panes-visible' {
            break
        }
        'zellij;help;action;close-pane' {
            break
        }
        'zellij;help;action;rename-pane' {
            break
        }
        'zellij;help;action;undo-rename-pane' {
            break
        }
        'zellij;help;action;go-to-next-tab' {
            break
        }
        'zellij;help;action;go-to-previous-tab' {
            break
        }
        'zellij;help;action;close-tab' {
            break
        }
        'zellij;help;action;go-to-tab' {
            break
        }
        'zellij;help;action;go-to-tab-name' {
            break
        }
        'zellij;help;action;rename-tab' {
            break
        }
        'zellij;help;action;undo-rename-tab' {
            break
        }
        'zellij;help;action;go-to-tab-by-id' {
            break
        }
        'zellij;help;action;close-tab-by-id' {
            break
        }
        'zellij;help;action;rename-tab-by-id' {
            break
        }
        'zellij;help;action;new-tab' {
            break
        }
        'zellij;help;action;move-tab' {
            break
        }
        'zellij;help;action;previous-swap-layout' {
            break
        }
        'zellij;help;action;next-swap-layout' {
            break
        }
        'zellij;help;action;apply-tiled-swap-layout' {
            break
        }
        'zellij;help;action;apply-floating-swap-layout' {
            break
        }
        'zellij;help;action;override-layout' {
            break
        }
        'zellij;help;action;query-tab-names' {
            break
        }
        'zellij;help;action;start-or-reload-plugin' {
            break
        }
        'zellij;help;action;launch-or-focus-plugin' {
            break
        }
        'zellij;help;action;launch-plugin' {
            break
        }
        'zellij;help;action;rename-session' {
            break
        }
        'zellij;help;action;pipe' {
            break
        }
        'zellij;help;action;list-clients' {
            break
        }
        'zellij;help;action;list-panes' {
            break
        }
        'zellij;help;action;list-tabs' {
            break
        }
        'zellij;help;action;current-tab-info' {
            break
        }
        'zellij;help;action;toggle-pane-pinned' {
            break
        }
        'zellij;help;action;toggle-mirror-resize' {
            break
        }
        'zellij;help;action;mute-pane' {
            break
        }
        'zellij;help;action;ignore-pane-output' {
            break
        }
        'zellij;help;action;watch-pane' {
            break
        }
        'zellij;help;action;mute-tab' {
            break
        }
        'zellij;help;action;mute-session' {
            break
        }
        'zellij;help;action;toggle-session' {
            break
        }
        'zellij;help;action;go-to-previous-session' {
            break
        }
        'zellij;help;action;go-to-next-session' {
            break
        }
        'zellij;help;action;go-to-next-attention' {
            break
        }
        'zellij;help;action;toggle-tray-icon' {
            break
        }
        'zellij;help;action;mark-pane-seen' {
            break
        }
        'zellij;help;action;mark-all-seen' {
            break
        }
        'zellij;help;action;stack-panes' {
            break
        }
        'zellij;help;action;change-floating-pane-coordinates' {
            break
        }
        'zellij;help;action;toggle-pane-borderless' {
            break
        }
        'zellij;help;action;set-pane-borderless' {
            break
        }
        'zellij;help;action;set-pane-border-style' {
            break
        }
        'zellij;help;action;detach' {
            break
        }
        'zellij;help;action;set-dark-theme' {
            break
        }
        'zellij;help;action;set-light-theme' {
            break
        }
        'zellij;help;action;toggle-theme' {
            break
        }
        'zellij;help;action;dismiss-info-popups' {
            break
        }
        'zellij;help;action;open-context-menu' {
            break
        }
        'zellij;help;action;switch-session' {
            break
        }
        'zellij;help;action;set-pane-color' {
            break
        }
        'zellij;help;action;set-resurrect-command' {
            break
        }
        'zellij;help;list-sessions' {
            break
        }
        'zellij;help;list-aliases' {
            break
        }
        'zellij;help;attach' {
            [CompletionResult]::new('options', 'options', [CompletionResultType]::ParameterValue, 'Change the behaviour of zellij')
            break
        }
        'zellij;help;attach;options' {
            break
        }
        'zellij;help;watch' {
            break
        }
        'zellij;help;kill-session' {
            break
        }
        'zellij;help;delete-session' {
            break
        }
        'zellij;help;kill-all-sessions' {
            break
        }
        'zellij;help;delete-all-sessions' {
            break
        }
        'zellij;help;run' {
            break
        }
        'zellij;help;plugin' {
            break
        }
        'zellij;help;edit' {
            break
        }
        'zellij;help;pipe' {
            break
        }
        'zellij;help;subscribe' {
            break
        }
        'zellij;help;events' {
            break
        }
        'zellij;help;prompt' {
            [CompletionResult]::new('confirm', 'confirm', [CompletionResultType]::ParameterValue, 'Ask a yes/no question; the exit code is the answer (e.g. zellij prompt confirm "Force push?" --yes Push --no Cancel)')
            [CompletionResult]::new('choose', 'choose', [CompletionResultType]::ParameterValue, 'Choose one or more items from the arguments or from stdin, one per line (e.g. git branch | zellij prompt choose)')
            [CompletionResult]::new('input', 'input', [CompletionResultType]::ParameterValue, 'Ask for a line of text (e.g. zellij prompt input "Commit message" --required)')
            [CompletionResult]::new('number', 'number', [CompletionResultType]::ParameterValue, 'Ask for a whole number (e.g. zellij prompt number Port --min 1 --max 65535 --default 8080)')
            [CompletionResult]::new('toggle', 'toggle', [CompletionResultType]::ParameterValue, 'Ask for on or off; prints true or false (e.g. zellij prompt toggle "Enable CI" --default on)')
            [CompletionResult]::new('select', 'select', [CompletionResultType]::ParameterValue, 'Choose one value from a dropdown (e.g. zellij prompt select License MIT Apache-2.0)')
            [CompletionResult]::new('menu', 'menu', [CompletionResultType]::ParameterValue, 'Show a menu and print the chosen item (e.g. zellij prompt menu Open Rename Delete)')
            [CompletionResult]::new('form', 'form', [CompletionResultType]::ParameterValue, 'Show several fields described in JSON and print one JSON object (e.g. zellij prompt form --spec form.json)')
            [CompletionResult]::new('notify', 'notify', [CompletionResultType]::ParameterValue, 'Show a notice that does not take the keyboard and return at once with exit 0 (e.g. zellij prompt notify "Build finished" --timeout 5s)')
            break
        }
        'zellij;help;prompt;confirm' {
            break
        }
        'zellij;help;prompt;choose' {
            break
        }
        'zellij;help;prompt;input' {
            break
        }
        'zellij;help;prompt;number' {
            break
        }
        'zellij;help;prompt;toggle' {
            break
        }
        'zellij;help;prompt;select' {
            break
        }
        'zellij;help;prompt;menu' {
            break
        }
        'zellij;help;prompt;form' {
            break
        }
        'zellij;help;prompt;notify' {
            break
        }
        'zellij;help;terminal' {
            [CompletionResult]::new('options', 'options', [CompletionResultType]::ParameterValue, 'Change the behaviour of zellij')
            break
        }
        'zellij;help;terminal;options' {
            break
        }
        'zellij;help;help' {
            break
        }
    })

    $completions.Where{ $_.CompletionText -like "$wordToComplete*" } |
        Sort-Object -Property ListItemText
}
