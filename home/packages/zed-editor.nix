{ ... }:

{
  programs.zed-editor = {
    enable = true;

    extensions = [
      "nix"
      "toml"
    ];

    userKeymaps = [
      {
        context = "Editor && showing_completions";
        bindings = {
          tab = "editor::ContextMenuNext";
          shift-tab = "editor::ContextMenuPrevious";
        };
      }
      {
        context = "Picker > Editor";
        bindings = {
          tab = "menu::SelectNext";
          shift-tab = "menu::SelectPrevious";
        };
      }
    ];

    userSettings = {
      restore_on_startup = "launchpad";
      helix_mode = true;

      project_panel = {
        dock = "left";
      };

      languages = {
        Nix = {
          language_servers = [ "nixd" ];
        };
      };

      diagnostics = {
        inline = {
          enabled = true;
        };
      };

      buffer_font_family = "JetBrainsMono Nerd Font";
      buffer_font_fallbacks = [
        "Noto Sans Mono CJK JP"
      ];
      buffer_font_size = 17;

      ui_font_family = "JetBrainsMono Nerd Font";
      ui_font_fallbacks = [
        "Noto Sans Mono CJK JP"
      ];
      ui_font_size = 18;

      terminal = {
        font_family = "JetBrainsMono Nerd Font";
        font_fallbacks = [
          "Noto Sans Mono CJK JP"
        ];
        font_size = 17;
      };

      markdown_preview = {
        font_family = null;
        code_font_family = null;
        font_size = null;
      };
    };
  };
}
