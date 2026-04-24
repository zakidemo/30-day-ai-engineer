<p align="center">
  <img src="assets/cover.png" alt="The 30-Day AI Engineer's Playbook" width="300"/>
</p>

<h1 align="center">The 30-Day AI Engineer's Playbook</h1>

<p align="center">
  <strong>Turn Messy AI Code into Production-Ready, Reproducible Systems</strong><br>
  <em>— and Build a GitHub That Gets You Hired</em>
</p>

<p align="center">
  <a href="#"><img src="https://img.shields.io/badge/book-Available_Now-F9A825?style=for-the-badge" alt="Book"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-green?style=for-the-badge" alt="License"></a>
  <a href="#"><img src="https://img.shields.io/badge/python-3.9%2B-blue?style=for-the-badge&logo=python&logoColor=white" alt="Python"></a>
  <a href="#"><img src="https://img.shields.io/badge/platform-Windows%20%2B%20WSL2-0078D6?style=for-the-badge&logo=windows&logoColor=white" alt="Platform"></a>
  <a href="#"><img src="https://img.shields.io/badge/prompts-45%2B%20Claude%20AI-F9A825?style=for-the-badge" alt="Claude AI"></a>
</p>

<p align="center">
  <a href="#-quick-start">Quick Start</a> •
  <a href="#-whats-inside">What's Inside</a> •
  <a href="#-the-30-day-roadmap">Roadmap</a> •
  <a href="#-prompts">Prompts</a> •
  <a href="#-get-the-book">Get the Book</a>
</p>

---

## 🎯 The Problem This Book Solves

Your AI code works. **Your GitHub doesn't show it.**

You can build impressive models, but your repositories look like everyone else's: messy scripts, no tests, no documentation, no CI/CD. Hiring managers close your GitHub in 10 seconds. Collaborators can't reproduce your results.

```
❌ BEFORE                              ✅ AFTER (30 days later)
├── train.py (1500 lines)              ├── src/
├── model_v2_FINAL.py                  │   ├── data/
├── utils copy.py                      │   ├── models/
├── Untitled3.ipynb                    │   ├── training/
├── requirements.txt (unpinned)        │   └── eval/
└── (no README, no tests,              ├── tests/ (24 passing ✓)
     no CI, no docs)                   ├── configs/ (Hydra YAML)
                                       ├── docs/ (auto-deployed)
                                       ├── .github/workflows/ (CI/CD ✓)
                                       ├── Dockerfile
                                       ├── README.md (professional ✓)
                                       └── pyproject.toml
```

**This book fixes it in 30 days.** Every chapter produces concrete output. Every step includes an expert Claude AI prompt.

---

## ⚡ Quick Start

**Get value in 5 minutes:**

```bash
# 1. Fork this repo
gh repo fork zakidemo/30-day-ai-engineer --clone

# 2. Copy the template to start a new project
cp -r template/ ~/projects/my-ai-project
cd ~/projects/my-ai-project

# 3. Set up
make setup

# 4. Use a Claude prompt to generate your README instantly
cat prompts/12-readme.md
# Copy the prompt → Paste into Claude → Professional README in 30 seconds
```

---

## 📦 What's Inside

```
30-day-ai-engineer/
│
├── 📁 template/                  # Start any new project from here
│   ├── src/                      # Professional source structure
│   ├── tests/                    # Test suite scaffold
│   ├── configs/                  # Hydra config templates
│   ├── pyproject.toml            # Modern Python packaging
│   ├── Makefile                  # make setup / test / lint / train
│   ├── Dockerfile                # Production container
│   └── .pre-commit-config.yaml   # Automated code quality
│
├── 🤖 prompts/                   # All 45+ Claude AI prompts
│   ├── 00-meta-prompt.md         # Start every session with this
│   ├── 01-github-audit.md        # Audit your GitHub profile
│   ├── 02-wsl-setup.md           # Automated WSL2 setup
│   ├── 03-vscode-config.md       # VS Code optimization
│   ├── 04-python-env.md          # pyproject.toml generator
│   ├── 05-terminal.md            # Zsh + tmux config
│   ├── 06-structure.md           # Project structure generator
│   ├── 07-configs.md             # Hydra config refactoring
│   ├── 08-data.md                # DVC pipeline setup
│   ├── 09-testing.md             # pytest test suite generator
│   ├── 10-docs.md                # Docstrings + MkDocs
│   ├── 11-git.md                 # .gitignore + emergency fixes
│   ├── 12-readme.md              # Professional README generator
│   ├── 13-ci-cd.md               # GitHub Actions pipeline
│   ├── 14-releases.md            # Dockerfile + release automation
│   ├── 15-community.md           # Open source community files
│   └── community/                # Community-contributed prompts
│
├── 📁 scripts/                   # Setup automation
│   └── setup/wsl-setup.sh        # One-command WSL2 environment setup
│
├── 📁 .github/                   # GitHub configurations
│   ├── workflows/                # CI/CD pipelines (lint, test, docs, release)
│   ├── ISSUE_TEMPLATE/           # Bug report + feature request templates
│   ├── PULL_REQUEST_TEMPLATE.md  # PR checklist
│   └── CONTRIBUTING.md           # Contribution guide
│
├── 📁 docs/                      # MkDocs documentation source
├── 📁 cheatsheets/               # Printable reference cards
├── 📄 CODE_OF_CONDUCT.md         # Contributor Covenant
└── 📄 LICENSE                    # MIT License
```

