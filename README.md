# Ejectamundo Homebrew Tap

Homebrew formula for [Ejectamundo](https://github.com/ejectamundo/ejectamundo), a menu bar eject button that only appears when something is ejectable.

```bash
brew tap ejectamundo/tap
brew trust ejectamundo/tap
brew install ejectamundo
brew services start ejectamundo
```

## Updating the formula for a new release

After the Ejectamundo release workflow creates a new `vX.Y.Z` release:

1. In `Formula/ejectamundo.rb`, change the version in `url` to the new tag.
2. Update `sha256` to the new tarball's checksum:

   ```bash
   curl -sL https://github.com/ejectamundo/ejectamundo/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
   ```

3. Commit and push.
