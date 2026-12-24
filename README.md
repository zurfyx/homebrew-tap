# Homebrew tap

Homebrew packages maintained by Gerard Rovira.

[agentbox](https://github.com/zurfyx/agentbox) runs personal Claude Code and Codex sessions in a pinned container
runtime:

```sh
brew install zurfyx/tap/agentbox
```

[minitart](https://github.com/zurfyx/minitart) runs GitHub Actions jobs on your own Mac, each in a fresh Tart VM:

```sh
brew install zurfyx/tap/minitart
```

minitart-app is minitart's menu bar app. This installs both:

```sh
brew install zurfyx/tap/minitart zurfyx/tap/minitart-app
```

## Changes

Do not edit the files in `Formula/` and `Casks/` here. Each is generated from a template in its project's repository:
the project's release workflow fills in the version and checksum, and proposes the update as a pull request. It merges
only after this tap's required CI succeeds. The CI runs each install command above on a clean Mac, then installs and
tests every package.
