# Updating Auto Instagram Reels Player

## Automatic updates

The launcher checks the repository version before starting. If a newer semantic version is available, the updater requires a checksum manifest bound to that exact version and a SHA-256 hash for every tracked file. Missing, incomplete or version-mismatched manifests refuse the update before the files are replaced. All downloaded scripts must match their hashes before replacement; an update failure during download or replacement restores the previous tracked files.

The existing version and manifest must not be republished to activate unattended updates while checksum consistency and publisher authentication are unresolved. See [the security roadmap](docs/IMPLEMENTATION-ROADMAP.md) and [issue #6](https://github.com/binesheb/auto-instagram-reels-player/issues/6).

## Manual update

From the Termux project directory:

```sh
git status
git pull --ff-only origin main
bash scripts/bootstrap.sh
python auto_reels_launcher.py
```

The bootstrap helper installs the declared Python/Git prerequisites for Termux, synchronizes the Python dependencies from `requirements.txt`, and compiles the tracked Python files before launch.

`git pull --ff-only` intentionally refuses to overwrite divergent local history. Resolve local changes first instead of forcing an update.

## If Git was not used for installation

Back up the current project directory first, then copy a fresh release or repository checkout into a new directory and run `bash scripts/bootstrap.sh`. Keep the previous directory until the new installation has started successfully.

## Rollback

The automatic updater stores backups under `~/insta_reels/backups/`. A manual rollback can also be performed with Git by checking out a known-good tag or commit.

## Update safety

Do not edit files that are managed by the automatic updater unless you intentionally maintain a fork. The safest path for custom changes is to keep them in Git and update only through reviewed commits.
