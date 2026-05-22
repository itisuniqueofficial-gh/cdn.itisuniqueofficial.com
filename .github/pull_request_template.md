## Summary

Describe the change and why it is needed.

## Checklist

- [ ] CDN files are stored under `/cdn/{slug}/{version}/`
- [ ] Old versions were not overwritten or removed
- [ ] `_data/cdns.yml` is updated
- [ ] `_data/versions.yml` is updated
- [ ] License, status, fallback note, tags, and usage snippets are included
- [ ] `ruby scripts/validate-local-cdn.rb` passes
- [ ] `jekyll build` passes
