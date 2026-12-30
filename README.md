# little-genius
# Little Genius

Little Genius is a cross-platform forest-themed learning app for children. The
current MVP includes child, parent, and administrator experiences in one
Flutter codebase.

## Included MVP experiences

- Role-based entry for children, parents, and administrators
- Child forest map with daily trail, learning, and rewards
- Interactive counting activity with positive feedback
- Parent overview for learning time, completed activities, points, and skills
- Child profile management and family settings
- Admin dashboard for family and activity totals
- Admin controls to publish, pause, or create learning activities
- Responsive layouts for mobile, tablet, desktop, and web

## Run locally

Install Flutter 3.24 or newer, then run:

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

## Production backend

The repository MVP currently uses an in-memory demonstration state, so it is
ready for UI review but is not yet persistent or multi-device secure.

Before a production launch, connect the role and data models to:

- Firebase Authentication or another identity provider
- Firestore or PostgreSQL for profiles and progress
- Firebase Storage or object storage for family artwork
- Role-based authorization enforced in the backend
- Audit logs for administrative access and content changes
- A child-safe consent and deletion workflow

Production rules should keep child accounts behind parent/guardian access,
prevent public rankings, and restrict individual-child records to authorized
staff and support needs.