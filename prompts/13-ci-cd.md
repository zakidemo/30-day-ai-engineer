# 🤖 Chapter 13: GitHub Actions CI/CD

```
Create GitHub Actions workflows for my PyTorch project:
1. ci.yml: lint (black, isort, flake8) + test (pytest, matrix 3.9/3.10/3.11,
   pip caching, coverage upload, skip slow/gpu)
2. docs.yml: build + deploy MkDocs to GitHub Pages on merge to main
3. release.yml: on tag v*.*.* → full tests, Docker to GHCR, GitHub Release
4. publish.yml: on release → build + publish to PyPI (trusted publishing)

Include permissions blocks and comments.
```
