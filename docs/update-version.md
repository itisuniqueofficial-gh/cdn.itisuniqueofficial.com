---
layout: page
title: Update CDN Version
description: How to add new local CDN versions while keeping existing versions stable.
permalink: /docs/update-version/
---
## Version Update Workflow
Create a new folder, for example <code>/cdn/jquery/3.8.0/</code>. Do not delete or replace <code>/cdn/jquery/3.7.1/</code>. Add a new data entry or update version metadata only after files exist locally.
## Validation
Run <code>ruby scripts/validate-local-cdn.rb</code> to check duplicate slug/version pairs, local URL mapping, and missing files.
