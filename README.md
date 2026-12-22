# Wedding

The website for Lisa and Alex's wedding: the story, the wedding details, the weekend schedule, travel tips, the
registry, and RSVPs.

Rails 8.1 on Ruby 4.0, with HAML views, Foundation 6.9 (SCSS compiled by Dart Sass, JavaScript through import maps)
and SQLite.

## Development

```sh
bin/setup        # installs gems, prepares the database, starts the server
bin/dev          # the server on http://localhost:3000, rebuilding the CSS as it changes
bin/rails test
bin/ci           # everything CI runs: RuboCop, Brakeman, bundler-audit, importmap audit, tests
```

## Configuration

Settings live in per-environment encrypted credentials, `config/credentials/<environment>.yml.enc`. Their keys
(`config/credentials/<environment>.key`) are git-ignored: keep all three in a password manager.

| Setting | What it is |
|---|---|
| `admin.username`, `admin.password` | HTTP basic auth for the RSVP results and the guest list import (`/invites/results`, `/invites/import`). Development and test use `admin` / `password`. |

Read or change them with `bin/rails credentials:edit --environment production` (likewise `development`, `test`).

## Guest list

Import invites at `/invites/import` from a CSV with the columns `name`, `email`, `invites`, and optionally
`spouse_name` and `spouse_email`. Guests look up their invite by email at `/invites`. RSVPs are at `/invites/results`.

## Deployment

The site runs on [Render](https://render.com)'s free plan as a Docker web service, described in `render.yaml`. A push to
`master` deploys once its CI checks pass.

- **Database:** SQLite inside the container. The free plan has no persistent disk, so the database starts empty on every
  deploy and restart (and after the service sleeps). Import the guest list again if it's needed.
- **Sleeping:** the free plan sleeps after 15 minutes without visitors; the first visit after that takes about a minute.
- **Secrets:** `RAILS_MASTER_KEY` on Render is the contents of `config/credentials/production.key`. CI's
  `RAILS_MASTER_KEY` secret (for Actions and Dependabot) is `config/credentials/test.key`.

To create the service: open `https://render.com/deploy?repo=https://github.com/avanrielly/wedding`, connect the
repository, and fill in `RAILS_MASTER_KEY`.
