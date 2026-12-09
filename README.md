# unraid-icons

Icons for the containers on my Unraid server, in one public place so Unraid can download them.
Unraid's Docker tab fetches each template's `<Icon>` URL once and caches it on the flash drive,
but the server can't reach containers on `br0`, so an app can't serve its own icon to it.

Each template points at the raw PNG:

    https://raw.githubusercontent.com/sinjens/unraid-icons/main/png/<name>.png

| Icon | Container(s) |
|---|---|
| `extnet` | extnet |
| `biometrics` | biometrics |
| `ear` | ear |
| `discstate` | discstate |
| `claude-box` | claude-box |
| `teslog` | Teslog |
| `aigen-mirror` | aigen-mirror |
| `speaches` | speaches |
| `rant` | Rant-server, Rant-worker |
| `competitive-shooting` | competitive-shooting |
| `competitive-shooting-id` | competitive-shooting-id (sjogin's shield in the app's amber) |
| `pubg-matchstats` | PUBG-Matchstats |
| `sharing-is-caring` | sharing-is-caring (a heart with an upward share arrow — rose on the dark tile) |
| `sjogin`, `netlog`, `regnskap`, `imorg`, `aterm-relay` | the apps' own marks, copied as they are |

New icons follow the same look: a dark 64×64 tile with `rx="14"` and one line glyph in an accent
colour. `svg/` is the source; `png/` is 256 px, made with `tools/build.sh` (see the script).
After changing an icon, Unraid keeps the cached copy until the template's Icon URL changes, so
add `?v=2` to the URL, or delete `/boot/config/plugins/dockerMan/images/<container>-icon.png`.
