# singh-lokendra/tap

```sh
brew install singh-lokendra/tap/secret
brew install singh-lokendra/tap/yt-clip
brew install singh-lokendra/tap/login-items
```

| Formula | What it is |
|---|---|
| [`secret`](Formula/secret.rb) | sops dotenv vault on a Secure Enclave key, with a Touch ID cache ([repo](https://github.com/singh-lokendra/secret)) |
| [`yt-clip`](Formula/yt-clip.rb) | Cut a clip out of a YouTube video or local file by start and end time, with yt-dlp + ffmpeg ([repo](https://github.com/singh-lokendra/yt-clip)) |
| [`login-items`](Formula/login-items.rb) | List, disable and enable macOS login items, LaunchAgents and LaunchDaemons ([repo](https://github.com/singh-lokendra/login-items)) |

## Releasing a formula

Tag the source repo (`vX.Y.Z`) and push the tag, then point `url` at the new tag's tarball, set
`sha256` to `curl -sL <url> | shasum -a 256`, and run:

```sh
brew audit --strict singh-lokendra/tap/secret
brew install --build-from-source singh-lokendra/tap/secret && brew test singh-lokendra/tap/secret
```

## License

This tap is GPL-3.0 (see [LICENSE](LICENSE)), and so is every formula it installs.
