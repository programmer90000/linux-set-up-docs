| Command | Description |
|---------|-------------|
| `swaymsg exit` | Exit Sway |
| `swaymsg floating enable/disable/toggle` | Make window floating |
| `swaymsg <criteria> focus` | Focus window |
| `swaymsg focus up/right/down/left` | Focus a window |
| `swaymsg focus prev/next [sibling]` | Focus a window |
| `swaymsg focus child` | Focus the last-focused child of the focused container |
| `swaymsg focus parent` | Focus the parent container |
| `swaymsg focus output up/right/down/left` | Focus a window |
| `swaymsg focus output <name>` | Focus a monitor |
| `swaymsg focus tiling` | Focus the last focused tiling container |
| `swaymsg focus floating` | Focus the last focused floating container |
| `swaymsg focus mode_toggle` | Move focus between floating and tiling windows |
| `swaymsg fullscreen [enable/disable/toggle] [global]` | Make window fullscreen. global means the window will take up all monitors |
| `swaymsg gaps inner/outer/horizontal/vertical/top/right/bottom/left all/current set/plus/minus/toggle <amount>` | Set gaps between windows |
| `swaymsg inhibit_idle focus/fullscreen/open/none/visible` | Stop screen locking, dimming or going to sleep while a speific window meets a condition -  `focus` blocks idle while the app is focused. `fullscreen` blocks idle when the view is fullscreen (or a descendant of a fullscreen container) and is visible. `open` blocks idle until the view is closed (or the inhibitor is unset/changed). `visible` blocks idle when the view is visible on any output. `none` will remove any existing idle blocker for the view |
| `swaymsg layout default/splith/splitv/stacking/tabbed` | Set layout |
| `swaymsg move left/right/up/down [<px> px]` | Move a window. The pixel argument only applies to floating windows |
| `swaymsg move absolute position <pos_x> [px/ppt] <pos_y> [px/ppt]` | Move a floating window to an absolute position |
| `swaymsg move [absolute] position center` | Move a floating window to the center If `absolute` is used, it is moved to the center of all outputs |
| `swaymsg move position cursor/mouse/pointer` | Move a floating window to be centered on the cursor |
| `floating_maximum_size` | Sets the maximum pixel dimensions a floating window can reach |
| `floating_minimum_size` | Sets the smallest pixel dimensions a floating window can shrink to | 
| `floating_modifier` | Defines which modifier key lets you manipulate floating windows with the mouse |
| `swaymsg move [container/window] [to] mark <mark>` | Move a window to the specified mark |
| `swaymsg move [--no-auto-back-and-forth] [container/window] [to] workspace [number] <name>` | Move a window to a workspace |
| `swaymsg move [container/window] [to] workspace prev/next/current` | Move a window to a workspace. If no workspaces exist, move to the next monitor |
| `swaymsg move [container/window] [to] workspace prev_on_output/next_on_output` | Move a window to a workspace |
| `swaymsg move [container/window] [to] workspace back_and_forth` | Move a window to previously focused workspace |
| `swaymsg move [container/window] [to] output <name-or-id>/current` | Move a window to a monitor |
| `swaymsg move [container/window] [to] output up/right/down/left` | Move a window to a monitor |
| `swaymsg move [container/window] [to] scratchpad` | Move a window to the scratchpad |
| `swaymsg for_window [criteria] move [container/window] to workspace [workspace] | Move any new windows matching a criteria to a workspace |
| `for_window [criteria] move [container/ window] to output [output]` | Move any new windows matching a criteria to a monitor |
| `swaymsg move workspace to [output] <name-or-id>/current` | Move the active workspace to the specified monitor |
| `swaymsg move workspace to [output] up/right/down/left` | Move the active workspace to the specified monitor |
| `swaymsg reload` | Reload Sway config files |
| `swaymsg rename workspace [<old_name>] to <new_name>` | Rename the current or specified workspace |
| `swaymsg resize shrink/grow width/height [<amount> [px/ppt]]` | Resize window |
| `swaymsg resize set height <height> [px/ppt]` | Set height of window |
| `swaymsg resize set [width] <width> [px/ppt]` | Set width of window |
| `swaymsg resize set [width] <width> [px/ppt] [height] <height> [px|ppt]` | Set height and width of window |
| `sticky enable/disable/toggle` | Stick a floating window to the current output so that it shows up on all workspaces |
| `swaymsg swap container with id/con_id/mark <arg>` | Swap the location of the current window with a different window |
| `swaymsg split vertical/horizontal/none/toggle` | Specify how to split windows before opening a window |
| `swaymsg shortcuts_inhibitor enable/disable` | Enable/ Disable windows capturing keyboard shortcuts instead of Sway. This is commonly used for VMs and Remote Desktop |
| focus_follows_mouse yes/no/always | Controls whether moving the mouse cursor over a window automatically gives it focus |
| focus_on_window_activation smart/urgent/focus/none | Controls what happens when an existing window or client asks Sway to activate/focus it `
| focus_wrapping yes/no/force/workspace | Controls what happens when you run a directional focus command and reach the edge of a container or workspace |
| `scratchpad show` | Show windows from the scratchpad |
| `nop` | Disable a shortcut |
| `exec <command>` | Autostart command |
| `exec_always <command>` | Autostart command which is run again after reload |
| `force_display_urgency_hint <timeout> [ms]` | keeps an urgent window's visual highlight active for a set number of milliseconds after you switch to its workspace |
| `titlebar_border_thickness <thickness>` | Thickness of the titlebar border in pixels |
| `titlebar_padding <horizontal> [<vertical>]` | Padding of the text in the titlebar. Padding includes titlebar borders so their value should be greater than titlebar_border_thickness. |
| `for_window <criteria> <command>` | Whenever a window that matches `criteria` appears, run list of commands |
| `gaps inner/outer/horizontal/vertical/top/right/bottom/left <amount>` | Sets default amount of pixels of gap, where the inner	affects spacing around each view and outer affects the spacing around each workspace |
| `hide_edge_borders [--i3] none/vertical/horizontal/both/smart/smart_no_gaps` | Hides window borders adjacent to the screen edges. The `--i3` option enables i3-compatible behavior to hide the title bar on	tabbed and stacked containers with one child |
| `input <input_device> <input-subcommands...>` | Input subcommands |
| `seat <seat> <seat-subcommands...>` | Seat subcommands |
| `kill` | Kills the currently focused container and all of its children |
| `smart_borders on/no_gaps/off` | Controls when window borders appear on a workspace |
| `smart_gaps on/off/toggle/inverse_outer` | Controls gap visibility based on window count |
| `opacity [set/plus/minus] <value>` | Set window opacity |
| `show_marks` | Displays window marks inside borders/titlebars |
| `title_align left/center/right` | Aligns window title text. If set to right while show_marks is yes, marks move to the left side |
| `font [pango:]<font>` | Sets the typeface and text size used on window titlebars. Without `pango`, literal tags like `<b>` in a webpage or app title render as plain text. With `pango`, applications that put valid Pango tags in their window titles will have them styled, while invalid markup characters (like unescaped `&`) are escaped automatically by Sway |
| `mark --add/--replace [--toggle] <identifier>` | Attach a custom text label (like a bookmark or tag) to a specific window so you can quickly jump back to it or run commands on it later |
| `no_focus <criteria>` | Prevents windows matching <criteria> from being focused automatically when they're created. This has no effect on the first window in a workspace |
| `popup_during_fullscreen smart/ignore/leave_fullscreen` | Determines what to do when a fullscreen view opens a dialog. If smart, the dialog will be displayed on top of the full screen window. If ignore, the dialog will not be rendered. If leave_fullscreen, the window will exit fullscreen mode and the dialog will be rendered |
| `primary_selection enabled/disabled` | Enable or disable the primary selection clipboard. May only be configured at launch |
| `tiling_drag_threshold <threshold>` | Sets the threshold that must be exceeded for a container to be dragged by its titlebar |
| `workspace prev/next` | Moves to the previous or next workspace |
| `workspace prev_on_output/next_on_output` | Moves to the previous or next workspace strictly on the current monitor, without jumping to another monitor
| `workspace back_and_forth` | Switches back to whichever workspace you were focused on immediately before the current one |
| `workspace <name> gaps inner/outer/horizontal/vertical/top/right/bottom/left <amount>` | Sets custom window gaps for a workspace only when that workspace is created |
| `workspace <name> output <outputs...>` | Binds <name> to one or more monitor outputs (in priority order) when the workspace is created, and automatically migrates it if a higher-priority monitor becomes available |
| `workspace_auto_back_and_forth yes/no` | Controls whether repeating the command for the already-focused workspace switches you back to the previous workspace |
| `workspace [--no-auto-back-and-forth] [number] <[num:]name>` | Switches to a workspace matching name or number (creating it if it does not exist). [num:]name: The workspace identifier. If you include a leading num: prefix (such as 1:web), Sway uses num to order workspaces numerically on the bar/output while displaying 1:web as the label. If you omit num: and name itself is a number (such as 2), that number is also used for ordering. Number: Matches an existing workspace by its number even if its name differs. If no workspace with that number exists yet, Sway creates one using name. --no-auto-back-and-forth: Prevents toggling back to the previous workspace if you run the command for the workspace you are already on while workspace_auto_back_and_forth is enabled.
| `tiling_drag enable/disable/toggle` | Controls whether you can rearrange tiled windows by dragging them with the mouse |
| `urgent enable/disable/allow/deny` | Enable/ Disable or Allow/ Deny applications from making their windows urgent, which causes Sway to highlight the window |
| `mouse_warping output/ container/ none` | Controls whether and where your mouse pointer jumps when you switch focus between windows or monitors using keyboard shortcuts |
| `unbindsym [--whole-window] [--border] [--exclude-titlebar] [--release] [--locked] [--to-code] [--input-device=<device>] <key combo>` | Unbind a binding created with `bindsym`. You must include the same flags that were used when the binding was originally defined |
| `unbindcode [--whole-window] [--border] [--exclude-titlebar] [--release] [--locked] [--input-device=<device>] <code>` | Unbind a binding created with `bindcode`. You must include the same flags that were used when the binding was originally defined |
| `unbindswitch <switch>:<state>` | Removes a binding created with `bindswitch` |
| `unbindgesture [--exact] [--input-device=<device>] <gesture>[:<fingers>][:directions]` | Removes a touchpad or touchscreen gesture binding created with `bindgesture` |
| `*unmark* [<identifier>]` | Removes a mark from a window |

