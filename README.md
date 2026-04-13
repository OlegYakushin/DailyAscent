# Daily Ascent

Daily Ascent is a SwiftUI habit tracker focused on calm daily check-ins, streak visibility, and lightweight reflection.

The app lets users:
- define repeatable goals
- review daily completion in a calendar
- visualize consistency on the Progress screen
- track streaks and simple usage stats
- enable optional evening reminders

## Visual Direction

This version uses a moody alpine palette:
- deep teal night backgrounds
- warm amber accents
- soft mint highlights for success states
- layered mountain-inspired surfaces and shadows

## Project Structure

The source is organized by responsibility:

```text
DailyAscent/
  App/
  Core/Utilities/
  Data/Stores/
  Features/
    Calendar/
    Goals/
    Onboarding/
    Profile/
    Progress/
    Settings/
  Models/
  Shared/Components/
  ViewModels/
```

## Run Locally

1. Open [DailyAscent.xcodeproj](/Library/XCODEprojects/habittracker/DailyAscent.xcodeproj/project.pbxproj:1) in Xcode.
2. Select the `DailyAscent` target.
3. Run on an iPhone simulator with iOS 15 or newer.

## Notes

- Data is stored locally in the app documents directory.
- Notification reminders are optional and requested during onboarding.
- Privacy Policy and Terms URLs currently point to placeholder links in [SettingsView.swift](/Library/XCODEprojects/habittracker/DailyAscent/Features/Settings/SettingsView.swift:1) and should be replaced before release.
