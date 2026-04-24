# 🤖 Chapter 14: Releases & Packaging

## Dockerfile
```
Generate production Dockerfile for PyTorch: multi-stage build, CUDA 12.1 base,
Python 3.10, deps from pyproject.toml, only src/ and configs/ in runtime,
non-root user, healthcheck, labels. Target under 4GB.
```

## Release Script
```
Create scripts/release.sh that: accepts version arg, updates pyproject.toml
and src/__init__.py, commits version bump, creates + pushes git tag.
Include error handling and confirmation prompt.
```
