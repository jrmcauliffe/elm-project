# my-elm-app

Template for Elm web apps: elm-tooling for the toolchain, elm-watch for development, elm-test-rs for tests, and a GitHub Actions workflow that tests and deploys to S3 + CloudFront.

## Setup

Requires Node.js (CI uses 24).

```sh
npm install
```

The `postinstall` script runs `elm-tooling install`, which installs the versions of `elm`, `elm-format` and `elm-test-rs` pinned in `elm-tooling.json` into `node_modules/.bin`.

## Development

```sh
npx elm-watch hot
```

This recompiles `src/Main.elm` to `build/main.js` on change and hot-reloads it in the browser. elm-watch does not serve files, so serve the project root with any static server and open `index.html`, e.g.:

```sh
python3 -m http.server 8000
# http://localhost:8000
```

`npx elm-watch make` does a one-off build.

## Tests and formatting

```sh
npx elm-test-rs tests/*
npx elm-format --validate src tests   # check
npx elm-format --yes src tests        # fix
```

## Layout

- `src/Main.elm` – application entry point (placeholder `Browser.sandbox`)
- `src/Example.elm` – placeholder module
- `tests/ExampleTest.elm` – placeholder test
- `index.html` – loads `build/main.js` and mounts `Elm.Main` on `#elm-app`
- `elm-watch.json` – dev build target; its `output` must match the `<script src>` in `index.html`

## Starting a new project from this template

1. Replace `my-elm-app` with the project name in:
   - `.github/workflows/default.yml` (`env.APP_NAME`)
   - `elm-watch.json` (target name)
   - `package-lock.json` (`name`)
   - this README
2. Replace the placeholder code in `src/` and `tests/`.
3. Adjust dependencies in `elm.json` with `npx elm install <package>`. The template includes `mdgriffith/elm-ui`, `elm/random` and `elm/svg`.

## CI / deploy

`.github/workflows/default.yml` runs on pushes to `main` and on manual dispatch:

1. **test** – installs tools and runs `elm-test-rs`; results go to the job summary.
2. **deploy** – runs after `test` passes, in the `prod` environment: builds with `elm make --optimize`, uploads `index.html` and `build/main.js` to S3, and invalidates the CloudFront cache. Skipped (the run still passes) while the `S3_BUCKET` repository variable is unset, so the template itself deploys nothing.

Deploy prerequisites in the GitHub repository:

- An environment named `prod`.
- Repository variables (Settings → Secrets and variables → Actions → Variables; not `prod` environment variables, because the deploy job's `if` is evaluated before the environment applies):
  - `AWS_ACCOUNT_ID`
  - `AWS_REGION`
  - `S3_BUCKET` – bucket name, without `s3://`
  - `S3_BUCKET_PATH` – key prefix; starts and ends with `/` (use `/` for the bucket root)
  - `CLOUDFRONT_DISTRIBUTION_ID`
- An IAM role named `github-actions-<APP_NAME>-prod-deploy` that trusts GitHub's OIDC provider for this repository and can write to the bucket and create CloudFront invalidations.
