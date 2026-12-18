# potato-video/tap

Homebrew formulas for [mvd](https://github.com/potato-video/mvd), a small
media server for your own movie and TV collection.

```bash
brew tap potato-video/tap
brew install potato-video/tap/mvd
mkdir -p ~/.config/mvd
mvd setup config > ~/.config/mvd/config.toml   # then set video_dir and your TMDB key
brew services start mvd
```

It builds mvd from source, with the website and uploads, like the release
builds. mvd's other optional parts are options:

```bash
brew tap potato-video/tap
brew install potato-video/tap/mvd --with-downloads --with-unpack --with-remux
```

Tap first: Homebrew checks the options before it fetches a tap it doesn't
have yet, so without it they're refused as invalid.

- `--with-downloads`: downloads through Transmission (`mvd torrent`, and on
  the Incoming page)
- `--with-unpack`: unpacking `.zip` and `.rar` archives on import
- `--with-remux`: repackaging MKVs as HLS for Safari, with ffmpeg
  (`brew install ffmpeg`)
- `--with-all`: all three, like `make PRESET=full`

`brew reinstall` with other options changes them; `brew upgrade` keeps them. Its log is `$(brew --prefix)/var/log/mvd.log`. `brew upgrade mvd`
updates it.

## A new release

In `Formula/mvd.rb`, change `url` to the new tag's tarball and `sha256` to
its checksum:

```bash
curl -fsSL https://github.com/potato-video/mvd/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
```

Then `brew audit --strict potato-video/tap/mvd` and
`brew install --build-from-source potato-video/tap/mvd` to check it.
