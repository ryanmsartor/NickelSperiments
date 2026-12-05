# Ko Boy core-option policy matrix

This document audits the options advertised by Ko Boy's pinned libretro cores. Ko Boy registers every option so a core can read its default, but only options listed as user-facing or developer-only appear in Ko Boy's menus. A hidden option uses the core default unless Ko Boy fixes it to a frontend policy value.

The discussion column distinguishes an explicit decision from a blanket decision to retain the existing hidden/default behavior. Options added upstream after the last policy audit are covered by the blanket decision: Ko Boy keeps their current core defaults.

## arqGBA

Pinned commit: `56ce85310986fd135215eae0d6c4faaa887c8df2`.

| Core option(s) | Available values; core default | Ko Boy policy | Discussion status |
| --- | --- | --- | --- |
| Skip BIOS Intro (`arq_gba_skip_bios`) | Off, On; **Off** | Fixed to Off; Ko Boy owns deterministic BIOS selection. | Explicit |
| BIOS (`arq_gba_bios`) | Nintendo/system, built-in; **Nintendo/system** | Fixed to Nintendo/system, which falls back to arqGBA's built-in BIOS when the file is absent. | Explicit |
| CPU Clock; CPU Clock During Boot (`arq_gba_cpu_clock`, `arq_gba_cpu_clock_boot`) | 25%–400%; **100%**. Boot: 100% or CPU Clock; **100%** | Hidden; core defaults. | Blanket decision |
| Low Memory (`arq_gba_low_memory`) | Off, On; **Off** | Hidden; core default. | Blanket decision |
| Clock Source, Speed, day/hour offsets, reset permission, Reset Clock (`arq_gba_clock_source`, `arq_gba_clock_speed`, `arq_gba_clock_days`, `arq_gba_clock_hours`, `arq_gba_clock_reset_allowed`, `arq_gba_clock_reset`) | Real/Game Time; **Real**. Stopped–60×; **1×**. Offsets; **0**. Reset permission; **Off**. Reset action; **Off** | Hidden at core defaults; cartridge-clock controls are explicitly deferred for later design. | Explicit deferment |
| Game Boy Model (`arq_gba_gb_model`) | Auto, GB, Pocket/Light, GBC, GBA; **Auto** | Hidden; core default. | Blanket decision |
| Game Boy Boot ROM (`arq_gba_gb_boot_rom`) | Nintendo/system, built-in, Off; **Nintendo/system** | Fixed to Nintendo/system, with built-in fallback. | Explicit |
| Mega Duck Laptop, printer, speech, and cartridge slot (`arq_gba_megaduck_laptop`, `arq_gba_megaduck_printer`, `arq_gba_megaduck_speech`, `arq_gba_megaduck_slot`) | Auto/On/Off; **Auto**. Two Pass/One Pass/None; **Two Pass**. Spanish/German; **Spanish**. Dynamic cartridge list; **None** | Hidden; core defaults and automatic detection. | Blanket decision |
| Cheat-cartridge game and Game Genie codes 1–3 (`arq_gba_action_replay_game`, `arq_gba_game_genie_code_1`, `arq_gba_game_genie_code_2`, `arq_gba_game_genie_code_3`) | Dynamic game/code lists; **None** | Hidden; core defaults. | Blanket decision |
| Import Cheats, Cheat Cartridge Reset, Open Menu, Hold Button (`arq_gba_cheat_import`, `arq_gba_cheat_restore`, `arq_gba_action_replay_press`, `arq_gba_action_replay_hold`) | Action choices returning to Off; **Off** | Hidden; core defaults. | Blanket decision |
| Cheat button mode, switch, and mapping (`arq_gba_action_replay_press_mode`, `arq_gba_action_replay_switch`, `arq_gba_action_replay_button`) | Toggle/Hold; **Toggle**. On/Off; **On**. R3/L3/Off; **R3** | Hidden; core defaults. | Blanket decision |
| Threaded Video, Threaded Audio, Video Threads (`arq_gba_threaded_video`, `arq_gba_threaded_audio`, `arq_gba_video_threads`) | Off/Auto/On/One Frame Late; **Off**. Off/On; **Off**. 1/2; **1** | Hidden; core defaults. | Blanket decision |
| Batched Drawing (`arq_gba_batched_drawing`) | Off, On; **Off** | Hidden; core default. | Blanket decision |
| CPU Emulation (`arq_gba_cpu_core`) | Recompiler/Interpreter; **Recompiler** | Hidden; core default. | Blanket decision |
| GBA/GBC color correction, GB screen and contrast (`arq_gba_color_correction`, `arq_gba_gb_color_correction`, `arq_gba_gb_screen`, `arq_gba_gb_contrast`) | Corrections Off/On; **Off**. GB palette: grayscale/measured/Pocket/Light; **grayscale**. Contrast 0%–100%; **50%** | Hidden; Ko Boy's e-ink display pipeline owns presentation. | Blanket decision |
| HD Affine Backgrounds (`arq_gba_hd_affine`) | Off/2×–8×; **Off** | Hidden; core default. | Blanket decision |
| GB-on-GBA border and panel (`arq_gba_gb_advance_border`, `arq_gba_gb_advance_panel`) | Cropped/Shown; **Cropped**. GBA/GBC panel; **GBA** | Hidden; core defaults. | Blanket decision |
| Frame Skip and Fast-Forward Skip (`arq_gba_frame_skip`, `arq_gba_fast_forward_skip`) | Off/Auto/1/2/3; **Off**. Off/On; **On** | Hidden; core defaults. | Blanket decision |
| Layer Selection and visibility toggles (`arq_gba_layer_selection`, `arq_gba_layer_bg0`, `arq_gba_layer_bg1`, `arq_gba_layer_bg2`, `arq_gba_layer_bg3`, `arq_gba_layer_gb_background`, `arq_gba_layer_gb_window`, `arq_gba_layer_sprites`) | Off/On; **Off**. Individual layers Shown/Hidden; **Shown** | Developer-only. | Explicit |
| LCD Effects and LCD Ghosting (`arq_gba_lcd_effects`, `arq_gba_lcd_ghosting`) | Effects Off/On; **Off**. Ghosting Off/25/50/75/100%; **Off** | Hidden; Ko Boy owns e-ink processing. | Blanket decision |
| Interlaced Rows, LCD Scale, Screen Size (`arq_gba_lcd_interleave`, `arq_gba_lcd_grid`, `arq_gba_lcd_screen`) | Off/On; **Off**. Off/Fit/2×–8×; **Off**. Auto and listed resolutions/custom; **Auto** | Hidden; Ko Boy owns scaling and presentation. | Blanket decision |
| Custom LCD width/height digits (`arq_gba_lcd_width_hundreds`, `arq_gba_lcd_width_tens`, `arq_gba_lcd_width_ones`, `arq_gba_lcd_height_hundreds`, `arq_gba_lcd_height_tens`, `arq_gba_lcd_height_ones`) | Numeric components; defaults form **1280×720** | Hidden; inactive while LCD Scale is Off. | Blanket decision |
| Pixel Gaps, LCD Subpixels, GB Pixel Shadow and distance, LCD Effect Threads (`arq_gba_lcd_gaps`, `arq_gba_lcd_subpixels`, `arq_gba_lcd_shadow`, `arq_gba_lcd_shadow_distance`, `arq_gba_lcd_threads`) | Gaps Off/On; **Off**. Subpixels Off–100%; **Off**. Shadow Off/eight directions; **Off**. 0.5–2.5; **1.5**. Threads Auto/1–4; **Auto** | Hidden; Ko Boy owns presentation. | Blanket decision |
| GBA Audio Output, GB Audio Filter, Low-Pass Filter (`arq_gba_gba_audio_output`, `arq_gba_gb_audio_filter`, `arq_gba_low_pass_filter`) | Speaker/Headphones/Off; **Speaker**. Accurate/offset-only/Off; **Accurate**. Off/20/40/60/80%; **Off** | Hidden at core defaults; audio-character controls are explicitly deferred. | Explicit deferment |
| Channel Selection and channel switches (`arq_gba_channel_selection`, `arq_gba_channel_pulse1`, `arq_gba_channel_pulse2`, `arq_gba_channel_wave`, `arq_gba_channel_noise`, `arq_gba_channel_direct_a`, `arq_gba_channel_direct_b`) | Off/On; **Off**. Individual channels On/Off; **On** | Hidden; core defaults. | Blanket decision |
| Left Stick as D-Pad (`arq_gba_left_stick_dpad`) | Off, On; **Off** | Hidden; core default. | Blanket decision |
| Turbo Button Period (`arq_gba_turbo_period`) | Dynamically generated frame periods; **4** | Hidden; core default. | Blanket decision |
| L2/R2 and L3 behavior (`arq_gba_l2_r2`, `arq_gba_l3_button`) | Fast-forward/toggle/turbo; **Fast-forward**. Fast-forward toggle/soft reset/Off; **Fast-forward toggle** | Hidden; core defaults. | Blanket decision |
| Tilt Control (`arq_gba_gb_tilt`) | Left stick, right stick, D-pad, device motion; **left stick** | Fixed to D-pad; the core consults it only for applicable motion-sensor cartridges. | Explicit |
| Device Motion Rotation (`arq_gba_motion_rotation`) | 0°, 90°, 180°, 270°; **0°** | Hidden; core default. | Blanket decision |
| Solar Sensor (`arq_gba_solar_sensor`) | 0–10; **5** | User-facing only when the core reports applicable solar hardware. | Explicit |
| Restart Combo (`arq_gba_restart_buttons`) | Several combos or Off; **L+R+Start** | Hidden; core default. | Blanket decision |
| Link Mode and Shared Controls (`arq_gba_link_mode`, `arq_gba_shared_controls`) | Off/Together/Separate/GameCube; **Off**. Off/Everyone/Pass Around; **Off** | Hidden; link features are outside the current Ko Boy UI. | Blanket decision |
| Link players and Player 2 game (`arq_gba_link_players`, `arq_gba_player2_game`) | 2/3/4; **2**. Dynamic game list; **Same Game** | Hidden; inactive with Link Mode Off. | Blanket decision |
| Link cartridge/ports/timing/printer/GameCube address (`arq_gba_link_cartridge`, `arq_gba_link_port`, `arq_gba_gb_link_port`, `arq_gba_gb_link_timing`, `arq_gba_gb_printer`, `arq_gba_gamecube_address`) | Inserted/Removed; **Inserted**. Cable/Wireless; **Cable**. Cable/Four Player; **Cable**. Standard/Exact; **Standard**. Off/On; **Off**. Network/localhost; **Network** | Hidden; link features are outside the current Ko Boy UI. | Blanket decision |
| Link screen layout and controls (`arq_gba_link_screens`, `arq_gba_link_l2`, `arq_gba_r2_follows`, `arq_gba_switch_controller`, `arq_gba_player_numbers`) | Layout choices; **Side by Side**. L2 fast-forward/previous; **Fast-forward**. Follow Auto/1–4; **Auto**. Controller combos/Off; **Start+L2+R2**. Numbers Off/On; **On** | Hidden; link features are outside the current Ko Boy UI. | Blanket decision |
| Send/receive/back up/load saves (`arq_gba_send_save`, `arq_gba_receive_into`, `arq_gba_back_up_save`, `arq_gba_load_save`, `arq_gba_load_into`) | Dynamic actions/targets; action defaults **Off**, target defaults **Auto/Same Player** | Hidden; Ko Boy owns its save UI and placement. | Blanket decision |
| Netplay progress, new-player saves, Player 1 folder (`arq_gba_keep_progress`, `arq_gba_new_save`, `arq_gba_player1_saves`) | Off/On; **Off**. New/Copy; **New**. Save folder/arqGBA folder; **Save folder** | Hidden; Ko Boy owns save placement and does not expose link/netplay. | Blanket decision |
| Backups kept/listed (`arq_gba_keep_saves`, `arq_gba_list_saves`) | 5/10/20/All; **10**. 10/20/40/80/126; **10** | Hidden; core defaults. | Blanket decision |
| Safe Saves and Fast Flash Saves (`arq_gba_safe_saves`, `arq_gba_fast_flash_saves`) | Off/On; **On**. Off/On; **Off** | Hidden; core defaults. | Blanket decision |

