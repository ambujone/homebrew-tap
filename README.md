# ambujone/tap

Homebrew formulae for [frugl](https://github.com/ambujone/frugl).

Install frugl (macOS on Apple silicon, Linux x86_64):

```
brew install ambujone/tap/frugl
```

Update it later:

```
brew upgrade frugl
```

## Updating frugl

Change the `url` and `sha256` lines in `Formula/frugl.rb` and delete the
`bottle do` block in the same commit. The bottles workflow then builds
bottles for the new version and writes a new bottle block. Without a
bottle, Homebrew refuses to install frugl on a Mac whose Xcode or Command
Line Tools are older than macOS.
