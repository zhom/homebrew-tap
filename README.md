# Homebrew tap for Banderole

[Banderole](https://github.com/zhom/banderole) makes one executable from a Node.js project. The executable contains the app, its dependencies and Node.js, so the people who run it do not need Node.js.

```sh
brew install zhom/tap/banderole
banderole bundle .
```

It installs the prebuilt executable of the release, on macOS and on Linux with glibc 2.28 or later, on x64 and arm64. Each release of Banderole updates the formula.
