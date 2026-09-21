#set page(
  paper: "us-letter",
  margin: (top: 0.42in, bottom: 0.42in, left: 0.48in, right: 0.48in)
)
#set text(
  font: ("Liberation Sans", "Adwaita Sans", "DejaVu Sans"),
  size: 8.85pt,
  fill: rgb("#1e293b")
)
#set par(leading: 0.43em, justify: false)

// Header
#align(center)[
  #text(size: 16.5pt, weight: "bold", fill: rgb("#0f172a"))[Trevor Reece Vorhees]\
  #v(1.5pt)
  #text(size: 10.2pt, weight: "bold", fill: rgb("#0f172a"))[Systems & Developer Tools Software Engineer]\
  #v(2.5pt)
  #text(size: 8.4pt, fill: rgb("#334155"))[
    Muncie, IN #h(5pt) • #h(5pt)
    #link("mailto:trevorvorhees" + "@gmail.com")[trevorvorhees\@gmail.com] #h(5pt) • #h(5pt)
    #link("https://v-t-r-gg.github.io")[v-t-r-gg.github.io] #h(5pt) • #h(5pt)
    #link("https://github.com/v-t-r-gg")[github.com/v-t-r-gg] #h(5pt) • #h(5pt)
    #link("https://www.linkedin.com/in/trevor-vorhees/")[linkedin.com/in/trevor-vorhees]
  ]
]

#v(2pt)

// Section macro
#let section(title) = {
  v(5pt)
  text(size: 9pt, weight: "bold", fill: rgb("#0f172a"))[#upper(title)]
  v(-3.5pt)
  line(length: 100%, stroke: 0.65pt + rgb("#94a3b8"))
  v(2.5pt)
}

// Technical Skills
#section("Technical Skills")
#grid(
  columns: (1fr),
  row-gutter: 3pt,
  [#text(weight: "bold", fill: rgb("#0f172a"))[Languages:] Rust, Python, C, SQL, TypeScript, JavaScript, VBA],
  [#text(weight: "bold", fill: rgb("#0f172a"))[Systems & DevTools:] Linux (ALSA, Kernel Patch Workflow), Tauri, REST APIs, WebSockets, Model Context Protocol (MCP), Git],
  [#text(weight: "bold", fill: rgb("#0f172a"))[Reliability & Data:] Idempotency, Atomic File Operations, PostgreSQL, SQLite, Pydantic, Schema Migrations],
  [#text(weight: "bold", fill: rgb("#0f172a"))[DevOps & Testing:] Linux, Docker, Caddy, GitHub Actions (CI/CD), Pytest, Cargo Test, Strict Mypy, Ruff]
)

// Projects
#section("Systems & Developer Tooling Projects")

// Linux Kernel
#grid(
  columns: (1fr, auto),
  [*Linux Kernel (ALSA Audio Subsystem)* #text(fill: rgb("#475569"))[| Upstream Contributor · C, Linux Driver Architecture]],
  [*2026*]
)
#v(1pt)
#text(size: 7.8pt, fill: rgb("#0369a1"))[
  #link("https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=21e958c4fd92d63139039430c246613505480689")[git.kernel.org commit ↗] #h(7pt) | #h(7pt)
  #link("https://patch.msgid.link/20260811-audiobox-usb-fix-v1-1-13c8b7f071ea@proton.me")[LKML Patch Discussion ↗]
]
#v(-1.5pt)
#list(
  tight: true,
  spacing: 2.5pt,
  [Diagnosed driver initialization failure in `sound/usb/quirks-table.h` where unpopulated rate tables caused ALSA's `find_format()` helper to reject all sample rates for PreSonus AudioBox USB interfaces.],
  [Defined discrete 44.1 kHz and 48 kHz rate tables with 24-bit depth specifications across duplex interfaces, restoring PCM capture and playback.],
  [Patch signed off by ALSA maintainer Takashi Iwai and Linux stable maintainer Greg Kroah-Hartman; merged and backported to the 7.2-stable tree.]
)

#v(2.5pt)

// Moraine
#grid(
  columns: (1fr, auto),
  [*Moraine* #text(fill: rgb("#475569"))[| Rust Developer Engine & Local MCP Server · Rust, Tauri, React, MCP]],
  [*2025 – Present*]
)
#v(1pt)
#text(size: 7.8pt, fill: rgb("#0369a1"))[
  #link("https://github.com/v-t-r-gg/Moraine")[github.com/v-t-r-gg/Moraine ↗]
]
#v(-1.5pt)
#list(
  tight: true,
  spacing: 2.5pt,
  [Built a local engine and MCP server in Rust to capture, serialize, and store structured AI coding-agent execution history beside target git repositories.],
  [Implemented an append-only provenance storage model supporting cryptographic integrity checks, history redaction, and deterministic, idempotent resume operations.],
  [Developed a lightweight Tauri/React desktop UI communicating via a local HTTP daemon; configured multi-platform GitHub Actions enforcing zero-warning Clippy lints, formatting, and Cargo test suites.]
)

