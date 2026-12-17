/// Maximum wall-clock time one receive-drain pass may spend parsing and
/// dispatching events on the calling isolate before yielding.
///
/// JSON decoding and `toTdObject` run on the same isolate that receives
/// events — in a Flutter app that is the UI isolate. Bounding a pass by
/// time (not just by event count) keeps a burst of large updates, such as
/// a download storm of `updateFile` events, from monopolizing frames:
/// after the budget is exhausted the remainder of the queue is drained on
/// a later pass. A single event cannot be preempted, so one pass always
/// processes at least the first ready event.
const Duration drainBudget = Duration(milliseconds: 4);

/// Hard cap on events per drain pass, as a safety net for very small
/// events that would otherwise let a pass spin indefinitely inside a
/// single 4ms budget window being repeatedly undercut by fast parses.
const int maxEventsPerDrain = 64;

/// Delay before a backlog pass is scheduled. Yielding briefly instead of
/// re-queueing immediately guarantees the event loop gets slots for frame
/// callbacks and other timers between passes of an update storm.
const Duration drainBacklogDelay = Duration(milliseconds: 4);

/// Whether a drain pass that already processed [processed] events in
/// [elapsed] time should stop and reschedule the rest of the queue.
bool shouldStopDraining({required int processed, required Duration elapsed}) =>
    processed >= maxEventsPerDrain || (processed > 0 && elapsed >= drainBudget);
