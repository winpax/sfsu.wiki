# SFSU Documentation

## Introduction

SFSU, or **S**tupid **F**ast **S**coop **U**tilities, is a collection of functions, that replace the slowest parts of the [Scoop](https://scoop.sh) Windows package manager

## Getting Started

### Installation

The easiest, and recommended way to install SFSU is to use the [Scoop](https://scoop.sh) package manager, like so:

```powershell
scoop bucket add extras
# Or, for all the cool stuff I have in my personal bucket as well
scoop bucket add juliette https://github.com/jewlexx/personal-scoop.git

scoop install sfsu
```

This will download the latest release, check hashes and what not

Otherwise, you may download the latest release from the [Github releases page](https://github.com/jewlexx/sfsu/releases/latest), and do all the checking yourself

All releases are also on [VirusTotal](https://www.virustotal.com/), for you to check the hashes

## Commands

### Search

Search for a package

Takes one argument, which is a regular expression to search for.

This can be just a package name, or a more complex expression

For example, the query `google` will return `googlechrome`,
but the query `g*gle` will return `googlechrome` and `megaglest`

You may have noticed that the queries are not exclusive, and the search `googlechrome` may return `fakegooglechrome` as well.
This can be fixed by putting a `^` at the start of the search, and a `$` at the end.

> ⚠️ NOTE: The above is untrue at the moment, this will be fixed ASAP. Issue: [#165](https://github.com/jewlexx/sfsu/issues/165)

#### Arguments

- `-C/--case-sensitive`

  Whether or not the search should be case-sensitive

- `-b/--bucket <NAME>`

  The name of the bucket to exclusively search in

- `-I/--installed <NAME>`

  Search only installed packages. Works similarly to running `sfsu list | grep <NAME>`

### List

List all installed packages

#### Arguments

- `<NAME>`

> DEPRECATED: Use `sfsu search <NAME>` instead

### Hook

Generate shell hooks

Prints the hook for the supplied shell, allowing one to use `sfsu` instead of `scoop` for its supported commands

#### Arguments

- `-D/--disable`

  A comma seperated list of commands to disable.
  Could be, for example, one could supply `search`, and the `search` command would not work with the hooks and would thus just call the regular `scoop search` command

- `-s/--shell`

  The shell the supply hooks for. Defaults to `powershell`.

  Possible values are: `powershell`, `bash`, `zsh`, `nu`

### Unused Buckets

Find buckets that do not have any installed packages

Will print a list of buckets, of which all of the packages are not installed

### Describe

Provides information about a particular `scoop` package, installed or not

Acts pretty similar to `scoop info`, but lists every matching package in every bucket, in a more compact, non-powershell format, and slightly less verbose

#### Arguments

- `<PACKAGE>`

The package to describe

Note that unlike `sfsu search`, this does not take a regex, and rather matches the exact package name

- `-b/--bucket <NAME>`

  The name of the bucket to exclusively search in
