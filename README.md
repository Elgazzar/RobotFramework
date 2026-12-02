# Robot Framework Learning Repository

A structured **Robot Framework** workspace for learning and practicing automated testing using the layered Page Object architecture.

---

## 1. Repository Layout

```text
RobotFramework/
├── .venv/                      # Python virtual environment (gitignored)
├── .gitignore
├── requirements.txt            # Robot Framework & library dependencies
├── README.md
├── Tests/                      # Test scripts (.robot)
│   └── ExampleTests.robot
├── Resources/                  # App keyword files & Page Objects
│   ├── AppKeywords.robot       # App-level reusable workflow keywords
│   └── PO/                     # Page Object files (.robot)
│       ├── HomePage.robot
│       └── ResultsPage.robot
└── Results/                    # Generated test reports (folder kept via .gitkeep; reports gitignored)
```

---

## 2. Script Layers Architecture

| Layer | Folder / Location | Responsibility |
| :--- | :--- | :--- |
| **Test Scripts** | `Tests/*.robot` | High-level, human-readable test cases. Calls **App Keywords** only—no raw locators or browser commands here. |
| **App Keyword File** | `Resources/*.robot` | Orchestrates workflows across Page Objects (e.g., `Go To Home Page`, `Search For Item`). |
| **Page Objects** | `Resources/PO/*.robot` | One file per page/component. Owns element locators and direct `SeleniumLibrary` calls. |
| **Python Libraries** | `.venv` (`pip`) / optional `Libraries/*.py` | `SeleniumLibrary`, `DatabaseLibrary`, `RequestsLibrary`, or custom Python keywords. |
| **Webdrivers** | Automatic (Selenium Manager) or `C:\bin` | Selenium 4.6+ automatically downloads browser drivers via **Selenium Manager**. You only need `C:\bin` on `PATH` for manually pinned or offline drivers. |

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

## 3. Setup (First-Time)

1. Create and activate the virtual environment at the repo root (PowerShell):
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
4. If using **PyCharm**, open `D:\Repo\RobotFramework` and set the interpreter to `D:\Repo\RobotFramework\.venv\Scripts\python.exe` (**Settings → Python → Interpreter**).

---

## 4. Running Tests

Activate `.venv`, then run `robot` from the repository root:

```powershell
.\.venv\Scripts\Activate.ps1
robot -d Results Tests
```

Useful `robot` flags:
- `robot -d Results -t "Test Name" Tests` — run a single test case by name
- `robot -d Results -i smoke Tests` — run tests with the `smoke` tag
- `robot -d Results --loglevel DEBUG Tests` — capture detailed debug logs

Open `Results/report.html` or `Results/log.html` in a browser after a run to inspect test results.
