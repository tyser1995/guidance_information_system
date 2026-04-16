# Guidance Information System (GIS)

A **Decision Support System (DSS)** for the College of Computer Studies Guidance Services Center, built with Flutter for Windows and Linux desktops. Designed to digitize and streamline student profiling, psychological assessment tracking, counseling management, and data archiving.

> Based on research conducted at Central Philippine University — Guidance Services Center.

---

## Features

### Student Management
- Full CRUD with tabbed form (Personal, Academic, Family, Other)
- Paginated table (15 records/page) with live search and 6 filters: college, student type, status, cumulative record status, and psych test status
- Student detail view showing profile, family background, linked psych tests, and counseling history
- Track freshmen, transferees, shiftees, and returning students
- Flag students missing cumulative records or psychological tests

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
| UI Framework | Flutter 3.x (Windows, Linux) |
| State Management | Riverpod 2 (`NotifierProvider`, `FutureProvider`) |
| Navigation | go_router 14 |
| Local Database | Drift 2 (SQLite via `sqlite3_flutter_libs`) |
| Charts | fl_chart |
| Typography | Google Fonts (Inter) |
| File Operations | file_picker, path_provider |
| Logging | logger |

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
│   ├── constants/                 # AppConstants, RoleConstants, CasScale…
│   ├── errors/                    # Failure types
│   ├── router/                    # go_router config + auth redirect
│   ├── theme/                     # AppTheme (Material 3)
│   ├── utils/                     # Validators, PasswordHasher, DateFormatter,
│   │                              #   JsonSanitizer, AppLogger
│   └── widgets/                   # AppShell (nav rail), GisPaginatedTable,
│                                  #   FilterBar, SearchField, StatCard
│
├── database/
│   ├── app_database.dart          # Drift database + seed (admin/Admin@123)
│   └── tables/                    # 8 Drift table definitions
│       ├── users_table.dart
│       ├── students_table.dart
│       ├── psychological_tests_table.dart
│       ├── counseling_sessions_table.dart
│       ├── cumulative_records_table.dart
│       ├── academic_records_table.dart
│       ├── backup_settings_table.dart
│       └── audit_logs_table.dart
│
└── features/
    ├── auth/                      # Login screen, AuthNotifier, session state
    ├── students/                  # List, form (4 tabs), detail view
    ├── psychological/             # Test list, form, CAS filtering
    ├── counseling/                # Session list, form, follow-up tracking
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
| `students` | Student profiles (personal, academic, family, emergency) |
| `psychological_tests` | Test records with CAS scale results |
| `counseling_sessions` | Session records with follow-up tracking |
| `cumulative_records` | Cumulative form submission status per student |
| `academic_records` | GWA and probationary status per semester |
| `backup_settings` | Backup schedule config and last run status |
| `audit_logs` | Schema for future audit trail (created, not yet populated) |

---

## Getting Started

### Prerequisites

- Flutter SDK `>=3.10.0`
- Windows 10/11 or Linux (desktop support enabled)

### Run

```bash
git clone <repo>
cd guidance_information_system
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run -d windows
```

### Default Login

| Field | Value |
|---|---|
| Username | `admin` |
| Password | `Admin@123` |

> Change this immediately after first login via **User Management → Change Password**.

### Build release

```bash
flutter build windows --release
```

The executable is output to `build/windows/x64/runner/Release/`.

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
