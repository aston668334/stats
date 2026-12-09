# stats

Mirror of the macOS installer of [Stats](https://github.com/exelban/stats) by exelban.
Stats is a system monitor in the macOS menu bar.

Stats is licensed under the MIT License. See `LICENSE-stats.txt`.

| Version | File | Image tag | SHA-256 |
|---|---|---|---|
| v3.1.3 | `v3.1.3/Stats.dmg` | `v3.1.3` | `d281e65442b73df7fede2a23e9e181ac13a24e10f75063ebc7d02363b2ca4658` |

The upstream release publishes no file hashes.
The hash above comes from a download of the official release.
The build workflow downloads the file again and checks it against `v3.1.3/SHA256SUMS`.

The file is smaller than 100 MB, so git stores it whole. It needs no merge step.

## Way 1: git pull

```sh
git clone https://github.com/aston668334/stats.git   # or: git pull
cd stats/v3.1.3
shasum -a 256 -c SHA256SUMS
open Stats.dmg
```

## Way 2: docker pull

The image holds only `Stats.dmg`. It needs no login.

```sh
docker pull ghcr.io/aston668334/stats:v3.1.3
id=$(docker create ghcr.io/aston668334/stats:v3.1.3 x)
docker cp "$id":/Stats.dmg .
docker rm "$id"
shasum -a 256 Stats.dmg
```

## Way 3: Release

Download `Stats.dmg` from the Releases page.

## New version

1. Add a new folder with the file and its `SHA256SUMS`.
2. Run the **Build installer image** workflow with the new tag.
