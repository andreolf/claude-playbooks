# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

Nothing yet.

---

## [0.1.0] - 2026-01-16

### 🎉 Initial Public Release

Turn messy inputs like diffs, contracts, and notes into consistent, reusable prompts.

### Added

#### Core Features
- **CLI with subcommands**: `playbook run`, `playbook list`, `playbook init`
- **Template engine**: `{{variable}}` substitution with built-in `{{date}}`, `{{time_utc}}`, `{{input}}`
- **Playbook Packs**: Organize and distribute specialized playbook collections
  - Manifest-driven pack management with validation
  - Optional license support via environment variables
- **Lifecycle hooks**: `hooks/pre.sh` and `hooks/post.sh` for automation
- **Output archiving**: Timestamped prompts saved to `out/` directory

#### Quality of Life
- `--stdin` flag: Pipe input directly (e.g., `git diff | playbook run review_pr --stdin`)
- `--copy` flag: Copy output to clipboard (macOS/Linux)
- `--print-only` flag: Skip saving to file
- Cross-platform clipboard support (pbcopy, xclip, xsel)

#### Core Playbooks
- `audit_contract` - Smart contract security audit with severity ratings
- `review_pr` - Pull request code review with risk categorization
- `release_notes` - Generate changelog and announcements from diffs
- `ship_blog` - Technical blog post with title options and X thread
- `token_launch_checklist` - Web3 token launch planning and failure modes
- `panel_questions_web3` - Conference panel discussion questions

#### Security
- Pack name validation to prevent path traversal
- Security warnings in hook scripts about eval dangers

### Technical
- **Zero dependencies**: Pure Python 3.7+ stdlib
- **Single-file architecture**: ~530 lines
- **Comprehensive test suite**: 23 test cases

---

## Releasing

To tag a release:

```bash
# Ensure all tests pass
python3 test_playbook.py

# Verify README examples work
playbook list
playbook run hello_world --pack examples --vars name="Test" --vars language="English" --print-only

# Tag the release
git tag -a v0.1.0 -m "Initial public release"
git push origin v0.1.0
```

Then create a GitHub release from the tag with these highlights:
- First public release of Claude Playbooks
- 6 production-ready playbooks included
- Zero dependencies, works on Python 3.7+
- Extensible via packs and hooks

---

[Unreleased]: https://github.com/andreolf/claude-playbooks/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/andreolf/claude-playbooks/releases/tag/v0.1.0
