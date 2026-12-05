ARMGBA_ROOT := deps/armgba
ARMGBA_OBJ_DIR := build/obj/armgba
ARMGBA_OUTPUT := build/armgba_libretro.so

ARMGBA_CORE_SOURCES := \
	src/bios-image.c src/bus.c src/cheats.c src/gba.c src/memory.c \
	src/state.c src/timing.c src/audio/audio.c src/audio/audio-thread.c \
	src/audio/psg.c \
	src/cart/actionreplay.c src/cart/fcd.c src/cart/cart.c \
	src/cart/ereader.c src/cart/gpio.c src/cart/overrides.c \
	src/cart/savedata.c src/cpu/arm.c src/cpu/decode.c src/cpu/step.c \
	src/io/dma.c src/io/io.c src/io/rfu.c src/io/sio.c src/io/timer.c \
	src/video/render-thread.c src/video/render.c src/video/render-neon.c \
	src/video/video.c src/cpu/jit.c src/cpu/lean.c src/cpu/a32/backend.c
ARMGBA_CORE_OBJECTS := $(patsubst %.c,$(ARMGBA_OBJ_DIR)/%.o,$(ARMGBA_CORE_SOURCES))
ARMGBA_LIBRETRO_C_SOURCES := \
	libretro/libretro.c libretro/clock.c \
	libretro/options.c libretro/saves.c libretro/dolphin.c \
	libretro/link.c libretro/games.c libretro/cht.c \
	libretro/gbacheats.c libretro/savefiles.c \
	libretro/dmg07.c libretro/ereader.c libretro/printer.c \
	libretro/printout.c \
	libretro/megaduck/laptop.c libretro/megaduck/megaduck_laptop.c \
	libretro/megaduck/megaduck_laptop_init.c \
	libretro/megaduck/megaduck_laptop_keyboard.c \
	libretro/megaduck/megaduck_laptop_printer.c \
	libretro/megaduck/megaduck_laptop_rtc.c \
	libretro/megaduck/megaduck_laptop_speech.c \
	libretro/megaduck/megaduck_laptop_buffer_receive.c \
	libretro/megaduck/megaduck_laptop_buffer_send.c
ARMGBA_LIBRETRO_C_OBJECTS := \
	$(patsubst %.c,$(ARMGBA_OBJ_DIR)/%.o,$(ARMGBA_LIBRETRO_C_SOURCES))
# NickelTC GCC 4.9 cannot compile libretro/lcd.c's optional CPU LCD effects:
# it predates __builtin_convertvector. Ko Boy does its own display processing,
# so the eventual link will provide a no-effects compatibility implementation.
ARMGBA_LIBRETRO_BLOCKED_SOURCE := libretro/lcd.c
ARMGBA_LCD_COMPAT_OBJECT := $(ARMGBA_OBJ_DIR)/koboy/armgba_lcd_compat.o
ARMGBA_GB_ADAPTER_OBJECT := $(ARMGBA_OBJ_DIR)/libretro/gb-arq_gb.o
ARMGBA_GB_SOURCES := $(shell cd $(ARMGBA_ROOT) && find arqulators/gb -name '*.c' | sort)
ARMGBA_GB_OBJECTS := \
	$(patsubst %.c,$(ARMGBA_OBJ_DIR)/%.o,$(ARMGBA_GB_SOURCES))
ARMGBA_ARQULATORS_LIBRETRO_SOURCES := $(shell cd $(ARMGBA_ROOT) && \
	find arqulators/libretro -maxdepth 1 -name '*.c' | sort)
ARMGBA_ARQULATORS_LIBRETRO_OBJECTS := \
	$(patsubst %.c,$(ARMGBA_OBJ_DIR)/%.o,$(ARMGBA_ARQULATORS_LIBRETRO_SOURCES))
ARMGBA_ARCHIVE_SOURCES := $(shell cd $(ARMGBA_ROOT) && \
	find arqulators/deps/libretro-common arqulators/deps/7zip -name '*.c' | sort)
ARMGBA_ARCHIVE_OBJECTS := \
	$(patsubst %.c,$(ARMGBA_OBJ_DIR)/%.o,$(ARMGBA_ARCHIVE_SOURCES))
ARMGBA_PROBE_OBJECT := $(ARMGBA_OBJ_DIR)/koboy/armgba_probe.o
ARMGBA_PROBE_OUTPUT := build/armgba-probe
ARMGBA_CORE_LIBRARY_OBJECTS := \
	$(ARMGBA_CORE_OBJECTS) $(ARMGBA_LIBRETRO_C_OBJECTS) \
	$(ARMGBA_LCD_COMPAT_OBJECT) $(ARMGBA_GB_ADAPTER_OBJECT) \
	$(ARMGBA_GB_OBJECTS) $(ARMGBA_ARQULATORS_LIBRETRO_OBJECTS) \
	$(ARMGBA_ARCHIVE_OBJECTS)
