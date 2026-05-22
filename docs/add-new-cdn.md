---
layout: page
title: Add New CDN
description: How to add a new local CDN library without duplicating cards or breaking old URLs.
permalink: /docs/add-new-cdn/
---
## Steps
1. Download files from the official project source or a trusted package CDN.
2. Store them under <code>/cdn/{slug}/{version}/</code>.
3. Add one entry to <code>_data/cdns.yml</code> using the existing schema.
4. Add category, type, status, license, fallback note, and usage snippets.
5. Run <code>ruby scripts/validate-local-cdn.rb</code>.
6. Run <code>jekyll build</code>.
## Rules
Never overwrite old versions. Avoid duplicate slugs for the same version. Keep local URLs equal to <code>https://cdn.itisuniqueofficial.com</code> plus the file path.
