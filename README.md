# CIDemo

> **Note:** This is a practice/demo project. It exists to experiment with CI for iOS and is not a production app.

A minimal SwiftUI iOS app used to try out continuous integration with **GitHub Actions** and **fastlane**.

## What's here

- `CIDemo/`: a basic SwiftUI app
- `CIDemoTests/`: unit tests
- `CIDemoUITests/`: UI and launch tests
- `fastlane/`: test lanes (`Fastfile`) and shared `scan` settings (`Scanfile`)
- `.github/workflows/pullRequest.yml`: the CI workflow

## CI

The workflow runs on a macOS runner with an iOS Simulator (iPhone 17):

- **Pull requests and pushes** to `main` / `develop` run the unit tests.
- **Manual runs** (Actions tab → *Run workflow*) let you choose `unit`, `ui`, or `all`.
- Test results and screenshots are uploaded as build artifacts.

## Running tests locally

Requirements: Xcode 26.1 or newer (CI uses the version in `.xcode-version`), Ruby (version in `.ruby-version`), Bundler, and optionally `xcbeautify` (`brew install xcbeautify`).

```sh
bundle install
bundle exec fastlane ios unit_tests   # unit tests only
bundle exec fastlane ios ui_tests     # UI + launch tests
bundle exec fastlane ios tests        # everything
```
