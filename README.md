# Lab website

A Jekyll site using the [al-folio](https://github.com/alshedivat/al-folio) theme (v1.2). Pushing to `main` publishes it once the repository is public and Settings > Pages > Source is set to GitHub Actions.

## Preview on your computer

With [Docker Desktop](https://www.docker.com/products/docker-desktop/) running, from this folder:

```bash
docker compose up        # then open http://localhost:8080
```

Saved changes appear after a refresh. Restart it after editing `_config.yml`; run `docker compose build` after editing `Gemfile`. Press Ctrl+C to stop.

Without Docker, use Ruby 3.3: `bundle install`, then `bundle exec jekyll serve`, and open http://localhost:4000.

## Add or change content

| To do this | Edit |
| --- | --- |
| Add a paper | Paste its BibTeX into `_bibliography/papers.bib`. Optional fields are listed at the top of that file. |
| Add a paper's PDF | Put it in `assets/pdf/` and set `pdf = {file-name.pdf}` on the entry. |
| Show a paper on the Research page | Set `area = {iot}`, `{privacy}`, or `{tools}` on the entry. |
| Add a person | `_data/team.yml`; photos go in `assets/img/team/`. To bold their name in papers, also add it to `scholar` in `_config.yml`. |
| Add news | Copy a file in `_news/`, then change the date and the text. |
| Change the home page | `_pages/home.md`, which also has an optional notice box and group photo. |
| Add a research area | `_pages/research.md`: copy a section and use a new `area` name. |
| Add a page | Copy a file in `_pages/`. `nav: true` puts it in the menu. |
| Change colors | The block at the top of `_sass/_lab.scss`. |

Do not list papers that are under double-blind review.

## Rename the lab or change the address

1. In `_config.yml`, change `title`, `last_name`, and `url`.
2. On GitHub, an owner renames the organization, then renames this repository to `<new-org-name>.github.io`.

The old `github.io` address does not redirect. For your own domain, set it in the repository's Settings > Pages and update `url`.

## Update the theme

The site replaces three theme files: `_includes/header.liquid`, `_includes/footer.liquid`, and `assets/css/main.scss`. After changing the versions in `Gemfile`, run `docker compose build`, then check whether the theme changed any of them:

```bash
docker compose run --rm site bundle exec al-folio upgrade overrides audit
```
