#!/bin/sh
# Michirube launcher - local development build.
# Starts the browser from the obj-michishirube build tree.
PROJECT="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
BINDIR="$PROJECT/obj-michishirube/dist/bin"

if [ -x "$BINDIR/Michirube-bin" ]; then
    BIN="Michirube-bin"
elif [ -x "$BINDIR/Michirube" ]; then
    BIN="Michirube"
else
    echo "Michirube build not found at $BINDIR" >&2
    exit 1
fi

cd "$BINDIR" || exit 1
exec "./$BIN" "$@"