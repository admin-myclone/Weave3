Refactor Pulse initialization and improve dispatch reliability.

1. In `packages/pulse/lib/pulse.dart`
   • Change `init()` to `Future<void> init()` and configure `BackgroundGeolocation.ready` inside it (remove redundant ready block later in file).
   • Start the plugin if not enabled.
   • Move the immediate `getCurrentPosition` call **after** the listeners and use `await`.
   • Add `age` to motion-change log payload and adjust timestamp conversion by subtracting `location.age`.
   • Remove redundant fields (`samples`, `persist`, `timeout`) from the initial position request.
   • Bump log level to `LOG_LEVEL_VERBOSE` and enable `debug`.

2. In `lib/lifecycle/app_lifecycle.dart`
   • Await `Pulse.instance.init()` since it is now async.

3. In `lib/dispatcher/dispatcher.dart`
   • Prevent concurrent-modification crash by iterating over a copied list of `noEchoPaths` (use `toList()`).

4. In `packages/pulse/lib/widgets/pulse_visualizer.dart`
   • Remove noisy trace log for history updates.

5. Cleanup Position Manager package
   • Update logic in `position_manager.dart`, `position_grouper.dart`, and `position_group.dart` to work with new Pulse flow.
   • Delete obsolete `src/position_ext.dart`.

No HTTP endpoints are configured; BackgroundGeolocation persists locations per default DB rules.