ARMGBA_DEPENDENCIES := $(ARMGBA_CORE_LIBRARY_OBJECTS:.o=.d) \
	$(ARMGBA_PROBE_OBJECT:.o=.d)

-include $(ARMGBA_DEPENDENCIES)

ARMGBA_CPPFLAGS := \
	-I$(ARMGBA_ROOT)/arqulators/libretro \
	-I$(ARMGBA_ROOT)/arqulators/deps/libretro-common/include \
	-I$(ARMGBA_ROOT)/src \
	-Isrc/koboy
ARMGBA_CORE_CPPFLAGS := \
	-I$(ARMGBA_ROOT)/libretro \
	-I$(ARMGBA_ROOT)/arqulators/libretro \
	-I$(ARMGBA_ROOT)/arqulators/common \
	-I$(ARMGBA_ROOT)/arqulators/emit \
	-I$(ARMGBA_ROOT)/arqulators/deps \
	-I$(ARMGBA_ROOT)/arqulators/deps/libretro-common/include \
	-I$(ARMGBA_ROOT)/src
ARMGBA_CFLAGS := -O3 -std=gnu11 -Wall -Wextra -fwrapv -fPIC \
	-fvisibility=hidden \
	$(KOBO_DEPFLAGS) \
	$(KOBO_CPU_FLAGS)
ARMGBA_GB_CPPFLAGS := -I$(ARMGBA_ROOT)/arqulators/gb \
	-I$(ARMGBA_ROOT)/arqulators/common
ARMGBA_ARCHIVE_CPPFLAGS := \
	-I$(ARMGBA_ROOT)/arqulators/deps \
	-I$(ARMGBA_ROOT)/arqulators/deps/libretro-common/include \
	-DHAVE_ZLIB -DHAVE_7ZIP

.PHONY: armgba-core armgba-core-check armgba-libretro-check armgba-probe armgba-clean

armgba-core: $(ARMGBA_OUTPUT)

$(ARMGBA_OUTPUT): $(ARMGBA_CORE_LIBRARY_OBJECTS)
	@mkdir -p $(@D)
	./scripts/nickeltc-core-link --version-script \
		$(ARMGBA_ROOT)/arqulators/libretro/link.T -o $@ $^ -lpthread

armgba-core-check: $(ARMGBA_CORE_OBJECTS)

armgba-libretro-check: $(ARMGBA_LIBRETRO_C_OBJECTS)

armgba-probe: $(ARMGBA_PROBE_OUTPUT)

$(ARMGBA_PROBE_OUTPUT): build/obj/koboy/libretro_core.o $(ARMGBA_PROBE_OBJECT) \
	build/obj/koboy/libretro_library.o build/obj/koboy/core_options.o
	@mkdir -p $(@D)
	$(KOBO_LINK) $(KOBO_LDFLAGS) -o $@ $^ -lpthread -lz -ldl

$(ARMGBA_PROBE_OBJECT): src/koboy/armgba_probe.cpp
	@mkdir -p $(@D)
	$(KOBO_CXX) $(ARMGBA_CPPFLAGS) $(KOBO_CXXFLAGS) -c -o $@ $<

$(ARMGBA_LCD_COMPAT_OBJECT): src/koboy/armgba_lcd_compat.c
	@mkdir -p $(@D)
	$(KOBO_CC) $(ARMGBA_CORE_CPPFLAGS) $(ARMGBA_CFLAGS) -c -o $@ $<

$(ARMGBA_GB_ADAPTER_OBJECT): $(ARMGBA_ROOT)/libretro/gb-arq_gb.c
	@mkdir -p $(@D)
	$(KOBO_CC) $(ARMGBA_CORE_CPPFLAGS) $(ARMGBA_GB_CPPFLAGS) \
		$(ARMGBA_CFLAGS) -c -o $@ $<

$(ARMGBA_OBJ_DIR)/arqulators/gb/%.o: $(ARMGBA_ROOT)/arqulators/gb/%.c
	@mkdir -p $(@D)
	$(KOBO_CC) $(ARMGBA_GB_CPPFLAGS) $(ARMGBA_CFLAGS) -c -o $@ $<

$(ARMGBA_OBJ_DIR)/arqulators/deps/%.o: $(ARMGBA_ROOT)/arqulators/deps/%.c
	@mkdir -p $(@D)
	$(KOBO_CC) $(ARMGBA_ARCHIVE_CPPFLAGS) $(ARMGBA_CFLAGS) -c -o $@ $<

$(ARMGBA_OBJ_DIR)/%.o: $(ARMGBA_ROOT)/%.c
	@mkdir -p $(@D)
	$(KOBO_CC) $(ARMGBA_CORE_CPPFLAGS) $(ARMGBA_CFLAGS) -c -o $@ $<

armgba-clean:
	rm -rf $(ARMGBA_OBJ_DIR) $(ARMGBA_OUTPUT) $(ARMGBA_PROBE_OUTPUT)
