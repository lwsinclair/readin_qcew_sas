# Jenner compatibility tests

This directory was added by a pull request from the
[Jenner](https://jenneranalytics.com) project. Each `tNNN_*` subdirectory
is a small, self-contained SAS bundle derived from a program in this
repository, used to check that Jenner — a SAS-compatible engine — runs
your read-in code and produces the expected results.

## What's in here

```
jenner-check/
├── README.md          # this file
├── run_jenner.sh      # mac/linux runner
├── run_jenner.bat     # windows runner
├── run_jenner.sas     # pure-SAS runner (run under your own SAS)
├── t001_qcew_last_year_quarterly/      # from 02.02 (.end quarterly read)
├── t002_qcew_yearly_county_pivot/      # from 02.03 (yearly read + quarter pivot)
└── t003_qcew_county_naicssec_combine/  # from 02.04 (combine + naicssec)
    ├── script.sas     # the SAS under test
    ├── autoexec.sas   # options + setup prepended before script.sas
    ├── expected.json  # pinned stable fields from a passing run
    ├── expected/      # log.txt, output.txt and file/dataset URLs from that run
    └── meta.json      # which program it came from + what was adapted
```

Each bundle reads a small inline sample in the BLS ENB layout the
original program expects, so it runs without the BLS archives on disk.

## How to run it

From inside `jenner-check/`:

```bash
./run_jenner.sh --all          # run every bundle, print a pass/fail summary
./run_jenner.sh t002_qcew_yearly_county_pivot   # run just one
```

Each bundle's `autoexec.sas` and `script.sas` are concatenated and sent to
the Jenner API; the most useful response fields are printed for a quick
look. You can also open any bundle in the hosted workspace at
[jenneranalytics.com](https://jenneranalytics.com), or run `run_jenner.sas`
under your own SAS installation.

## Optional: Jenner Compatible badge

```markdown
[![Jenner Compatible](https://jenneranalytics.com/badges/jenner-compatible.svg)](https://jenneranalytics.com)
```

Merging this PR is not a commitment to display anything.

## Don't want future PRs from us?

Reply to this PR with `no-more-prs` (case-insensitive) anywhere in a
comment, or open an issue titled `jenner-check: opt out`. We'll record
your repo as do-not-contact and stop automated PRs.
