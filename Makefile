CC ?= gcc
ZIG ?= zig
CFLAGS := -O3 -std=c11 -Wall -Wextra -Werror

test: test_lila_ui_state
	./test_lila_ui_state

test_lila_ui_state: lila_island/test_lila_ui_state.c lila_island/lila_qr.c lila_island/lila_ui_state.c
	$(CC) $(CFLAGS) $^ -o $@ -lm

win32:
	$(ZIG) cc -target x86_64-windows-gnu -O3 -std=c11 -Wall -Wextra -Werror -Wl,--subsystem,windows lila_island/lila_island_win32.c lila_island/lila_island_render.c lila_island/lila_schannel.c lila_island/lila_ui_state.c lila_island/lila_qr.c lila_island/lila_companion_srv.c lila_core/lila_oia.c -o lila_island.exe -lgdi32 -luser32 -lshell32 -lcomdlg32 -ladvapi32 -lcrypt32 -lsecur32 -lws2_32 -lwinmm -lm
