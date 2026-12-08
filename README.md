# devjam-tools

Small command line tools for audio and video files, file handling and
system upkeep. Several of them are meant to be started from a file
manager (service menus, custom actions) and wait for Enter before the
terminal closes.

## Commands

Audio and video:

| Command | What it does | Uses |
| --- | --- | --- |
| `aud-convert-codec` | convert audio files to FLAC, 320 kbps MP3 or WAV | ffmpeg, ffprobe |
| `aud-convert-channels` | convert audio files between mono and stereo | sox, soxi |
| `audio-monitor` | show the open ALSA PCM substreams with their hardware parameters and status | ALSA (`/proc/asound`) |
| `check-flac` | test FLAC files in one or more folders | flac |
| `vid-convert-codec` | recompress video to MP4 (H.264/AAC) or AVI (Xvid/MP3) | ffmpeg |
| `vid-convert-container` | remux video to MKV or MP4 without re-encoding | mkvmerge, ffmpeg |
| `change-fourcc` | set the FourCC of video files to XVID | cfourcc |
| `convert-folder-to-video-iso` | make DVD ISO images from DVD folders | genisoimage |
| `extract-microvideo` | extract the video from a motion photo (`MVIMG_*.jpg`) | exiv2 |
| `mediainfo-gui-multi` | open each file in its own MediaInfo window | mediainfo-gui |

Files:

| Command | What it does | Uses |
| --- | --- | --- |
| `check-dupes-fclones`, `check-dupes-isolate-fclones` | list duplicate files (all, or only across the given folders) | fclones |
| `check-unique-fclones`, `check-unique-isolate-fclones` | list unique files (all, or only across the given folders) | fclones |
| `compare-diffoscope` | compare two files or folders | diffoscope |
| `copy-quoted-paths` | copy the quoted paths of files to the clipboard, on one line or one per line | wl-copy, xclip or xsel |
| `csv2tsv` | convert CSV files to TSV | csvtool |
| `evtx2xml` | convert Windows event logs (EVTX) to XML | evtxexport (libevtx) |
| `tar-all-files` | make a tar archive of each file or folder, with gzip, lz4 or zstd | tar and the compressor |

System:

| Command | What it does | Uses |
| --- | --- | --- |
| `smart-menu` | interactive SMART menu for SATA and NVMe disks | smartctl, lsblk, sudo |
| `check-io-schedulers` | show the I/O scheduler of every disk | |
| `systemd-find-junk` | find dangling systemd enablement links and stale `/etc/fstab` entries | systemd |
| `testx` | start a second X server on `:1`, VT 8, for 10 seconds | X server |
| `nspawn` (sbin) | systemd-nspawn wrapper with debug, rescue, sandbox and boot modes, for live-build chroots and system rescue | systemd-nspawn |
| `fstrim-all`, `fstrim-home` (sbin) | trim all mounted filesystems, or `/home` | fstrim, sudo |
| `suspend-disable`, `suspend-enable` (sbin) | mask or unmask the systemd sleep, suspend and hibernate targets | systemctl |

## Install

```sh
make install                                  # /usr/local/bin and /usr/local/sbin
make install PREFIX=/usr DESTDIR=/tmp/stage   # staged, for packaging
```

`make check` runs `bash -n` or `sh -n` on every script.

## Packages

* Debian: `devjam-tools` in the apt repository
  <https://dev-jam.github.io/debian/>. Its packaging lives in
  <https://github.com/dev-jam/debian-devjam-sources/tree/main/devjam-tools>.

## License

GPL-3.0-or-later, see [LICENSE](LICENSE).
