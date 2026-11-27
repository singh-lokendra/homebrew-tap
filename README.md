# singh-lokendra/tap

```sh
brew install singh-lokendra/tap/secret
```

| Formula | What it is |
|---|---|
| [`secret`](Formula/secret.rb) | sops dotenv vault on a Secure Enclave key, with a Touch ID cache ([repo](https://github.com/singh-lokendra/secret)) |

## Releasing a formula

Tag the source repo (`vX.Y.Z`) and push the tag, then point `url` at the new tag's tarball, set
`sha256` to `curl -sL <url> | shasum -a 256`, and run:

```sh
brew audit --strict singh-lokendra/tap/secret
brew install --build-from-source singh-lokendra/tap/secret && brew test singh-lokendra/tap/secret
```
