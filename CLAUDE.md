# OhClock Development Guide

## Project Overview

OhClock is a simple yet flexible iOS clock app where users can customize how time is measured. It features a monochrome digital display and Pomodoro-like functionality with variable time units.

## Key Characteristics

- **Philosophy**: Keep features minimal and focused. Simplicity is a feature.
- **Design**: Monochrome digital UI, clean and minimal
- **Tech**: SwiftUI + Combine on iOS 15+
- **No OS APIs**: No battery display, location, or system-level features

## Development Stages

### Stage 1: Basic Structure ✓ (COMPLETE)
- [x] Project folder structure
- [x] Core models (TimeUnit, ClockTime, AppSettings)
- [x] App entry point
- [x] Tab navigation (Clock + Settings)
- [x] Basic ClockView & SettingsView

### Stage 2: Clock Display UI (NEXT)
- [ ] Improve clock display aesthetics
- [ ] Add analog/digital toggle (optional)
- [ ] Ensure monochrome styling
- [ ] Responsive design

### Stage 3: Time Unit Configuration
- [ ] Persist time unit selection
- [ ] Show visual representation of custom time unit
- [ ] Test all unit divisions

### Stage 4: Timer/Pomodoro
- [ ] Timer start/stop/reset controls
- [ ] Progress indication
- [ ] Notifications/alerts on completion

### Stage 5: Polish & Testing
- [ ] Unit tests
- [ ] UI/UX refinement
- [ ] Performance optimization

## File Structure

```
OhClock/
├── App/
│   ├── OhClockApp.swift         # App entry point
│   └── ContentView.swift         # Main navigation
├── Features/
│   ├── Clock/
│   │   └── ClockView.swift       # Clock display
│   ├── Timer/                    # (Not yet implemented)
│   └── Settings/
│       └── SettingsView.swift    # Time unit selection
├── Models/
│   ├── TimeUnit.swift            # Time unit enum
│   ├── ClockTime.swift           # Current time model
│   └── AppSettings.swift         # Settings management
└── Utils/                        # (To be expanded)
```

## Next Steps

1. **On Mac with Xcode**:
   - Create new iOS app project named "OhClock"
   - Replace generated files with those in this repository
   - Run on simulator or device

2. **Continue Development**:
   - Polish ClockView with better styling
   - Add Timer feature (Stage 4)
   - Test all functionality

## Notes

- Use SwiftUI only (no UIKit)
- Keep state management simple with @StateObject and @EnvironmentObject
- Use UserDefaults for persistence (no Core Data needed yet)
- Monochrome theme: black text on white background
