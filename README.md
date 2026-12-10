# DeviceFarmer Homebrew tap

## Contents

- [About](#about)
- [Project structure](#project-structure)
- [Stack and tools](#stack-and-tools)
- [Install stc](#install-stc)
- [Update the stc formula](#update-the-stc-formula)
- [License](#license)

## About

This tap distributes DeviceFarmer tools to macOS users through Homebrew. Its `stc` formula installs the command-line client for signing in to STF and connecting local ADB to Android devices on an STF farm. [DeviceFarmer stc](https://github.com/DeviceFarmer/stc)

The formula installs the published [npm package](https://www.npmjs.com/package/@devicefarmer/stc). A template and an update script generate it for each release.

## Project structure

```text
.
├── .github/                 # CI (brew test-bot on macOS) and Dependabot for actions
├── Formula/                 # Formulae, generated from the templates in script/
│   └── stc.rb
├── script/                  # Tools for preparing formula updates
│   ├── stc.rb.in              # Defines how Homebrew installs and tests the compiled CLI
│   └── update-stc-formula     # Fetches a release and generates its checksummed formula
├── LICENSE                  # Apache License 2.0
├── NOTICE                   # Attribution for this repository
└── README.md                # Installation and release maintenance instructions
```

The update script regenerates `Formula/stc.rb` from a published release.

## Stack and tools

| Tool | Purpose |
| --- | --- |
| [Homebrew](https://brew.sh) and Ruby | Define, install, and test the formula on macOS. |
| Node.js and npm | Install the published CLI and run its compiled JavaScript. Homebrew supplies the `node` dependency. |
| Bash, `curl`, `tar`, and `shasum` | Fetch the official npm tarball, check that it contains the CLI, and compute its SHA-256. |

## Install stc

Install `stc` on macOS and check the installed version.

```sh
brew install devicefarmer/tap/stc
stc --version
```

If `brew list --formula --full-name` shows `stc` from another tap, remove its
installed versions before installing from `devicefarmer/tap`. For the preview
tap, run the following command and then retry the installation above. For
another tap, substitute its full formula name.

```sh
HOMEBREW_NO_AUTOREMOVE=1 brew uninstall --force --formula mdub1na/stc/stc
```

Install Android SDK Platform-Tools separately for remote ADB. Run `stc auth login --server URL` with your farm URL to sign in. The CLI stores the access token in macOS Keychain. [CLI usage guide](https://github.com/DeviceFarmer/stc#readme)

## Update the stc formula

After a new `@devicefarmer/stc` version is published, run the update script from the tap checkout. Replace `RELEASE_VERSION` with the published `MAJOR.MINOR.PATCH` version, without a `v` prefix.

```sh
./script/update-stc-formula RELEASE_VERSION
```

Review the URL and SHA-256 in `Formula/stc.rb`. If needed, add the tap locally
with `brew tap devicefarmer/tap`. To verify the formula on macOS, copy it
to `Formula/` in the checkout reported by `brew --repository devicefarmer/tap`,
then run the install and test commands.

```sh
brew install --build-from-source devicefarmer/tap/stc &&
  brew test devicefarmer/tap/stc
```

If an earlier version from this tap is installed, run
`brew upgrade --build-from-source devicefarmer/tap/stc` before running the
formula test. To retest formula changes for the same npm version, rebuild the
installed keg and run its test.

```sh
brew reinstall --build-from-source devicefarmer/tap/stc &&
  brew test devicefarmer/tap/stc
```

The formula test checks `stc --version` against the release version and exercises help for `auth login` and `adb list`. Include the generated formula in a pull request to this tap. CI runs `brew test-bot` on it, which checks style and audit and installs and tests the formula.

## License

[Apache License 2.0](LICENSE). See also [NOTICE](NOTICE).