#v(2.5pt)

// self-nomad
#grid(
  columns: (1fr, auto),
  [*self-nomad* #text(fill: rgb("#475569"))[| Python CLI & Runtime Configuration Engine · Python, Typer, Pydantic, Pytest]],
  [*2025 – Present*]
)
#v(1pt)
#text(size: 7.8pt, fill: rgb("#0369a1"))[
  #link("https://github.com/v-t-r-gg/self-nomad")[github.com/v-t-r-gg/self-nomad ↗]
]
#v(-1.5pt)
#list(
  tight: true,
  spacing: 2.5pt,
  [Packaged Python CLI utility that validates, serializes, and transfers agent runtime configurations and skill artifacts across isolated environments.],
  [Built atomic write operations with automated transactional rollbacks, symlink traversal constraints, and SHA-256 state verification to prevent corrupted restores.],
  [Maintained CI matrix across Python 3.11–3.13 enforcing strict mypy typing, Ruff linting, and Pytest coverage.]
)

// Experience
#section("Professional Experience")

#grid(
  columns: (1fr, auto),
  [*Inteva Products* #text(fill: rgb("#475569"))[| Production Control & Logistics Analyst (Full-Time)]],
  [*2025 – 2026*]
)
#v(-1.5pt)
#list(
  tight: true,
  spacing: 2.5pt,
  [Engineered an automated trailer-planning and material-scheduling system integrating Plex ERP data, cutting daily manual scheduling time by \~2 hours.],
  [Wrote SQL queries and operational dashboards tracking production velocity and staging workflows across a 30-person plant operation.]
)

#v(2.5pt)

#grid(
  columns: (1fr, auto),
  [*Freelance Technical Services* #text(fill: rgb("#475569"))[| Web & Software Developer]],
  [*2020 – Present*]
)
#v(-1.5pt)
#list(
  tight: true,
  spacing: 2.5pt,
  [Deliver technical solutions, web applications, local daemons, and media services while managing Linux server infrastructure, automated TLS, and CI pipelines.]
)

#v(2.5pt)

#grid(
  columns: (1fr, auto),
  [*G&G Oil Company & PepsiCo* #text(fill: rgb("#475569"))[| Commercial Driver (CDL-A)]],
  [*2019 – 2025*]
)
#v(-1.5pt)
#list(
  tight: true,
  spacing: 2.5pt,
  [Maintained a multi-year zero-incident safety record in heavy commercial transportation and hazardous materials under strict federal DOT regulations; mentored incoming drivers.]
)

// Education
#section("Education")

#grid(
  columns: (1fr, auto),
  [
    *Ivy Tech Community College* #text(fill: rgb("#475569"))[| Associate of Applied Science (Conferred 2022)]
  ],
  [*2022*]
)
#v(2.5pt)
#grid(
  columns: (1fr, auto),
  [
    *University of the People* #text(fill: rgb("#475569"))[| Bachelor of Science in Computer Science (Online, Concurrent with Full-Time Work)]
  ],
  [*Concurrent*]
)
