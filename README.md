# hello-windows

Northern lights in a window, written in Rust. It is a small, complete project
to try a Windows build on.

![Green, blue and violet curtains of light over a starry sky](sky.png)

Press **Use this template** on GitHub to get a copy of your own.

## Run it

With [Rust](https://rustup.rs) installed, on Windows or macOS:

```console
$ cargo run --release
```

Esc closes the window.

## Build it with nova-nix

On Windows, with [nova-nix](https://github.com/Novavero-AI/nova-nix) 0.24 or
later and no Rust installed:

```powershell
nova-nix build .
.\result\bin\hello-windows.exe
```

`default.nix` is the recipe, which `nova-nix init` wrote.
[Build a Rust program on Windows](https://novavero.ai/docs/nova-pkgs/guides/rust-on-windows)
says what is in it. `nova-nix bundle .` makes a folder that runs on a PC without
nova-nix, which GitHub does on every push to `main` and every pull request.
