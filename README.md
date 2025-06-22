# busted-tl

Add Teal capabilities to Busted 🧙

## Usage

First busted-tl needs to be installed. The most easy way to install is to use
Luarocks:

```sh
luarocks install busted-tl
```

(Note: `busted-tl` depends on `busted`, so it will automatically be installed by
Luarocks if it is missing)

Now, when running `busted` to allow the Teal loaders it must be specified with
the `--loaders` flag:

```sh
busted --loaders=teal
```

When managing a project with Luarocks, it's easy to configure `busted-tl`:

```lua
test_dependencies = {
   "busted-tl",
}

test = {
   type = "busted",
   flags = {
      "--loaders=teal",
   },
}
```

## Development

The provided devcontainer automatically installs the dependencies and sets up
the environment for development at startup.

To get started:

1. Install the rock with:

```sh
luarocks --local install busted-tl-dev-1.rockspec
```

2. Then run the tests with:

```sh
luarocks --local test
```

## Release

The version name should be `vMAJOR.MINOR.PATCH`, e.g. `v1.2.3`. Only the
generated rockspec filename skip the `v` prefix, e.g. `busted-tl-1.2.3-1.rockspec`.

```sh
git tag v$VERSION
git push origin v$VERSION
luarocks new_version --tag v$VERSION
luarocks upload busted-tl-$VERSION-1.rockspec
```
