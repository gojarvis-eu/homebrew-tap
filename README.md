# Homebrew tap for the Jarvis command

`jarvis` is the command line of a [Jarvis](https://gojarvis.eu) server: it takes
a Jira ticket through your server's pipeline to a reviewed pull request. It is a
thin client. It talks only to the Jarvis server you sign in to; it runs no agent
and never touches git, GitHub or Jira itself.

```sh
brew install gojarvis-eu/tap/jarvis
brew upgrade gojarvis-eu/tap/jarvis      # later
jarvis --version
jarvis login https://your-jarvis-address   # approve in your browser
```

Homebrew brings Node. Each release is one small archive attached to a release of
this repository, pinned by its SHA-256 in the formula. More at
https://gojarvis.eu. MIT licensed.
