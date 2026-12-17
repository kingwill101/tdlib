# Changelog

## 1.8.72

- Add `SharedClientManager` so several handles can share one TDLib client per `database_directory`, and fail immediately with a clear error when a second plain client targets a directory already in use in the same process instead of waiting on TDLib's binlog lock.
- Time-box the receive drain (4ms budget, delayed backlog rescheduling) so update storms cannot monopolize the calling isolate, and document when to prefer `send()` over synchronous `execute()`.

## 1.8.71

- Update TDLib bindings to v1.8.71 and bundle TDLib for all eight targets in the pub package using `native_prebuilt` 0.6.1.
- Fix the update tool so it refreshes the TDLib source pins automatically.

## 1.8.65

- fix: Resolve incorrect abi naming that caused native assets to resolve the incorrect dynamic libraries
- `native_prebuilt` 0.4.0.

## 1.8.64

- Rename the published package to `tdlib2` for pub.dev.
- Publish the latest TDLib 1.8.64 bindings and native prebuilts.
- Keep source fallback and native prebuilt resolution aligned with `native_prebuilt` 0.3.0.
