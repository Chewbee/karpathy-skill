# Karpathy Skill for Claude Code

> **Credit:** This installer wraps the excellent work by **Forrest Chang** ([@forrestchang](https://github.com/forrestchang)), who implemented Andrej Karpathy's coding principles. All credit for these principles and their implementation goes to Forrest. This repo is simply a convenient installer for his work.

This skill automatically installs Forrest Chang's `CLAUDE.md` file (based on Andrej Karpathy's principles) into any project. The downloaded file guides Claude Code to write better, more focused code.

**Original Work:** https://github.com/forrestchang/andrej-karpathy-skills

## The 4 Principles

| Principle | Description |
|-----------|-------------|
| **No Silent Assumptions** | Don't make implicit decisions. Ask clarifying questions or state assumptions explicitly. |
| **Minimum Viable Code** | Write only what's needed. No premature abstractions, helper functions, or edge cases. |
| **Surgical Changes Only** | Make targeted, minimal changes. Don't refactor surrounding code unless necessary. |
| **Goal-Driven Execution** | Stay focused on the task at hand. Avoid scope creep and unnecessary complexity. |

---

## Installation

### Windows

#### Option 1: Run the PowerShell Script

```powershell
.\install-karpathy.ps1
```

Or with a specific project path:

```powershell
.\install-karpathy.ps1 -ProjectPath "C:\path\to\project"
```

To force overwrite an existing CLAUDE.md:

```powershell
.\install-karpathy.ps1 -Force
```

#### Option 2: One-Liner (curl)

```powershell
curl https://raw.githubusercontent.com/forrestchang/andrej-karpathy-skills/main/CLAUDE.md -o CLAUDE.md
```

#### Option 3: Append to Existing CLAUDE.md

If you already have a CLAUDE.md, append these principles:

```powershell
curl https://raw.githubusercontent.com/forrestchang/andrej-karpathy-skills/main/CLAUDE.md -o temp.md
Get-Content temp.md | Add-Content CLAUDE.md
Remove-Item temp.md
```

### macOS / Linux

#### Option 1: Run the Bash Script

```bash
./install-karpathy.sh
```

Or with a specific project path:

```bash
./install-karpathy.sh /path/to/project
```

To force overwrite an existing CLAUDE.md:

```bash
./install-karpathy.sh . --force
```

#### Option 2: One-Liner (curl)

```bash
curl -sS https://raw.githubusercontent.com/forrestchang/andrej-karpathy-skills/main/CLAUDE.md -o CLAUDE.md
```

#### Option 3: Append to Existing CLAUDE.md

If you already have a CLAUDE.md, append these principles:

```bash
curl -sS https://raw.githubusercontent.com/forrestchang/andrej-karpathy-skills/main/CLAUDE.md >> CLAUDE.md
```

---

## Global Installation

Install Karpathy principles to all your projects at once.

### Windows (Global)

Create a script that installs to multiple project directories:

```powershell
$projects = @(
    "C:\path\to\project1",
    "C:\path\to\project2",
    "C:\path\to\project3"
)

foreach ($project in $projects) {
    .\install-karpathy.ps1 -ProjectPath $project
}
```

### macOS / Linux (Global)

```bash
for project in ~/projects/*/; do
    ./install-karpathy.sh "$project" --force
done
```

Or with specific directories:

```bash
projects=(
    "$HOME/projects/project1"
    "$HOME/projects/project2"
    "$HOME/projects/project3"
)

for project in "${projects[@]}"; do
    ./install-karpathy.sh "$project" --force
done
```

---

## FAQ

**Q: What is CLAUDE.md?**  
A: CLAUDE.md is a configuration file that instructs Claude Code how to approach your project. The Karpathy principles guide Claude to write minimal, focused, and surgical changes.

**Q: Can I customize the principles?**  
A: Yes! After downloading, edit CLAUDE.md to fit your project's specific needs. You can add or modify principles.

**Q: What if I already have a CLAUDE.md?**  
A: The installer will ask before replacing it. Use Option 3 (Append) to merge principles, or use the `--force` flag to overwrite.

**Q: Does this work with Claude Code (CLI, desktop, web)?**  
A: Yes. CLAUDE.md works across all Claude Code interfaces as long as it's in your project root.

**Q: Can I use this in a monorepo?**  
A: Yes. Run the installer in each package/workspace directory, or use the Global Installation approach above.

**Q: How often should I update CLAUDE.md?**  
A: Only when the upstream principles change or your project needs different guidance. Check the original repo for updates.

---

## License

MIT License. See [LICENSE](./LICENSE) for details.

---

**Source:** https://github.com/forrestchang/andrej-karpathy-skills  
**Skill Repo:** https://github.com/Chewbee/karpathy-skill
