# OhClock

A simple yet flexible iOS clock app where you can customize the time unit. Perfect for time tracking with Pomodoro-style functionality.

## Features

- **Variable Time Units**: Change how an hour is divided (down to 30-minute units)
- **Simple UI**: Monochrome digital display
- **Pomodoro-like**: Built-in time tracking capability
- **Clean & Focused**: Minimal feature set, maximum usability

## Tech Stack

- **Language**: Swift
- **UI Framework**: SwiftUI
- **Minimum iOS Version**: 15.0+

## Project Structure

```
OhClock/
├── OhClock/                 # Main app target
│   ├── App/                 # App entry point & main views
│   ├── Features/            # Feature modules
│   │   ├── Clock/          # Clock display logic
│   │   ├── Timer/          # Timer/Pomodoro logic
│   │   └── Settings/       # Settings & time unit config
│   ├── Models/             # Data models
│   ├── Utils/              # Helpers & utilities
│   └── Resources/          # Assets, fonts, etc.
└── OhClockTests/           # Unit tests
```

## Setup

1. **Create Xcode Project** (on Mac):
   ```bash
   open OhClock.xcodeproj
   ```

2. **Install Dependencies** (if using SPM/CocoaPods):
   ```bash
   # CocoaPods
   pod install
   
   # Or use Swift Package Manager built into Xcode
   ```

3. **Build & Run**:
   - Select simulator or device
   - Press ⌘R

## Development Stages

- [ ] Stage 1: Basic app structure & navigation
- [ ] Stage 2: Clock display UI
- [ ] Stage 3: Time unit configuration feature
- [ ] Stage 4: Timer/Pomodoro functionality
- [ ] Stage 5: Polish & testing

## Notes

- Keep functionality minimal and focused
- Prioritize clean, intuitive UI
- No OS-level features (battery indicator, etc.) - browser/web limitations don't apply here
