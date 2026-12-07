#set page(
  paper: "a4",
  margin: (x: 1.5cm, y: 2cm),
  header: grid(
    columns: (1fr, 1fr),
    text(size: 8pt, weight: "bold", tracking: 1.5pt)[TECHNICAL DOCUMENTATION],
    align(right, text(size: 8pt)[REF: PY-WIN-2026-001])
  ),
  footer: grid(
    columns: (1fr, 1fr),
    text(size: 8pt)[PRODUCTION READY],
    align(right, text(size: 8pt)["Page "] + counter(page).display("1", both: true))
  )
)

#set text(font: ("Helvetica Neue", "Helvetica", "Arial", sans-serif), size: 10pt, weight: "regular")
#set par(leading: 0.65em, justify: true)

// --- CLASSIC SWISS STYLE HEADINGS ---
#show heading.where(level: 1): it => block(width: 100%, below: 1em, above: 2em)[
  #set text(size: 11pt, weight: "bold", tracking: 2pt)
  #upper(it)
  #v(-0.5em)
  #line(length: 100%, stroke: 1.5pt)
]

#show heading.where(level: 2): it => block(below: 0.8em, above: 1.5em)[
  #set text(size: 10pt, weight: "bold", tracking: 1pt)
  #upper(it)
]

// --- MONOSPACE CODE BLOCKS ---
#show raw.block: it => block(
  width: 100%,
  fill: luma(245),
  inset: 10pt,
  radius: 0pt,
  stroke: (left: 3pt + black),
  it
)

#show raw.inline: it => text(font: ("Courier New", "Courier", monospace), size: 9.5pt, weight: "bold", it)

// --- TITLE SECTION ---
#grid(
  columns: (2fr, 1fr),
  gutter: 1cm,
  [
    #text(size: 24pt, weight: "bold", tracking: -0.5pt)[Technical Handbook: \ Python Environment]
    #v(5pt)
    #text(size: 10pt, weight: "bold")[WINDOWS x64 DEPLOYMENT STRATEGY]
  ],
  align(right + bottom)[
    #table(
      columns: (1fr),
      stroke: 0.5pt,
      inset: 5pt,
      align: left,
      [*AUTHOR:* Me],
      [*DATE:* 2026-02-27],
      [*REVISION:* v1.0.0]
    )
  ]
)

#v(1cm)

= 01. Core Foundation: Conda-Forge
Deployment utilizes Miniforge to ensure all binaries are strictly sourced from the community-audited `conda-forge` channel. This avoids licensing issues and provides highly optimized scientific packages for Windows.

== 1.1 Installation Requirements
1. Download `Miniforge3-Windows-x86_64.exe` from the official repository: `https://github.com/conda-forge/miniforge/releases`
2. Execute the installer.
3. **Constraint:** When prompted, select "Register Miniforge3 as my default Python". Do not check the option to add it to the system PATH manually.

== 1.2 Persistent "Always-On" Base
To ensure the `base` Python environment is globally active across standard terminal sessions (Command Prompt and PowerShell), execute the initialization protocol:
```bash
# Open the "Miniforge Prompt" from the Windows Start Menu and run:
conda init powershell
conda init cmd.exe
Restart your terminal. The (base) prefix will now appear, indicating Python is globally available.
```

= 02. High-Speed Package Management: uv
uv is the mandated resolver for all Python package operations. It replaces standard pip and provides significantly reduced installation latency and strict resolution algorithms.

== 2.1 Bootstrapping uv
Execute the following installation command in PowerShell:

```PowerShell
powershell -ExecutionPolicy ByPass -c "irm [https://astral.sh/uv/install.ps1](https://astral.sh/uv/install.ps1) | iex"
```

== 2.2 Routine Operations
Utilize uv as a prefix for all standard pip commands within the active Conda environment. This delegates the heavy lifting to the Rust-based resolver:

```Bash
uv pip install requests pandas
```

= 03. Environment Lifecycle
Strict isolation of project dependencies is required. Conda manages the Python interpreter version, while uv populates the packages within that isolated state.

== 3.1 Creating the Isolated State

```Bash
conda create -n my_project python=3.12
```

== 3.2 Activating the State

```Bash
conda activate my_project
```
Once activated, you may execute the Python interpreter standardly:

```Bash
python main.py
```

= 04. Dependency Inspection
Reliability is maintained through strict version checking and dependency tree inspection.

== 4.1 List Active Packages
To view all currently installed packages in the active environment:

```Bash
uv pip list
```

== 4.2 Recursive Dependency Tree
To visualize how packages rely on each other and resolve structural conflicts:

```Bash
uv pip tree
```

= 05. Dependency Manifests (requirements.txt)
The requirements.txt file is the strict manifest for reproducing project environments.

== 5.1 Exporting the State
Capture the exact state of the current environment to share with others:

```Bash
uv pip freeze > requirements.txt
```

== 5.2 Installing from State
Replicate the environment from an existing manifest file:

```Bash
uv pip install -r requirements.txt
```

== 5.3 Strict Compilation (Advanced)
Define only top-level packages in a requirements.in file. Compile it to lock exact sub-dependency versions for absolute reproducibility:

```Bash
uv pip compile requirements.in -o requirements.txt
```

= 06. Collaborative Project Protocol
Standard operations for multi-operator projects to prevent state divergence ("It works on my machine" syndrome).

== 6.1 Version Control Directives
Source code must be tracked via Git.
Virtual environments (.conda/, .venv/) and cache files (__pycache__/) must be strictly excluded via a .gitignore file.

== 6.2 Standardized Bootstrapping
Append these explicit instructions to the project README.md for all team members:

```Bash
# 1. Initialize Runtime Environment
conda create -n shared_project python=3.11

# 2. Enter Environment State
conda activate shared_project

# 3. Synchronize Dependencies via uv
uv pip install -r requirements.txt
```

== 6.3 Manifest Updates
If a team member alters the dependency state by installing a new package, they must execute `uv pip freeze > requirements.txt` and commit the modified text file to the repository immediately.

#v(1fr)
#align(center)[
  #text(size: 7pt, tracking: 1pt, fill: luma(120))[END OF SPECIFICATION]
]