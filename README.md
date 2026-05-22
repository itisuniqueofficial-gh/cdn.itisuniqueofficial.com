# It Is Unique Official Local CDN Library

Jekyll-based local CDN directory for `https://cdn.itisuniqueofficial.com/`.

## Commands

```bash
ruby scripts/validate-local-cdn.rb
jekyll build
jekyll serve --host 127.0.0.1 --port 4000
```

## Add Libraries

Place files under `/cdn/{slug}/{version}/`, add metadata to `_data/cdns.yml`, then validate paths before deployment.

## GitHub Actions Idea

Run `ruby scripts/validate-local-cdn.rb` and `jekyll build` on every pull request to prevent duplicate entries and broken local CDN paths.
