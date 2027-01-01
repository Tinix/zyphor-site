# zyphor-site

Source of [zyphor-lang.org](https://zyphor-lang.org), the website of the Zyphor programming language.

Built with [Zine](https://zine-ssg.io), a static site generator written in [Zig](https://ziglang.org).

## Requirements

- [mise](https://mise.jdx.dev)
- Zig 0.17.1

Zine is pinned as a Zig dependency in `build.zig.zon`, so there is nothing else to install. The first build downloads and compiles it.

## Setup

Install Zig with mise:

    mise use zig@0.17.1

Check the version:

    zig version

## Development

Start the local server with drafts enabled:

    zig build serve -Ddrafts

Then open http://localhost:1990 (Spanish version at /es/).

## Build

    zig build

The site is generated in `zig-out/`.

## Deploy

Every push to `main` is built and published to GitHub Pages by the workflow in `.github/workflows/pages.yml`.

## License

BSD 3-Clause. See [LICENSE](LICENSE).

The Zig logo in `assets/zig-mark.svg` is by the Zig Software Foundation, licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).

Created by Daniel Tinivella.
