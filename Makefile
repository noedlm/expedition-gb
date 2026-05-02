# Expedition GB — GBDK-2020 (https://github.com/gbdk-2020/gbdk-2020)
#
# Install: download a release ZIP, extract, then point ONE of these at that folder:
#   GBDK_HOME  (matches upstream GBDK examples)  e.g. C:/gbdk-2020
#   GBDKDIR    (common in docs)                  e.g. C:/gbdk-2020
#
# PowerShell:  $env:GBDK_HOME = "C:\gbdk-2020"
# bash/zsh:     export GBDK_HOME="$HOME/gbdk-2020"

ROM_NAME := expedition-gb

ifndef GBDK_HOME
ifdef GBDKDIR
GBDK_HOME := $(GBDKDIR)
else
$(error Set GBDK_HOME (or GBDKDIR) to your GBDK-2020 root — the folder that contains bin/lcc. See README.md.)
endif
endif

LCC := $(GBDK_HOME)/bin/lcc

ifdef GBDK_DEBUG
LCCFLAGS += -debug -v
endif

SOURCES := src/main.c

.PHONY: all clean

all: $(ROM_NAME).gb

$(ROM_NAME).gb: $(SOURCES)
	"$(LCC)" $(LCCFLAGS) -o $@ $(SOURCES)

clean:
	rm -f $(ROM_NAME).gb *.ihx *.map *.noi *.sym *.lst *.o *.adb
