# Ariella Gladstein's Academic Website

This site is built with HugoBlox Academic CV. Content is maintained as Markdown,
YAML, and static assets in this repository.

## Development requirements

- macOS
- mise 2026.12.16
- Hugo Extended 0.162.1
- Node.js 22.24.0
- pnpm 10.14.0
- Go 1.19 or newer for the Hugo module requirements (`go.mod`); Netlify pins
  Go 1.21.5

The project pins Node in `mise.toml` and `mise.lock`, pnpm in `package.json`,
Hugo modules in `go.mod`, and Hugo Extended in
[`scripts/install-hugo-extended.sh`](./scripts/install-hugo-extended.sh).
The Hugo installer verifies the official release archive's SHA-256 before
installing it under the ignored `.tools/` directory.

## Initial setup

Install mise 2026.12.16 if it is not already available. This command is for
Apple Silicon; see the [official mise installation instructions](https://mise.jdx.dev/getting-started.html)
for other platforms:

```sh
curl -fsSL https://mise.run | MISE_VERSION=v2026.12.16 MISE_INSTALL_ARCH=arm64 MISE_INSTALL_PATH="$HOME/.local/bin/mise" sh
```

From the project root, install the pinned tools and dependencies:

```sh
~/.local/bin/mise trust
~/.local/bin/mise install --locked
mkdir -p .tools/bin
~/.local/bin/mise exec -- corepack enable --install-directory .tools/bin
./scripts/install-hugo-extended.sh
~/.local/bin/mise exec -- pnpm install --frozen-lockfile
```

mise and Corepack keep Node and pnpm project-scoped; Hugo Extended is also
installed locally. No global Hugo, Node.js, or pnpm installation is required.

## Build and preview

Run the local development server:

```sh
~/.local/bin/mise exec -- pnpm run dev
```

Open <http://localhost:1313/>. Stop the server with Ctrl+C.

Build the production site and its Pagefind search index:

```sh
~/.local/bin/mise exec -- pnpm run build
```

The generated site is written to `public/` (ignored by Git).

## Updating content

- Edit `content/_index.md` to change homepage sections, biography text, and Press
  items.
- Edit `data/authors/me.yaml` for the profile, experience, skills, and education
  details.
- Edit Markdown under `content/publications/`, `content/events/`,
  `content/activities/`, and `content/dogs/` for those pages and collections.
- Keep page-specific images and citation files beside their page's `index.md`.
  Put URL-stable downloads and legacy-path assets under `static/`.
- Add old paths to a page's `aliases` front matter when a URL changes.

Do not edit generated files in `public/`.

## Deploying with Netlify

Connect this repository to a Netlify site and select the production branch.
Netlify reads the build command, Hugo/Go/Node versions, and publish directory
from [`netlify.toml`](./netlify.toml). Production builds publish `public/`;
Netlify also uses that configuration for branch and deploy-preview builds.
With automatic deploys enabled, pushes to the configured production branch
trigger production deployments. Set the site's custom domain in Netlify if
needed.

Run the local production build before pushing content changes. No Netlify
credentials or deployment command are needed for local builds.
