# ambujone/tap

Homebrew formulae for [frugl](https://github.com/ambujone/frugl) and [promptjit](https://github.com/ambujone/promptjit).

Install frugl (macOS on Apple silicon, Linux x86_64 and arm64):

```
brew install ambujone/tap/frugl
```

Install promptjit (macOS, Linux):

```
brew install ambujone/tap/promptjit
```

Update them later:

```
brew upgrade frugl promptjit
```

## Updating a formula

Change its `url` and `sha256` lines and delete the
`bottle do` block in the same commit. The bottles workflow then builds
bottles for the new version and writes a new bottle block. Change one formula in each push. Without a
bottle Homebrew refuses to install it on a Mac whose Xcode or Command
Line Tools are older than macOS.
