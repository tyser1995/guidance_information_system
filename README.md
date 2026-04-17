# Guidance Information System (GIS)

A **Decision Support System (DSS)** for the College of Computer Studies Guidance Services Center, built with Flutter for web, Windows, and Linux. Designed to digitize and streamline student profiling, psychological assessment tracking, counseling management, and data archiving.

> Based on research conducted at Central Philippine University — Guidance Services Center.

---

## Features

### Student Management
- Full CRUD with tabbed form (Personal, Academic, Family, Medical, Other)
- Paginated table (15 records/page) with live search and 6 filters: college, student type, status, cumulative record status, and psych test status
- Student detail view showing profile, medical history, family background, linked psych tests, and counseling history
- Track freshmen, transferees, shiftees, and returning students
- Flag students missing cumulative records or psychological tests

### Medical History
- Record illnesses, medications, allergies, and other conditions per student
- Upsert model — one medical record per student, updated in-place
- Displayed in the student detail view (hidden when empty)

### Psychological Assessment
- Record and manage CAS/16PF test results per student per school year
- CAS Scale classification: Normal, Mild, Moderate, Severe, Very Severe
- Flag students requiring immediate counseling
- Filter by status, CAS scale, school year, and counseling need

### Counseling Sessions
- Schedule and record individual, group, crisis, academic, career, and personal sessions
- Track session notes, interventions, and recommendations
- Follow-up scheduling with date tracking
- Session numbering for continuity of care

### Dashboard
- Summary stats: total students, missing cumulative records, missing psych tests, upcoming follow-ups
- CAS scale distribution pie chart
- Upcoming follow-up session list

### Archive
- View all students with inactive, graduated, or dropped status
- One-click restore to active status
- Available to all authenticated roles

### Status Monitoring
- Four live category views with per-tab counts:
  - **Inactive** — students with `inactive` status
  - **Shiftees** — students with `shiftee` student type
  - **No Cumulative Record** — active students missing cumulative form
  - **No Psych Test** — active students missing psychological test
- Available to all authenticated roles

### Backup & Restore *(super_admin only)*
- **Manual backup** — export the full database to a timestamped JSON file
- **Scheduled backup** — configurable daily or weekly automatic backup at a set time
- **Configurable retention** — auto-purge backup files older than N days
- **Restore** — import from any JSON backup file with full validation before applying
- Backup file browser with per-file restore
- All imports run inside a database transaction; malformed or incompatible files are rejected

### User Management *(super_admin only)*
- Create and manage `super_admin`, `counselor`, and `staff` accounts
- Activate/deactivate users
- Change passwords per user

---

## Security

| Concern | Implementation |
|---|---|
| Password storage | SHA-256 + random 32-byte salt per user (`PasswordHasher`) |
| Brute force | Account locked after 5 failed login attempts |
| Role enforcement | `super_admin` gate on Backup and User Management screens |
| Backup import | Version check + required field validation + transaction rollback on error (`JsonSanitizer`) |
| Input validation | All forms validated before persistence (`Validators`) |

---

## Tech Stack

| Layer | Technology |
|---|---|
| UI Framework | Flutter 3.x (Web, Windows, Linux) |
| State Management | Riverpod 2 (`NotifierProvider`, `FutureProvider`) |
| Navigation | go_router 14 (auth redirect via `refreshListenable`) |
| Local Database | Drift 2 (SQLite / IndexedDB on web) |
| Remote Backend | Supabase (optional, switchable at runtime) |
| Charts | fl_chart |
| Data Tables | data_table_2 (full-width, responsive) |
| Typography | Google Fonts (Inter) |
| File Operations | file_picker, path_provider |
| Logging | logger |

---

## UI & Responsive Design

The app uses a **responsive shell** with a breakpoint at 768px:

| Screen width | Layout |
|---|---|
| ≥ 768px (desktop/tablet) | 220px white sidebar + content area |
| < 768px (mobile) | Top AppBar + bottom `NavigationBar` |

