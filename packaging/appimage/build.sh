#!/usr/bin/env bash
# Crea dist/CloudRip-x86_64.AppImage. Richiede: curl, tar, xz, unzip, uv.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
WORK="$ROOT/build/appimage"
APPDIR="$WORK/CloudRip.AppDir"
rm -rf "$WORK"; mkdir -p "$WORK" "$ROOT/dist"
cd "$WORK"

# Python "standalone": compilato contro una glibc vecchia, include Tk.
export UV_PYTHON_INSTALL_DIR="$WORK/python"
uv python install 3.12
uv venv --python-preference only-managed --python 3.12 venv
uv pip install --python venv/bin/python "yt-dlp[default]" pyinstaller

# PyInstaller non sempre trova Tcl/Tk del Python standalone: li aggiungo a mano.
PYLIB="$(venv/bin/python -c 'import sys; print(sys.base_prefix)')/lib"
TKLIBS=()
for lib in "$PYLIB"/libtcl*.so* "$PYLIB"/libtk*.so*; do
    [ -f "$lib" ] && TKLIBS+=(--add-binary "$lib:.")
done

venv/bin/pyinstaller --noconfirm "${TKLIBS[@]}" --onedir --name cloudrip \
    --collect-all yt_dlp --collect-all yt_dlp_ejs \
    --distpath dist --workpath pyi --specpath pyi "$ROOT/main.py"

mkdir -p "$APPDIR/usr"
cp -a dist/cloudrip "$APPDIR/usr/lib"
cp "$ROOT/cloudrip.png" "$APPDIR/usr/lib/"

curl -fL -o ffmpeg.tar.xz https://github.com/BtbN/FFmpeg-Builds/releases/download/latest/ffmpeg-master-latest-linux64-gpl-shared.tar.xz
mkdir ffmpeg && tar -xf ffmpeg.tar.xz -C ffmpeg --strip-components=1
mkdir -p "$APPDIR/usr/lib/ffmpeg/bin"
cp ffmpeg/bin/ffmpeg ffmpeg/bin/ffprobe "$APPDIR/usr/lib/ffmpeg/bin/"
cp -a ffmpeg/lib "$APPDIR/usr/lib/ffmpeg/lib"
rm -rf "$APPDIR/usr/lib/ffmpeg/lib/pkgconfig"
cp ffmpeg/LICENSE.txt "$APPDIR/usr/lib/ffmpeg/"

curl -fL -o deno.zip https://github.com/denoland/deno/releases/latest/download/deno-x86_64-unknown-linux-gnu.zip
unzip -q deno.zip -d "$APPDIR/usr/bin-extra"

cat > "$APPDIR/AppRun" <<'RUN'
#!/bin/sh
HERE="$(dirname "$(readlink -f "$0")")"
export PATH="$PATH:$HERE/usr/bin-extra"
exec "$HERE/usr/lib/cloudrip" "$@"
RUN
chmod +x "$APPDIR/AppRun"
cp "$ROOT/packaging/cloudrip.desktop" "$APPDIR/"
cp "$ROOT/cloudrip.png" "$APPDIR/"
ln -s cloudrip.png "$APPDIR/.DirIcon"
cp "$ROOT/LICENSE.md" "$APPDIR/"

curl -fL -o appimagetool https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage
chmod +x appimagetool
ARCH=x86_64 APPIMAGE_EXTRACT_AND_RUN=1 ./appimagetool "$APPDIR" "$ROOT/dist/CloudRip-x86_64.AppImage"
