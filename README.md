# DeviceFarmer Homebrew tap

[Homebrew](https://brew.sh) formulae for DeviceFarmer tools.

> **Status:** no formulae yet. The first one will be for
> [`stc`](https://github.com/DeviceFarmer/stc), after its first release on npm.

## Usage

Once the formula is here:

```sh
brew install devicefarmer/tap/stc
```

Formulae live in `Formula/`.

## Updating stc

After [`@devicefarmer/stc`](https://www.npmjs.com/package/@devicefarmer/stc) is published, generate the formula for that release and review the resulting `Formula/stc.rb` in a pull request.

```sh
./script/update-stc-formula RELEASE_VERSION
```

Use the version from the npm release, without a `v` prefix. The script downloads the official npm tarball and records its SHA-256. The formula installs the compiled CLI on macOS, where `stc auth login` stores the token in Keychain. Install Android SDK Platform-Tools separately for remote ADB.

## License

[Apache License 2.0](LICENSE). See also [NOTICE](NOTICE).
