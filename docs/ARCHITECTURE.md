
# Architecture

- **Flutter app**: UI, storage, business logic.
- **Widget bridge**: Flutter writes compact JSON to shared storage.
- **iOS WidgetKit** + **App Intents**: reads JSON, renders S/M/L widgets.
- **Android Glance**: reads JSON, renders widgets, handles actions.
- **Testing**: unit (logic), widget (UI), integration (widget bridge), golden (visual).
