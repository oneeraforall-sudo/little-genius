# little-genius
# Little Genius

Little Genius is a lightweight, forest-themed learning app for children ages
2–6, built with Flutter for mobile, web, and desktop.

## Play experiences

- Colorful forest home with animated tactile buttons, tiny sound effects, and
  original cartoon-style emoji/vector illustrations
- Four age bands (2–3, 3–4, 4–5, and 5–6) with 10 safe home scavenger missions
  in each band, plus unlockable bonus packs
- Full-screen vertical Kids Shorts feed with original rhymes, phonics, and
  mini-stories narrated with text-to-speech; captions can be tapped to speak
- Age-filtered bilingual flashcards, Hindi phonics, guided letter tracing,
  spelling puzzles, bubble-pop and matching games, and illustrated moral stories
- A prominent Speak & Learn area with first family words for toddlers and
  interactive good-manners scenarios for older preschoolers
- Ten guided toy-play activities for ages 2–4 and ten four-step bilingual paper
  crafts for ages 4–6, with custom-drawn step illustrations
- Twelve age-tailored Daily Discovery cards
- Daily age-tailored discovery card and weekly check-in challenge
- Cartoon avatar picker, family-only storybook score board, coin rewards,
  medals, themes, and mission packs
- Parent-gated profile controls and local progress persistence using
  `shared_preferences`
- Parent-math and four-digit PIN gated Admin Panel (default PIN `1234`) for
  age-filtered custom activities, custom learning modules, and bundled Shorts
  visibility; custom lessons appear in the Learning Garden
- Admin JSON export/import, PIN changes, slower narration, and daily
  screen-time limit choices in parent controls
- No user photos, public child leaderboard, external video embeds, or 3D engine

Voice narration uses the device/browser text-to-speech service, so no recorded
media needs to be downloaded. DIY activities ask children to stay with a
grown-up and avoid hazards.

## Run locally

Install Flutter 3.38.5 to match the Android toolchain used by CI, then run:

```bash
flutter pub get
flutter run
```

Useful targets:

```bash
flutter run -d chrome
flutter run -d android
flutter run -d ios
flutter test
```

## Storage and production notes

Child nickname, age band, coins, check-ins, mission claims, avatar, and theme
are saved locally on the current device. This is not a multi-device account or
cloud backup.

Before a production launch, any optional cloud service must be parent-managed
and apply role-based authorization. Never use children's data for advertising
or expose child profiles on a public leaderboard.