---

## 🗺️ The 30-Day Roadmap

| Week | Focus | Chapters | What You Build |
|------|-------|----------|----------------|
| **1** | 🔧 Environment | Ch 0–5 | WSL2 + VS Code + Python + Terminal fully configured |
| **2** | 🏗️ Architecture | Ch 6–10 | Project structure, configs, tests, docs — all passing |
| **3** | 🚀 GitHub | Ch 11–14 | Git workflow, README, CI/CD, Docker, first release |
| **4** | ✨ Launch | Ch 15 | Community files, profile polish, promotion, go live! |

**Bonus Chapter: Prompt Engineering** — Learn to write your own expert prompts for any task.

---

## 🤖 Prompts

Every chapter includes expert Claude AI prompts. They're all collected in [`prompts/`](prompts/) for easy access.

### How to Use

1. Open the prompt file for your current task
2. Copy the prompt text
3. Replace `[bracketed placeholders]` with your project details
4. Paste into [Claude](https://claude.ai)
5. Review the output, iterate if needed, apply to your project

### Most Popular Prompts

| # | Prompt | What It Does | Chapter |
|---|--------|-------------|---------|
| 00 | [Meta-Prompt](prompts/00-meta-prompt.md) | Sets Claude as your ML co-pilot for the session | — |
| 01 | [GitHub Audit](prompts/01-github-audit.md) | Professional audit of your GitHub profile | 1 |
| 06 | [Project Structure](prompts/06-structure.md) | Generate complete folder structure for any AI project | 6 |
| 09 | [Test Suite](prompts/09-testing.md) | Generate pytest tests from your model code | 9 |
| 12 | [README Generator](prompts/12-readme.md) | Transform messy notes into a professional README | 12 |
| 13 | [CI/CD Pipeline](prompts/13-ci-cd.md) | Complete GitHub Actions workflows | 13 |

[**See all 45+ prompts →**](prompts/)

---

## 📖 Get the Book

<table>
<tr>
<td width="60%">

**The 30-Day AI Engineer's Playbook**

*Turn Messy AI Code into Production-Ready, Reproducible Systems — and Build a GitHub That Gets You Hired*

- 📚 15 chapters + bonus prompt engineering chapter
- 🤖 45+ expert Claude AI prompts
- 🗺️ 30-day transformation roadmap
- 🎯 3 personalized reading paths
- ✅ Checkpoints after every chapter
- 📁 This companion repository

</td>
<td width="40%">

| Format | Price |
|--------|-------|
| 📱 Kindle | [$12.99 on Amazon](#) |
| 📄 Premium PDF | [$24.99 on Gumroad](#) |
| 🎯 Bundle + Videos | [$39.99 on Gumroad](#) |

</td>
</tr>
</table>

---

## ⭐ Who This Book Is For

| Persona | You Should Read This If... |
|---------|---------------------------|
| 🎓 **Student / Researcher** | You write good AI code in notebooks but your GitHub is empty or messy |
| 🚀 **Self-Taught Developer** | You know Python + ML but have never structured a project professionally |
| 🧑‍💻 **Lab Lead** | You want to standardize your team's workflow and repo quality |
| 💼 **Job Seeker** | You want a GitHub profile that impresses hiring managers in 30 seconds |

---

## 🤝 Contributing

We welcome contributions! See [CONTRIBUTING.md](.github/CONTRIBUTING.md) for guidelines.

**Ways to contribute:**
- 🤖 **Share your best Claude prompts** → PR to `prompts/community/`
- 🐛 **Report issues** → [Bug report template](.github/ISSUE_TEMPLATE/bug_report.md)
- 💡 **Suggest improvements** → [Feature request template](.github/ISSUE_TEMPLATE/feature_request.md)
- 📝 **Fix docs** → Every improvement helps!

---

## 📄 License

This project is licensed under the MIT License — see [LICENSE](LICENSE) for details.

---

<p align="center">
  <strong>Built with 🤖 Claude AI — proving the methodology works.</strong><br>
  <em>Star ⭐ this repo if it helps you become a better AI engineer!</em>
</p>

<p align="center">
  <a href="#">Amazon</a> •
  <a href="#">Gumroad</a> •
  <a href="https://twitter.com/YOUR_HANDLE">Twitter</a> •
  <a href="https://linkedin.com/in/YOUR_LINKEDIN">LinkedIn</a>
</p>
