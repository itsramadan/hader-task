# Hader – Booking Screen

Flutter implementation of the Hader booking screen. Only the **Visit Days** section is API-driven: it loads the available days for the selected **Start Date**. All other sections are static, as allowed by the brief.

**Download APK:** [Hader Task.apk](https://drive.google.com/file/d/1tqVKPXQSiHpZAk2hNZ_1G4zltFYkkrj4/view?usp=sharing)

---

## Run

```bash
flutter pub get
flutter run
```

---

## How it works

- Picking a start date sends a new `GET /ResourceAvilability/GetAvilableSlots` request with `StartDate` (`YYYY-MM-DD`). All other query values are fixed as in the Postman collection.
- Only the returned days are shown, each as a card with its weekday and date (display format is separate from the request format).
- The section has clear **loading**, **empty** and **error** states.
- Changing the date refreshes the list; the request is visible in the console via the network logger.

**Stack:** `flutter_bloc` · `dio` · `flutter_screenutil` · `intl`

---

## Structure

```
lib/
├── app_config/      # Base URL, endpoints, bloc providers
├── core/            # Shared bloc events & states
├── network/         # Dio client, logger, safe JSON transformer
├── features/booking/
│   ├── bloc/        # AvailableSlotBloc (API) · BookingBloc (static UI state)
│   ├── model/       # Available slot response model
│   ├── repo/        # GetAvilableSlots request
│   ├── view/        # Booking screen
│   └── widgets/     # One widget per section of the screen
├── main_widgets/    # Reusable UI (buttons, cards, loading, empty, date field)
├── helper/          # Colors, text styles, constants
├── navigation/      # Navigator & routes
└── utility/         # Date formatting helpers
```

Flow: **Widget → Bloc → Repo → Network → API**, and the bloc emits `Loading` / `Done` / `Empty` / `Error` back to the UI.
