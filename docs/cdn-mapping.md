---
layout: page
title: CDN Mapping
description: Local CDN folder structure, URL generation, versioning, and validation rules.
permalink: /docs/cdn-mapping/
---
## URL Mapping
Local files use this structure: <code>/cdn/{slug}/{version}/{file}</code>.
The public URL is <code>https://cdn.itisuniqueofficial.com</code> plus that local path.
## Example
<code>/cdn/fontawesome/6.5.2/css/all.min.css</code> becomes <code>https://cdn.itisuniqueofficial.com/cdn/fontawesome/6.5.2/css/all.min.css</code>.
## Broken URL Prevention
Every path in <code>_data/cdns.yml</code> must exist in the repository. The validation script checks this automatically.