**Theme** follows the same design system as the companion [Attendance Tracker](https://github.com/Resty_Dev/attendance_tracker) project:
- Color palette: Indigo primary `#4F46E5`, Emerald success, Amber warning, Red danger
- Material 3, flat cards with `#E2E8F0` borders (no elevation)
- All tables expand to full available width and scroll horizontally only on narrow screens

---

## Architecture

Clean Architecture with feature-first folder structure:

```
lib/
├── main.dart
├── app.dart
├── injection_container.dart       # Riverpod providers (DB, data sources)
│
├── core/
│   ├── config/                    # DbConfigProvider (SQLite ↔ Supabase toggle)
│   ├── constants/                 # AppConstants, RoleConstants, CasScale…
│   ├── errors/                    # Failure types
│   ├── router/                    # go_router config + auth redirect
│   ├── theme/                     # AppTheme (Material 3, Inter font)
│   ├── utils/                     # Validators, PasswordHasher, DateFormatter,
│   │                              #   JsonSanitizer, AppLogger
│   └── widgets/                   # AppShell (responsive sidebar/bottom nav),
│                                  #   GisPaginatedTable (DataTable2),
│                                  #   FilterBar, SearchField, StatCard
│
├── database/
│   ├── app_database.dart          # Drift database + seed (admin/Admin@123)
│   └── tables/                    # 9 Drift table definitions
│       ├── users_table.dart
│       ├── students_table.dart
│       ├── psychological_tests_table.dart
│       ├── counseling_sessions_table.dart
│       ├── cumulative_records_table.dart
│       ├── academic_records_table.dart
│       ├── backup_settings_table.dart
│       ├── audit_logs_table.dart
│       └── medical_history_table.dart
│
└── features/
    ├── auth/                      # Login screen, AuthNotifier, session state
    ├── students/                  # List, form (5 tabs), detail view, medical history
    ├── psychological/             # Test list, form, CAS filtering
    ├── counseling/                # Session list, form, follow-up tracking
    ├── archive/                   # Archived student list + restore
    ├── monitoring/                # Status monitoring (4 category tabs)
    ├── backup/                    # Export, import, scheduler, settings
    ├── users/                     # User CRUD, password change
    └── dashboard/                 # Stats + CAS chart + follow-ups
```

Each feature follows: `domain/entities` → `data/datasources` → `presentation/providers` + `presentation/screens`.

---

## Database Schema

| Table | Purpose |
|---|---|
| `users` | System accounts with hashed credentials and role |
| `students` | Student profiles (personal, academic, family, emergency, profile image URL) |
| `medical_history` | Per-student illnesses, medications, allergies, and conditions |
| `psychological_tests` | Test records with CAS scale results |
| `counseling_sessions` | Session records with follow-up tracking |
| `cumulative_records` | Cumulative form submission status per student |
| `academic_records` | GWA and probationary status per semester |
| `backup_settings` | Backup schedule config and last run status |
| `audit_logs` | Schema for future audit trail (created, not yet populated) |

> **Schema version 2** — existing databases are automatically migrated on first run.

---

## Getting Started

### Prerequisites

- Flutter SDK `>=3.10.0`
- Chrome (for web), or Windows 10/11 / Linux (for desktop)

### Run

```bash
git clone <repo>
cd guidance_information_system
flutter pub get
dart run build_runner build --delete-conflicting-outputs

# Web
flutter run -d chrome

# Desktop
flutter run -d windows
flutter run -d linux
```

### Default Login

| Field | Value |
|---|---|
| Username | `admin` |
| Password | `Admin@123` |

> Change this immediately after first login via **User Management → Change Password**.

### Build release

```bash
flutter build web --release
flutter build windows --release
```

The web build outputs to `build/web/`.
The Windows executable is at `build/windows/x64/runner/Release/`.

---

## Backend: Local SQLite vs Supabase

GIS ships with **local SQLite** (via Drift / IndexedDB on web) by default — no server required. To switch to **Supabase** for multi-device/cloud access:

### 1. Create Supabase project

Go to [supabase.com](https://supabase.com) → create a project → copy the Project URL and Anon Key.

### 2. Run the SQL schema

In your Supabase project → **SQL Editor** → paste and run the schema from
**Settings screen → Supabase SQL Schema** (copy button provided in-app).

### 3. Configure credentials

Log in as `super_admin` → **Settings** (sidebar) → enter URL and Anon Key → **Save & Validate** → toggle **Use Supabase (Remote)** on.

### Optional: .env file

Create a `.env` file in the project root (already listed in `.gitignore`):

```dotenv
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=eyJh...
```

Credentials in `.env` are used as defaults on app startup and can be overridden from the Settings screen.

> Backup & Restore always uses **local file storage** regardless of the active backend.

---

## Backup File Format

Backups are plain JSON files named `gis_backup_YYYYMMDD_HHmmss.json` and stored in `Documents/gis_backups/` by default (configurable).

```json
{
  "version": "1.0",
  "exportedAt": "2026-04-16T10:00:00",
  "users": [...],
  "students": [...],
  "psychologicalTests": [...],
  "counselingSessions": [...],
  "cumulativeRecords": [...],
  "academicRecords": [...]
}
```

Import validates the `version` field and all required top-level keys before touching the database. Data is merged (upsert by ID) inside a single transaction — a corrupt or invalid file leaves the database unchanged.

---

## License

For portfolio and educational use.
