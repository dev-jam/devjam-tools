# Copyright (C) 2026 Bob Rosbag <mail@bobrosbag.nl>
# SPDX-License-Identifier: GPL-3.0-or-later
#
# devjam-tools - install targets
#
#   make install     install the commands in $(BINDIR) and $(SBINDIR)
#   make uninstall   remove them
#   make check       syntax check of every script (bash -n or sh -n,
#                    after its interpreter line)
#
# Variables: PREFIX (default /usr/local), BINDIR, SBINDIR, DESTDIR (staged
# installs for packaging).

PREFIX  ?= /usr/local
BINDIR  ?= $(PREFIX)/bin
SBINDIR ?= $(PREFIX)/sbin

INSTALL ?= install

BIN  = $(sort $(wildcard bin/*))
SBIN = $(sort $(wildcard sbin/*))

.PHONY: all install uninstall check

all:
	@:

install:
	$(INSTALL) -d $(DESTDIR)$(BINDIR) $(DESTDIR)$(SBINDIR)
	$(INSTALL) -m 0755 $(BIN) $(DESTDIR)$(BINDIR)/
	$(INSTALL) -m 0755 $(SBIN) $(DESTDIR)$(SBINDIR)/

uninstall:
	rm -f $(addprefix $(DESTDIR)$(BINDIR)/,$(notdir $(BIN)))
	rm -f $(addprefix $(DESTDIR)$(SBINDIR)/,$(notdir $(SBIN)))

check:
	@for s in $(BIN) $(SBIN); do \
		case "$$(head -n 1 $$s)" in \
			*bash*) sh=bash ;; \
			*) sh=sh ;; \
		esac; \
		echo "$$sh -n $$s"; $$sh -n $$s || exit 1; \
	done
