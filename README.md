# homebrew-tap

Homebrew formulae for umpio.

| formula | what it is |
| --- | --- |
| `umpio` | dev sandboxes that contain supply-chain attacks ([umpio/umpio](https://github.com/umpio/umpio)); macOS and Linux |

```sh
brew install umpio/tap/umpio
```

Installing by full name trusts that formula only, not the whole tap; `brew upgrade` keeps it
current. Each formula is written by its project's release workflow, so changes belong there
([umpio's template](https://github.com/umpio/umpio/tree/main/packaging/homebrew)).

## From luoto

luoto is now umpio, and this tap was `eetu/tap`. Homebrew follows the move but carries no
trust across it, so trust the new formula once, then upgrade:

```sh
brew trust --formula umpio/tap/umpio
brew upgrade
```

`brew upgrade` moves the luoto install to umpio, and the first `umpio` command moves luoto's
settings and envs.
