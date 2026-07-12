{ ... }:
{
  home.file.".config/mango/config.conf".text = ''
    blur=1
    blur_layer=0
    blur_optimized=1
    blur_params_num_passes=3
    blur_params_radius=8
    blur_params_noise=0.01
    blur_params_brightness=0.95
    blur_params_contrast=1.0
    blur_params_saturation=1.0
    layer_animations=1

    cursor_theme=Adwaita

    focused_opacity=0.85
    unfocused_opacity=0.75

    tag_animation_direction=0
    animation_duration_tag=350

    scroller_structs=20
    scroller_default_proportion=0.85
    scroller_default_proportion_single=1.0
    scroller_focus_center=1
    scroller_prefer_center=1
    edge_scroller_pointer_focus=1
    scroller_proportion_preset=0.5,0.85,1.0

    bind=ALT,e,set_proportion,1.0
    bind=ALT,x,switch_proportion_preset,

    shadows=1
    layer_shadows=0
    shadow_only_floating=0
    shadows_size=4
    shadows_blur=12
    shadows_position_x=2
    shadows_position_y=2
    shadowscolor=0x000000ff

    xkb_rules_layout=us,ru
    xkb_rules_variant=,
    xkb_rules_options=grp:ctrl_alt_toggle

    new_is_master=0
    smartgaps=1
    borderpx=2

    animations=1
    animation_type_open=zoom
    animation_type_close=slide
    layer_animation_type_open=slide
    layer_animation_type_close=slide

    tap_to_click=1
    disable_while_typing=1
    trackpad_natural_scrolling=0

    mouse_natural_scrolling=0

    tagrule=id:1,layout_name:scroller
    tagrule=id:2,layout_name:scroller
    tagrule=id:3,layout_name:scroller
    tagrule=id:4,layout_name:scroller
    tagrule=id:5,layout_name:scroller
    tagrule=id:6,layout_name:scroller
    tagrule=id:7,layout_name:scroller
    tagrule=id:8,layout_name:scroller
    tagrule=id:9,layout_name:scroller

    # === Жесты тачпада (3 пальца — окна, 4 пальца — теги) ===
    gesturebind=none,left,3,focusdir,left
    gesturebind=none,right,3,focusdir,right
    gesturebind=none,up,3,focusdir,up
    gesturebind=none,down,3,focusdir,down

    gesturebind=none,left,4,viewtoleft_have_client
    gesturebind=none,right,4,viewtoright_have_client
    gesturebind=none,up,4,toggleoverview
    gesturebind=none,down,4,toggleoverview

    # === Базовое ===
    bind=SUPER,r,reload_config
    bind=SUPER+SHIFT,q,quit
    bind=SUPER,Return,spawn,ghostty
    bind=SUPER,q,killclient,
    bind=SUPER,n,switch_layout,
    bind=SUPER,b,spawn,zen-beta
    bind=SUPER,e,spawn,nautilus

    # === Приложения / скриншоты ===
    bind=NONE,Print,spawn,noctalia msg screenshot-region
    bind=SUPER,Print,spawn,noctalia msg screenshot-fullscreen

    # === Фокус между окнами / overview ===
    bind=SUPER,Tab,focusstack,next
    bind=ALT,Tab,toggleoverview,
    bind=SUPER,Left,focusdir,left
    bind=SUPER,Right,focusdir,right
    bind=SUPER,Up,focusdir,up
    bind=SUPER,Down,focusdir,down

    # === Перестановка окон местами ===
    bind=SUPER+SHIFT,Left,exchange_client,left
    bind=SUPER+SHIFT,Right,exchange_client,right
    bind=SUPER+SHIFT,Up,exchange_client,up
    bind=SUPER+SHIFT,Down,exchange_client,down

    # === Переключение тегов — SUPER+1..9 ===
    bind=SUPER,1,view,1,0
    bind=SUPER,2,view,2,0
    bind=SUPER,3,view,3,0
    bind=SUPER,4,view,4,0
    bind=SUPER,5,view,5,0
    bind=SUPER,6,view,6,0
    bind=SUPER,7,view,7,0
    bind=SUPER,8,view,8,0
    bind=SUPER,9,view,9,0

    # === Перекинуть окно на тег и перейти — SUPER+SHIFT+1..9 ===
    bind=SUPER+SHIFT,1,tag,1,0
    bind=SUPER+SHIFT,2,tag,2,0
    bind=SUPER+SHIFT,3,tag,3,0
    bind=SUPER+SHIFT,4,tag,4,0
    bind=SUPER+SHIFT,5,tag,5,0
    bind=SUPER+SHIFT,6,tag,6,0
    bind=SUPER+SHIFT,7,tag,7,0
    bind=SUPER+SHIFT,8,tag,8,0
    bind=SUPER+SHIFT,9,tag,9,0

    bind=SUPER+CTRL,1,tagsilent,1
    bind=SUPER+CTRL,2,tagsilent,2
    bind=SUPER+CTRL,3,tagsilent,3

    bind=SUPER,bracketleft,viewtoleft,0
    bind=SUPER,bracketright,viewtoright,0

    # === Мониторы ===
    bind=SUPER+CTRL,Left,focusmon,left
    bind=SUPER+CTRL,Right,focusmon,right
    bind=SUPER+CTRL+SHIFT,Left,tagmon,left
    bind=SUPER+CTRL+SHIFT,Right,tagmon,right

    # === Состояния окна ===
    bind=SUPER,f,togglemaximizescreen,
    bind=SUPER+SHIFT,f,togglefullscreen,
    bind=SUPER+SHIFT,space,togglefloating,
    bind=SUPER,g,toggleglobal,
    bind=SUPER,i,minimized,
    bind=SUPER+SHIFT,i,restore_minimized
    bind=SUPER,z,toggle_scratchpad

    # === Гапсы ===
    bind=SUPER+SHIFT,equal,incgaps,1
    bind=SUPER+SHIFT,minus,incgaps,-1

    # === Перемещение/ресайз floating-окон с клавиатуры ===
    bind=CTRL+SHIFT,Up,movewin,+0,-50
    bind=CTRL+SHIFT,Down,movewin,+0,+50
    bind=CTRL+SHIFT,Left,movewin,-50,+0
    bind=CTRL+SHIFT,Right,movewin,+50,+0
    bind=CTRL+ALT,Up,resizewin,+0,-50
    bind=CTRL+ALT,Down,resizewin,+0,+50
    bind=CTRL+ALT,Left,resizewin,-50,+0
    bind=CTRL+ALT,Right,resizewin,+50,+0

    # === Мышь ===
    mousebind=SUPER,btn_left,moveresize,curmove
    mousebind=SUPER,btn_right,moveresize,curresize

    # === Noctalia IPC ===
    bind=SUPER,space,spawn,noctalia msg panel-toggle launcher
    bind=SUPER,c,spawn,noctalia msg panel-toggle control-center
    bind=SUPER,comma,spawn,noctalia msg settings-toggle
    bind=NONE,XF86AudioRaiseVolume,spawn,noctalia msg volume-up
    bind=NONE,XF86AudioLowerVolume,spawn,noctalia msg volume-down
    bind=NONE,XF86AudioMute,spawn,noctalia msg volume-mute
    bind=NONE,XF86MonBrightnessUp,spawn,noctalia msg brightness-up
    bind=NONE,XF86MonBrightnessDown,spawn,noctalia msg brightness-down
    bind=NONE,XF86AudioMicMute,spawn,wpctl set-mute @DEFAULT_SOURCE@ toggle
    bind=NONE,XF86WLAN,spawn,nmcli radio wifi toggle
    bind=NONE,XF86Search,spawn,noctalia msg panel-toggle launcher
    bind=NONE,XF86Explorer,spawn,pcmanfm
    bind=NONE,XF86Tools,spawn,noctalia msg settings-toggle

    exec-once=noctalia
  '';
}