## arqNES

Pinned commit: `2a24960d1e6c3c2a74b95d0cff415099e7216400`.

| Core option(s) | Available values; core default | Ko Boy policy | Discussion status |
| --- | --- | --- | --- |
| Region (`arq_nes_region`) | Auto, NTSC, PAL, Dendy; **Auto** | Hidden; core default/header detection. | Blanket decision |
| PPU Accuracy (`arq_nes_ppu`) | Fast, Balanced, Exact; **Fast** | Developer-only. | Explicit |
| Overclock (`arq_nes_overclock`) | Off, 2×/3×/4× vblank, 2×/3× after picture; **Off** | Hidden; core default. | Blanket decision |
| Disk System Fast Loading (`arq_nes_fds_fast`) | Off, On; **Off** | User-facing only for detected FDS games. | Explicit |
| Game Genie and game-on-top (`arq_nes_game_genie`, `arq_nes_par_game`) | Off/On; **Off**. Dynamic game list; **None** | Hidden; core defaults. | Blanket decision |
| Cheat Codes 1–5 (`arq_nes_cart_code_1`, `arq_nes_cart_code_2`, `arq_nes_cart_code_3`, `arq_nes_cart_code_4`, `arq_nes_cart_code_5`) | Dynamic code lists; **None** | Hidden; core defaults. | Blanket decision |
| Cart Jumper (`arq_nes_jumper`) | Auto, 0–23; **Auto** | Hidden; core default. | Blanket decision |
| Palette, NTSC/PAL Filter, Scanlines (`arq_nes_palette`, `arq_nes_filter`, `arq_nes_scanlines`) | Dynamic palette list; **arqNES NTSC**. Off/Composite/S-Video; **Off**. Off/Light/Medium/Dark; **Off** | Hidden; Ko Boy owns monochrome e-ink presentation. | Blanket decision |
| Sprite Limit (`arq_nes_sprite_limit`) | 8 per line, No limit; **8 per line** | User-facing. | Explicit |
| Aspect Ratio and crops (`arq_nes_aspect`, `arq_nes_crop_vertical`, `arq_nes_crop_horizontal`) | 4:3/8:7/square; **4:3**. 0/4/8/12/16; vertical **8**, horizontal **0** | Hidden; Ko Boy currently applies its own NES viewport policy. | Blanket decision |
| Main-channel volume and pan (`arq_nes_volume_pulse1`, `arq_nes_pan_pulse1`, `arq_nes_volume_pulse2`, `arq_nes_pan_pulse2`, `arq_nes_volume_triangle`, `arq_nes_pan_triangle`, `arq_nes_volume_noise`, `arq_nes_pan_noise`, `arq_nes_volume_dmc`, `arq_nes_pan_dmc`, `arq_nes_volume_cart`, `arq_nes_pan_cart`) | Volume 0%–100%; **100%**. Pan Left–Right; **Center** | Hidden; core defaults. | Blanket decision |
| Expansion-voice volume and pan (`arq_nes_volume_*`, `arq_nes_pan_*` for VRC6, VRC7, Sunsoft 5B, Namco 163, and MMC5 voices) | Volume 0%–100%; **100%**. Pan Left–Right; **Center** | Hidden; shown by the core only for the applicable chip. | Blanket decision |
| Layer Selection; background/front/behind sprite visibility (`arq_nes_layer_selection`, `arq_nes_layer_background`, `arq_nes_layer_sprites_front`, `arq_nes_layer_sprites_behind`) | Selection Off/On; **Off**. Layers Shown/Hidden; **Shown** | Developer-only. | Explicit |
| Main-channel switches (`arq_nes_channel_selection`, `arq_nes_channel_pulse1`, `arq_nes_channel_pulse2`, `arq_nes_channel_triangle`, `arq_nes_channel_noise`, `arq_nes_channel_dmc`, `arq_nes_channel_cart`) | Selection Off/On; **Off**. Individual channels On/Off; **On** | Hidden; core defaults. | Blanket decision |
| Expansion-voice switches (`arq_nes_channel_*` for VRC6, VRC7, Sunsoft 5B, Namco 163, and MMC5 voices) | On/Off; **On** | Hidden; shown by the core only for the applicable chip. | Blanket decision |
| Supervision channel switches (`arq_nes_channel_sv_square1`, `arq_nes_channel_sv_square2`, `arq_nes_channel_sv_noise`, `arq_nes_channel_sv_samples`) | On/Off; **On** | Hidden; shown by the core only for Supervision games with Channel Selection On. Ko Boy routes `.sv` and `.ws` Supervision games to arqNES. | Blanket decision |
| Gamate channel switches (`arq_nes_channel_gm_a`, `arq_nes_channel_gm_b`, `arq_nes_channel_gm_c`) | On/Off; **On** | Hidden; shown by the core only for Gamate games with Channel Selection On. Ko Boy does not route Gamate games through arqNES. | Blanket decision |
| Supervision multicart and LCD (`arq_nes_sv_game`, `arq_nes_sv_palette`, `arq_nes_sv_ghosting`) | Games 1–8; **Game 1**. Grey, Game Boy, Game Boy Pocket, Game Boy Light, Amber, Gamate; **Grey**. Off/25%/50%/75%/100%; **Off** | Hidden; core defaults. Game selection is hidden, so a multicart cartridge starts at Game 1 and each reset advances to the next game. | Blanket decision |
| Gamate link cable (`arq_nes_gm_link`, `arq_nes_gm_link_timing`, `arq_nes_gm_link_screen`, `arq_nes_gm_link_l2`, `arq_nes_gm_r2_follows`, `arq_nes_gm_switch_controller`, `arq_nes_gm_player_numbers`) | Link Mode Off/Together/Separate; **Off**. Timing Standard/Exact; **Standard**. Screen layouts; **Side by Side**. L2 Fast-Forward/Previous Layout; **Fast-Forward**. Follow Auto/1/2; **Auto**. Combos/Off; **Start+L2+R2**. Numbers Off/On; **On** | Hidden at core defaults, so no link cable is attached. Link features are outside the current Ko Boy UI. | Blanket decision |
| Turbo Button Period (`arq_nes_turbo_period`) | Dynamically generated frame periods; **4** | Hidden; core default. | Blanket decision |
| Allow Opposing Directions; Left Stick as D-Pad (`arq_nes_opposing`, `arq_nes_left_stick_dpad`) | Off/On; **Off**. Off/On; **On** | Hidden; core defaults. | Blanket decision |
| Four Players; Famicom Expansion Port (`arq_nes_four_players`, `arq_nes_expansion`) | Auto/Off/Four Score/Famicom; **Auto**. Auto/None/Paddle/Power Pad/Keyboard; **Auto** | Hidden; core/header defaults. | Blanket decision |
| Zapper input, sensitivity, and stick invert (`arq_nes_zapper_aim`, `arq_nes_zapper_sensitivity`, `arq_nes_stick_invert`) | Stick pan/absolute, light gun, mouse; **stick pan**. 25%–300%; **100%**. Off/horizontal/vertical/both; **Off** | Hidden; core defaults. | Blanket decision |
| Zapper motion mode/range/sensitivity/invert/rotation (`arq_nes_motion_sensor`, `arq_nes_motion_range`, `arq_nes_motion_sensitivity`, `arq_nes_motion_invert`, `arq_nes_motion_rotation`) | Off/gyro/accelerometer; **Off**. Whole/Fine; **Whole**. 25%–300%; **100%**. Invert choices; **Off**. 0°/90°/180°/270°; **0°** | Hidden; core defaults. | Blanket decision |
| VS PPU and controller swap (`arq_nes_vs_ppu`, `arq_nes_vs_swap`) | Auto and hardware PPUs; **Auto**. Auto/Off/On; **Auto** | Hidden; core/header defaults. | Blanket decision |
| VS DIP switches 1–16 (`arq_nes_vs_dip1`, `arq_nes_vs_dip2`, `arq_nes_vs_dip3`, `arq_nes_vs_dip4`, `arq_nes_vs_dip5`, `arq_nes_vs_dip6`, `arq_nes_vs_dip7`, `arq_nes_vs_dip8`, `arq_nes_vs_dip9`, `arq_nes_vs_dip10`, `arq_nes_vs_dip11`, `arq_nes_vs_dip12`, `arq_nes_vs_dip13`, `arq_nes_vs_dip14`, `arq_nes_vs_dip15`, `arq_nes_vs_dip16`) | Off, On; **Off** | Hidden; core defaults. | Blanket decision |
| VS DualSystem Screens (`arq_nes_vs_screens`) | Both/Main/Second; **Both** | Hidden; core default. | Blanket decision |

