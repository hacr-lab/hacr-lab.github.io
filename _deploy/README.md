# HACR Lab mirror at MSU

The [archive workflow](../.github/workflows/msu-mirror.yml) builds the site on pushes to `main` and publishes `hacr-msu.tar.gz` as a GitHub release asset. The updater uses the [latest release download link](https://github.com/hacr-lab/hacr-lab.github.io/releases/latest/download/hacr-msu.tar.gz). Keep the latest release designation on a mirror release so that link continues to resolve. A public repository lets MSU download the archive without credentials. For a private repository, the updater needs an accessible HTTPS copy of the archive. Set `HACR_MIRROR_ARCHIVE_URL` to that URL.

## Install on MSU

1. After the workflow has published its first archive, copy `update-msu-mirror.sh` to a directory outside the web root on the host that can write to your MSU web directory. The host needs `curl`, `tar`, `rsync`, and outbound HTTPS access to the archive. If the course site's existing update job runs on a different host with access to the same web directory, it can run this updater there too.
2. Locate the web directory backing `https://www.cs.montana.edu/revelle/`. Create an empty `hacr` directory inside it, readable by the web server. The example below assumes that web directory is `$HOME/www`. Verify the path against the existing course setup. The updater manages the entire `hacr` directory and removes files that disappear from a build.
3. Run the updater once manually. Check the home page, a team profile, and stylesheet at `https://www.cs.montana.edu/revelle/hacr/`.

   ```sh
   sh "$HOME/bin/update-msu-mirror.sh" "$HOME/www/hacr"
   ```

4. If the host supports cron, add a job to check every 15 minutes. Substitute the actual script and web directory paths if they differ from the example.

   ```cron
   */15 * * * * /bin/sh "$HOME/bin/update-msu-mirror.sh" "$HOME/www/hacr"
   ```

The updater downloads and extracts the full archive before syncing. A failed download or invalid archive leaves the served files alone. During a sync, changed files are staged before replacement and stale files are removed afterward.

## Other MSU addresses

MSU can redirect `www.cs.montana.edu/hacr/` or `hacr.cs.montana.edu` to `/revelle/hacr/` and reuse the same deployment. To serve the site directly at either address, build with that address's Jekyll `url` and `baseurl` and configure the corresponding MSU web server mapping. Use `/hacr` for the school site path and an empty `baseurl` for the subdomain. The subdomain also needs DNS and HTTPS configuration from MSU.

## Build a local archive

From a clean checkout, install the Ruby dependencies with `bundle install`, then run:

```sh
sh _deploy/build-msu-archive.sh /tmp/hacr-msu.tar.gz
```
