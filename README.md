# Wolf Creek Dam — Reservoir Optimization Dashboard

A Flutter web application for visualizing and analyzing reservoir simulation data for the Wolf Creek Dam (1987). The dashboard presents optimization results from adaptive simulation modeling, helping engineers and researchers understand dam operations under various conditions.

**Live site:** [https://subashpoudel1999.github.io/reservoir-opt/](https://subashpoudel1999.github.io/reservoir-opt/)

---

## Features

- **Guide Curve** — Interactive chart showing elevation vs. discharge relationships for both baseline and adaptive simulation runs
- **Metrics** — Key performance indicators including days at full hydropower output, minimum flow compliance, reservoir elevation, and total energy generation
- **Data Table** — Full daily simulation records in tabular form, sortable and scrollable

## Data

The app loads two CSV datasets from the `assets/data/` directory:

| File | Description |
|------|-------------|
| `7_Wolf_Creek_1987_Reservoir_Simulation.csv` | Standard reservoir simulation (1987) |
| `8_Wolf_Creek_1987_Adaptive_Simulation.csv` | Adaptive optimization simulation (1987) |

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Flutter (Dart) |
| Charts | fl_chart ^0.68.0 |
| Data parsing | csv ^6.0.0 |
| Hosting | GitHub Pages (via GitHub Actions) |

## Local Development

**Prerequisites:** Flutter SDK >= 3.0.0

```bash
# Clone the repo
git clone https://github.com/subashpoudel1999/reservoir-opt.git
cd reservoir-opt

# Install dependencies
flutter pub get

# Run in Chrome (web)
flutter run -d chrome

# Build for web
flutter build web --release --base-href /reservoir-opt/
```

## Deployment

Deployment is fully automated. Every push to the `main` branch triggers the GitHub Actions workflow (`.github/workflows/deploy.yml`), which:

1. Builds the Flutter web app with the correct base href
2. Publishes the `build/web/` output to GitHub Pages

No manual steps needed — just push and the site updates automatically.

## Project Structure

```
reservoir_opt/
├── lib/
│   ├── main.dart                  # App entry point & navigation
│   ├── models/
│   │   ├── metrics.dart           # ReservoirMetrics data model
│   │   └── simulation_record.dart # Daily simulation record model
│   ├── screens/
│   │   ├── guide_curve_screen.dart
│   │   ├── metrics_screen.dart
│   │   └── simulation_table_screen.dart
│   └── services/
│       └── csv_loader.dart        # Asset CSV loader
├── assets/data/                   # Simulation CSV datasets
├── web/                           # Flutter web entry point & PWA config
└── .github/workflows/deploy.yml  # CI/CD -> GitHub Pages
```

## License

This project is for research and educational purposes related to reservoir optimization at Wolf Creek Dam.