## superwhizkid

Pinned commit: `4b53359a1cc921e73ccb06223c8f449be0bebd80`.

| Core option | Available values; core default | Ko Boy policy | Discussion status |
| --- | --- | --- | --- |
| Palette (`superwhizkid_palette`) | Original, Auto, Gamate LCD, Greyscale, RGB, Custom; **Original** | Fixed to Greyscale. | Explicit |
| Custom palette RGB565 channels (`superwhizkid_custom_shade0_red`, `superwhizkid_custom_shade0_green`, `superwhizkid_custom_shade0_blue`, `superwhizkid_custom_shade1_red`, `superwhizkid_custom_shade1_green`, `superwhizkid_custom_shade1_blue`, `superwhizkid_custom_shade2_red`, `superwhizkid_custom_shade2_green`, `superwhizkid_custom_shade2_blue`, `superwhizkid_custom_shade3_red`, `superwhizkid_custom_shade3_green`, `superwhizkid_custom_shade3_blue`, `superwhizkid_custom_ink_red`, `superwhizkid_custom_ink_green`, `superwhizkid_custom_ink_blue`) | Red/blue 0–31; green 0–63. Defaults: shades **(31,63,31)**, **(21,42,21)**, **(10,21,10)**, **(0,0,0)**; ink **(0,0,0)** | Hidden; Ko Boy fixes the palette to Greyscale. | Blanket decision |
| Contrast (`superwhizkid_contrast`) | 1–16; **8** | Developer-only. | Explicit |
| Audio Output (`superwhizkid_audio_output`) | Stereo, Mono, Built-in Speaker; **Stereo** | User-facing only when Bluetooth audio was connected at game launch. | Explicit |
| Catch quick taps (`superwhizkid_tap_latch`) | Off, On; **Off** | User-facing. | Explicit |
| LCD Ghosting (`superwhizkid_lcd_ghosting`) | Off, 1–5; **Off** | Fixed to Off. | Explicit |
| Redraw Flicker Reduction (`superwhizkid_flicker_reduction`) | Off, Auto, 1–3 frames; **Off** | Developer-only; Ko Boy default is 1 frame. | Explicit |
| Debug: Display Full Framebuffer (`superwhizkid_debug_full_framebuffer`) | Off, On; **Off** | Hidden; core default. | Blanket decision |
| BIOS Priority (`superwhizkid_bios`) | UMC, Bit, SWK; **UMC** | Fixed to UMC. Upstream falls back UMC and Bit to each other, then SWK; SWK falls back to UMC, then Bit. Ko Boy accepts an SWK-only setup through that fallback, so `gamate_bios_swk.bin` loads when UMC and Bit are absent. The SWK replacement is experimental. | Explicit; SWK fallback accepted |
| Skip BIOS intro (`superwhizkid_skip_intro`) | Off, On; **Off** | Fixed to Off. | Explicit |
