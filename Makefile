UNAME_S := $(shell uname -s)

TARGET  = shell
SRC     = src/main.c src/builtin.c src/completion.c src/redirect.c src/pipe.c

CFLAGS  = -std=c99 -Wall -Wextra -Isrc

ifeq ($(UNAME_S),Darwin)
    READLINE_PREFIX = $(shell brew --prefix readline)
    SDK             = $(shell xcrun --sdk macosx --show-sdk-path)

    CC      = clang
    CFLAGS  += -isysroot $(SDK) -I$(READLINE_PREFIX)/include
    LDFLAGS = -L$(READLINE_PREFIX)/lib -L$(SDK)/usr/lib -lreadline
else
    CC      = cc
    CFLAGS  += $(shell pkg-config --cflags readline 2>/dev/null)
    LDFLAGS = $(shell pkg-config --libs readline 2>/dev/null || echo -lreadline)
endif

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) $(SRC) -o $@ $(LDFLAGS)

clean:
	rm -f $(TARGET)

.PHONY: clean
