# Figma to Code with AI – Design-to-Code Workflow

**Figma Dev Mode, Code Connect and MCP with GitHub Copilot**

Designs and code drift apart. Developers copy sizes and colours by hand, rebuild components that already exist, and miss the rules a static design can't show. This project gives an AI assistant the design itself, along with the team's real components and the designer's notes. From one prompt, it builds a working recipe ingredients panel in React.

```
 Figma design ── annotations, design tokens
      │
 Code Connect ── links each Figma component to its real code
      │
 Figma MCP server ── 4 tools, read when asked
      │
 GitHub Copilot (VS Code) ◄── AGENTS.md house rules + existing components
      │
 Demo.tsx ── the only file it may change
      │
 verify.sh ──► browser ──► compare with the design
```

![The ingredients panel running in the browser](images/ingredients-panel.png)

## What's in this repo

| Path | What it is |
|---|---|
| `mcp/mcp.json` | Connects VS Code to Figma's remote MCP server |
| `prompts/build-panel.txt` | The final prompt, with a placeholder for your Figma link |
| `design/ingredients-panel.md` | Design spec and the annotation to add in Figma |
| `app/Demo.tsx` | Reference version of the panel, to compare with the AI's output |
| `scripts/` | `setup.sh`, `start.sh`, `verify.sh`, `use-reference.sh`, `reset.sh`, `destroy.sh` |

The website and its components come from Figma's open-source [Simple Design System](https://github.com/figma/sds) (SDS). `setup.sh` downloads it, so none of its code is copied here.

## Design decisions

- **Reuse components, don't generate new ones.** Code Connect tells the AI which React component matches each Figma component, so it imports the team's `SliderField` and `Card`.
- **Put the rules in the design.** The slider shows 4, but its limits of 1 and 10 exist only in a Figma annotation. The prompt never mentions the numbers.
- **Give the AI fewer tools.** Copilot had 57 Figma tools available and couldn't find the one it needed. I cut them to 4.
- **Limit what it can touch.** The prompt allows one file and no terminal commands, so every change is easy to review and undo.
- **Check the result.** `verify.sh` tests the things I saw go wrong. A person still compares it with the design.

## What went wrong, and how I fixed it

| Problem | Cause | Fix |
|---|---|---|
| Copilot said `get_design_context` was unavailable | 57 Figma tools switched on | Kept only 4 |
| Ingredient names came out as large headings | The Card's Code Connect example uses a heading | Named the text styles in the prompt |
| The panel was stuck to the left edge | The design section doesn't show the page margins | Asked for a `Section` and `Flex` container |

## Results

| | Result |
|---|---|
| Time to build the panel | 1m 9s |
| Files changed | 1 |
| Lines | 57 added, 1 removed |
| Slider limits | 1, 10 and 4, read from the annotation |

These figures are from one run, before I added the page margins line to the prompt. AI output varies between runs, which is why the checks matter. `app/Demo.tsx` is the corrected reference, not Copilot's raw output.

## Run it

**You'll need:** Git, Node.js and npm, VS Code with GitHub Copilot (the free plan works), and a Figma account with access to Dev Mode.

**Step 1: Set up the project.** This clones SDS at the version I used, installs it and adds the Figma MCP server:

```bash
chmod +x scripts/*.sh
./scripts/setup.sh
./scripts/start.sh
```

The website opens at http://localhost:8000. Leave it running.

**Step 2: Connect Figma.** Open `workspace/sds` in VS Code. Open `.vscode/mcp.json`, click **Start** and sign in to Figma. In Copilot's tools list, keep only these Figma tools:

- `create_session`
- `get_design_context`
- `get_screenshot`
- `get_variable_defs`

**Step 3: Make the design.** Build the panel from `design/ingredients-panel.md` and add the annotation. Right-click the section and copy a link to the selection.

**Step 4: Run the prompt.** Paste `prompts/build-panel.txt` into Copilot in Agent mode, with your link on the last line. The browser updates when the file is saved.

**Step 5: Check it.** In a second terminal:

```bash
./scripts/verify.sh
```

Then compare it with the design. `./scripts/use-reference.sh` shows the reference version, and `./scripts/reset.sh` clears the file for another run.

## Cost and clean-up

The design system is free and open source, and I used GitHub Copilot's free plan. Everything runs on your own computer. When you're finished, stop the website with Ctrl+C, then:

```bash
./scripts/destroy.sh
```

## Next steps

- Make the amounts change with the slider. At the moment it moves, but the quantities stay the same.
- Fix the Card's Code Connect example, so the prompt doesn't need to name text styles.
- Run `verify.sh` on every pull request with GitHub Actions.
- Compare the browser with the design automatically, using screenshots.

## Credits

Components and design system: [Figma's Simple Design System](https://github.com/figma/sds), MIT licence. This is a personal project and isn't affiliated with or endorsed by Figma.
