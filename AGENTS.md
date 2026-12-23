# Repository Guidelines

This is the shared Homebrew tap for the netspeedy tools (`netspeedy/tap`). Each
tool has one formula in `Formula/<tool>.rb`. Don't create a per-tool tap again:
Homebrew shows a third-party formula as `owner/tap/formula`, which is why they
were merged into this one.

## Formulae

- Each tool's Publish Homebrew Formula workflow writes only its own formula
  here, on stable tags, as `netspeedy[bot]` (cctx's as `netspeedybot` until it
  moves to the netspeedy App), with a token limited to this repository. It
  commits through GitHub's
  `createCommitOnBranch` (the tool's `github-commit.sh`), so GitHub signs it, and
  rebases and retries when another tool's formula landed first. Release
  candidates never update a formula.
- joflux and cctx write their whole formula, so change those in the tool's own
  repository. s3ctl and s3mirror only update the version, URLs and checksums,
  so the rest of those two formulae is edited here.
- When a formula joins the tap, add its row to the README's formula table (the
  description matches the formula's `desc`) and the tool to `TOOLS` in the
  banner generator, with its mark copied from that tool's own banner.
- Nobody commits as `netspeedy[bot]` or `netspeedybot` by hand.

## Banner and social card

- `.github/scripts/build_readme_hero.py` writes `assets/homebrew-tap-readme-hero.svg`
  and `assets/homebrew-tap-social-card.png`. Change the script, not the
  generated files, and rebuild with `uv run .github/scripts/build_readme_hero.py`
  (it needs `uv` and Chrome or Chromium; set `CHROME` if it isn't found). A
  rebuild with unchanged copy is byte-identical.
- If the headline's words change, measure them again with
  `uv run .github/scripts/measure_headline.py` and update `ADVANCE`.
- GitHub has no API for the social preview, so the owner uploads the card under
  Settings, General, Social preview.

## README

The README is for people installing the tools: what the tap is, how to install,
try, upgrade and remove, moving from the old per-tool taps, the formula table,
where to report problems, and the licence. Keep maintenance and release steps
here, not in the README.

## Commits

Conventional Commit subjects (`docs:`, `chore:` and so on) with a short body.
This repository has no workflows of its own.
