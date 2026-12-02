<p align="center">
  <img src="assets/homebrew-tap-readme-hero.svg" width="960" alt="homebrew-tap - one tap for every netspeedy tool. Homebrew formulae for s3ctl, s3mirror, zquota, joflux, drydock and cctx, each installed with brew install.">
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-2EA043?style=flat-square" alt="License"></a>
  <a href="https://github.com/netspeedy/homebrew-tap"><img src="https://img.shields.io/badge/Homebrew-tap-FBB040?style=flat-square&logo=homebrew&logoColor=black" alt="Homebrew tap"></a>
  <a href="https://github.com/netspeedy"><img src="https://img.shields.io/badge/source-netspeedy-00897B?style=flat-square" alt="Source"></a>
  <a href="https://buymeacoffee.com/soakes"><img src="https://img.shields.io/badge/Buy%20Me%20a%20Coffee-support-FFDD00?style=flat-square&logo=buymeacoffee&logoColor=000000" alt="Buy Me a Coffee"></a>
</p>

---

This is the Homebrew tap for the netspeedy command-line tools: one tap, with a formula for each tool, so every one of them installs the same way.

## Install

Install any of the formulae below by its full name, and Homebrew adds the tap the first time:

```bash
brew install netspeedy/tap/zquota
```

After that, `brew install <formula>` is enough for the others.

> On recent Homebrew, new third-party taps require explicit trust. If installation is refused, run `brew trust netspeedy/tap` once, then install again.

## Try it

```bash
brew install netspeedy/tap/zquota
zquota --version
```

```text
zquota 0.1.4
```

Each tool's README covers what to do next.

## Upgrade or remove

```bash
brew upgrade zquota
brew uninstall zquota
brew untap netspeedy/tap
```

`brew untap` removes the tap and every formula in it, so leave it out while you're still using any of them.

## Moving from the old taps

Each tool used to have its own tap, such as `netspeedy/s3ctl`. Those repositories are gone, so a Mac that still has one gets errors from `brew update` and no more upgrades. Move it across by reinstalling from this tap, with the tool's name in place of `s3ctl`:

```bash
brew uninstall s3ctl
brew untap netspeedy/s3ctl
brew install netspeedy/tap/s3ctl
```

## Available formulae

| Formula | Description | Source |
|---|---|---|
| [`s3ctl`](Formula/s3ctl.rb) | S3-compatible bucket provisioning and scoped credential automation | [netspeedy/s3ctl](https://github.com/netspeedy/s3ctl) |
| [`s3mirror`](Formula/s3mirror.rb) | Mirror buckets and objects between S3-compatible endpoints | [netspeedy/s3mirror](https://github.com/netspeedy/s3mirror) |
| [`zquota`](Formula/zquota.rb) | Z.ai quota monitor with terminal and JSON output | [netspeedy/zquota](https://github.com/netspeedy/zquota) |
| [`joflux`](Formula/joflux.rb) | Bulk migration workflow for moving GitHub organizations to Forgejo or Codeberg | [netspeedy/joflux](https://github.com/netspeedy/joflux) |
| [`drydock`](Formula/drydock.rb) | Prunes unused Docker images, build cache and volumes on a schedule | [netspeedy/drydock](https://github.com/netspeedy/drydock) |
| [`cctx`](Formula/cctx.rb) | Switch Claude Code between profiles, one terminal at a time | [netspeedy/cctx](https://github.com/netspeedy/cctx) |

## About this tap

Each tool's release workflow updates its own file in `Formula/` for every stable release; release candidates aren't published here. zquota, joflux, drydock and cctx write their whole formula, so change those in the tool's repository. s3ctl and s3mirror only update the version, URLs and checksums, so the rest of those two formulae is edited here. Please open issues in the tool's own repository.

The banner at the top of this page and the repository's social preview image are generated. Edit the copy, layout or timing in `.github/scripts/build_readme_hero.py` and run it to rebuild `assets/homebrew-tap-readme-hero.svg` and `assets/homebrew-tap-social-card.png`; the card is uploaded by hand under Settings, since GitHub has no API for it. When a formula joins the tap, add the tool and its mark to `TOOLS` in that script. Run it with `uv run .github/scripts/build_readme_hero.py`, which installs the pinned fontTools it subsets the fonts with. The fonts come from assets.netspeedy.io, so the first run needs network access, and the card is rendered with headless Chrome or Chromium.

## License

Copyright © 2026 [Simon Oakes](https://github.com/soakes). Released under the [MIT License](LICENSE).

The formulae package unofficial community tools. They are not affiliated with, endorsed by, or sponsored by AWS, Amazon S3, OVHcloud or any other S3-compatible storage provider, Z.ai, GitHub, Forgejo, Codeberg, Docker or Apple.