Set the title format of a window - `swaymsg title_format <format>` - The following formats may be used:
| Format | Description |
|---------|-------------|
| `%title` | The title supplied by the window |
| `%app_id` | The wayland app ID (applicable to wayland windows only) |
| `%class` | The X11 classname (applicable to xwayland windows only) |
| `%instance` | The X11 instance (applicable to xwayland windows only) |
| `%shell` | The protocol the window is using (typically xwayland or xdg_shell) |

Create a shortcut - `bindsym [--whole-window] [--border] [--exclude-titlebar] [--release] [--locked] [--to-code] [--input-device=<device>] [--no-warn] [--no-repeat] [--inhibited] [Group<1-4>+]<key combo> <command>`
| Placeholder | Description |
|---------|-------------|
| `--release` | Runs the command when you let go of the key or mouse button instead of when you first press it down |
| `--no-repeat` | Stops the command from firing over and over while you hold a key down (overriding your keyboard repeat settings) |
| `--locked` | Lets the shortcut run even while your screen is locked. If you define two bindings for the same key, one with `--locked` and one without it, Sway prefers the `--locked` one while locked and the non-`--locked` one while unlocked |
| `--inhibited` | Lets the shortcut run on host even if an app requests a keyboard shortcuts inhibitor to capture keys directly. It takes priority when inhibition is active, while a matching non-`--inhibited` binding applies when not inhibited |
| `--to-code` | Converts the key name into the physical keycode from your first configured keyboard layout. This keeps a shortcut tied to the same physical key even if you switch to another keyboard layout |
| `--input-device=<device>` | Restricts the binding to one specific input device. Device-specific bindings take priority over general bindings that apply to all devices.
| `--no-warn` | Hides `swaynag` warnings if your `bindsym` line overwrites an existing binding.

