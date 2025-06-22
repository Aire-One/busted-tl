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
