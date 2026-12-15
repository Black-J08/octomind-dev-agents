# Black-J08/dev-agents

An Octomind tap for private or public agents, capabilities, skills, dependency
installers, and workflows.

This repository was created from the official user-tap scaffold maintained by
the Octomind community tap.

## Requirements

This tap requires the muvon repository to work: [muvon/octomind-tap](https://github.com/muvon/octomind-tap), registered in Octomind as the built-in tap `muvon/tap`. Most of the capabilities used by the agents and skills in this tap are provided by that repository rather than vendored here, so without it those capabilities do not resolve and the agents that depend on them lose their tools (for example, `ask-agent` gets its `board` capability from `muvon/tap`).

No separate registration is needed: `muvon/tap` is Octomind's built-in baseline tap, always active, cloned automatically on first use and updated on every run. Verify it is active with:

```bash
octomind tap
```

Only `core` and `ask-user-question` are provided locally, under `capabilities/` in this repository.

## Start

The scaffold includes one runnable agent:

```bash
octomind run ask-agent
```

When working from a checkout that has not been registered yet:

```bash
octomind tap Black-J08/dev-agents "$(pwd)"
octomind run ask-agent
```

Validate the repository after changes:

```bash
bash scripts/check.sh
```

## Contents

| Path | Purpose |
|------|---------|
| `agents/<ns>/default.toml` | Base agent of a namespace, tag `<ns>`; `agents/<ns>/<variant>.toml` adds a variant with the tag `<ns>:<variant>` |
| `agents/<ns>/skills/<skill>/SKILL.md` | Skills used by that namespace: its base agent and every variant |
| `capabilities/<name>/` | Tool and dependency providers used by agents and skills |
| `deps/<org>/<tool>.sh` | Idempotent dependency installers and companion documentation |
| `workflows/<name>.toml` | Multi-step pipelines run with `octomind workflow` |
| `templates/` | Starting points for new tap artifacts |
| `scripts/check.sh` | Local and CI validation entrypoint |

`AGENTS.md` is the operational source of truth for humans and coding agents
working in this repository.

## Add an artifact

Create an agent:

```bash
mkdir agents/<name>
cp templates/agent.toml agents/<name>/default.toml
```

Create a skill under the namespace that owns the work:

```bash
mkdir -p agents/<name>/skills/release-process
cp templates/skill.md agents/<name>/skills/release-process/SKILL.md
```

Omit `domains:` from the skill. When another field needs the result, delegate
the work to the specialist or run that agent directly instead of copying or
loading its skill in a different namespace.

Add a variant, `agents/<name>/<variant>.toml` with the tag `<name>:<variant>`,
only when a skill cannot do the job: the agent needs its own system prompt and
identity, its own capability set (fewer or different tools), its own model, or
its own safety rules. Extra instructions, or extra tools on top of the base
agent, are a skill; `capabilities:` in its frontmatter brings tools. A new field
of work is a new agent directory. `AGENTS.md` has the full rules.

For a capability, dependency installer, or workflow, start from the matching
file under `templates/` and follow `AGENTS.md`.

The Octomind tap authoring agent can also maintain this repository:

```bash
octomind run octomind
```

## Publish

Octomind maps tap id `Black-J08/dev-agents` to GitHub repository
`Black-J08/octomind-dev-agents`.

```bash
gh repo create Black-J08/octomind-dev-agents --private --source=. --push
```

Other users can then install it with:

```bash
octomind tap Black-J08/dev-agents
```

Change `--private` to `--public` only when every included artifact and secret
reference is safe to publish.