Create a shortcut by the Raw numeric key codes or button codes - `bindcode [--whole-window] [--border] [--exclude-titlebar] [--release] [--locked] [--input-device=<device>] [--no-warn] [--no-repeat] [--inhibited] [Group<1-4>+]<code> <command>`
| Placeholder | Description |
|---------|-------------|
| `--release` | Runs the command when you let go of the key or mouse button instead of when you first press it down |
| `--no-repeat` | Stops the command from firing over and over while you hold a key down (overriding your keyboard repeat settings) |
| `--locked` | Lets the shortcut run even while your screen is locked. If you define two bindings for the same code, one with `--locked` and one without it, Sway prefers the `--locked` one while locked and the non-`--locked` one while unlocked |
| `--inhibited` | Lets the shortcut run on host even if an app requests a keyboard shortcuts inhibitor to capture keys directly. It takes priority when inhibition is active, while a matching non-`--inhibited` binding applies when not inhibited |
| `--input-device=<device>` | Restricts the binding to one specific input device. Device-specific bindings take priority over general bindings that apply to all devices |
| `--no-warn` | Hides `swaynag` warnings if your `bindcode` line overwrites an existing binding |


By default, mouse button bindings only trigger when your cursor is over a window's **titlebar**. These flags change which areas count:
| Flag | Description |
|---------|-------------|
| `--border` | Also allows the shortcut to trigger on the window's border
| `--whole-window` | Allows the shortcut to trigger anywhere on the window (titlebar, border, and main content area), as well as over empty workspace space. (It still does not trigger over a layer surface's exclusive area.)
| `--exclude-titlebar` | excludes the titlebar from the clickable area

Before the key combo, you can put `Group1+`, `Group2+`, `Group3+`, or `Group4+` to make the shortcut active only on a specific XKB layout group