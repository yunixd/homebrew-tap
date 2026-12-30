# homebrew-tap

My Homebrew formulae and casks.

| Name | Description |
|---|---|
| [camera-manager](#camera-manager) | Looks after a Canon EOS camera over USB |

## camera-manager

A macOS app for looking after a Canon EOS camera over USB. Homebrew builds it on
your Mac. See the [project page](https://github.com/yunixd/camera-manager) for
details.

```sh
brew install yunixd/tap/camera-manager
```

After installing, run this once to add the app to Applications:

```sh
ln -sfn "$(brew --prefix)/opt/camera-manager/Camera Manager.app" /Applications/
```
