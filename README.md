# Robot Framework Learning Repository

A structured workspace for learning and practicing **Robot Framework** test automation through incremental example projects.

---

## 1. Repository Layout & Virtual Environment (`.venv`)

This repository uses **one shared `.venv` at the root** (`RobotFramework/.venv`) rather than a separate `.venv` inside every example project.

```text
RobotFramework/
├── .venv/                  # Shared Python virtual environment (gitignored)
├── .gitignore
├── requirements.txt        # Shared Robot Framework & library dependencies
├── README.md
├── Project_1/              # Example project 1
│   ├── Tests/
│   ├── Resources/
│   │   ├── AppKeywords.robot
│   │   └── PO/
│   │       ├── Page1.robot
│   │       └── Page2.robot
│   └── Results/            # Generated reports (gitignored)
└── Project_2/              # Example project 2
    └── ...
```

### Why one `.venv` at the root?
- **No duplication**: Avoids copying Robot Framework, Selenium, and dependencies into every `Project_N` folder.
- **Consistent tooling**: All example projects run with the same `robot` CLI and library versions.
- **Cleaner Git repo**: `.venv/` is gitignored at the root; only your test code and `requirements.txt` are tracked.

> **When to create a project-specific `.venv`:** Only if a future project needs conflicting library versions (for example, testing an older Robot Framework or Selenium version).

---

## 2. Script Layers Architecture

Each project follows the layered architecture so tests stay readable and easy to maintain:

| Layer | Folder / Location | Responsibility |
| :--- | :--- | :--- |
| **Test Scripts** | `Tests/*.robot` | High-level, human-readable test cases. Calls **App Keywords** only—no raw locators or browser commands here. |
| **App Keyword File** | `Resources/*.robot` | Orchestrates workflows across multiple Page Objects (e.g., `Login To App`, `Search Product`). |
| **Page Objects** | `Resources/PO/*.robot` | One file per page/component. Owns element locators and direct `SeleniumLibrary` calls. |
| **Python Libraries** | `.venv` (`pip`) / optional `Libraries/*.py` | `SeleniumLibrary`, `DatabaseLibrary`, `RequestsLibrary`, or custom Python keywords. |
| **Webdrivers** | Automatic (Selenium Manager) or `C:\bin` | Selenium 4.6+ automatically downloads browser drivers via **Selenium Manager**. You only need `C:\bin` on `PATH` if you want manually pinned or offline drivers. |

```text
Tests/ExampleTests.robot
        │
        ▼
Resources/AppKeywords.robot
        │
        ├──► Resources/PO/HomePage.robot
        └──► Resources/PO/ResultsPage.robot
                    │
                    ▼
        SeleniumLibrary / DatabaseLibrary (in .venv)
                    │
                    ▼
        WebDriver (Selenium Manager or C:\bin)
```

---

## 3. Setup & How to Create Each New Project

### Initial Setup (once per machine)

1. Create and activate the root `.venv` (PowerShell):
   ```powershell
   python -m venv .venv
   .\.venv\Scripts\Activate.ps1
   ```
2. Install dependencies:
   ```powershell
   pip install -r requirements.txt
   ```
3. Verify Robot Framework:
   ```powershell
   robot --version
   ```

### Creating a New Example Project (e.g., `Project_3`)

1. Create the project directory and standard subfolders:
   ```powershell
   mkdir Project_3\Tests, Project_3\Resources\PO
   ```
2. If using **PyCharm**:
   - Open the repository root (`D:\Repo\RobotFramework`) or create the new project folder without creating a new `.venv`.
   - Go to **Settings -> Python -> Interpreter -> Add Interpreter -> Add Local Interpreter -> Select Existing** and point it to `D:\Repo\RobotFramework\.venv\Scripts\python.exe`.
   - Install a Robot Framework IDE plugin (such as **Robot Framework Language Server** or **Hyper RobotFramework Support**) for syntax highlighting and keyword navigation.
3. Add your Page Objects in `Project_3/Resources/PO/`, your App Keyword file in `Project_3/Resources/`, and your test suite in `Project_3/Tests/`.

---

## 4. Running Tests

Activate the root `.venv` once, then run tests from inside a project folder:

```powershell
# From D:\Repo\RobotFramework
.\.venv\Scripts\Activate.ps1
cd Project_1

# Run all tests and save output to Results/
robot -d Results Tests
```

Useful `robot` flags:
- `robot -d Results -t "Test Name" Tests` — run a single test case by name
- `robot -d Results -i smoke Tests` — run tests with the `smoke` tag
- `robot -d Results --loglevel DEBUG Tests` — capture detailed debug logs

Open `Results/report.html` or `Results/log.html` in a browser after a run to inspect test results.
