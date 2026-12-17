import 'package:tdlib2/src/client/platform/io/drain_budget.dart';
import 'package:test/test.dart';

void main() {
  group('shouldStopDraining', () {
    test('continues below both the time budget and the event cap', () {
      expect(shouldStopDraining(processed: 1, elapsed: Duration.zero), isFalse);
      expect(
        shouldStopDraining(
          processed: maxEventsPerDrain - 1,
          elapsed: drainBudget - const Duration(milliseconds: 1),
        ),
        isFalse,
      );
    });

    test('stops when the time budget is exhausted, even for one event', () {
      // A single huge payload cannot be preempted mid-parse, but the pass
      // must stop right after it instead of parsing the rest of the queue.
      expect(shouldStopDraining(processed: 1, elapsed: drainBudget), isTrue);
      expect(
        shouldStopDraining(
          processed: 3,
          elapsed: drainBudget + const Duration(seconds: 1),
        ),
        isTrue,
      );
    });

    test('stops at the event cap even inside the time budget', () {
      expect(
        shouldStopDraining(
          processed: maxEventsPerDrain,
          elapsed: Duration.zero,
        ),
        isTrue,
      );
    });

    test('does not stop before the first event on elapsed time alone', () {
      // The drain loop checks the predicate only after dispatching an
      // event; elapsed time accumulated before the first receive returns
      // (for example while the isolate was descheduled) must not turn
      // into a zero-event pass that reschedules forever.
      expect(
        shouldStopDraining(
          processed: 0,
          elapsed: drainBudget + const Duration(seconds: 30),
        ),
        isFalse,
      );
    });
  });

  test('budget constants leave frame slots during a storm', () {
    // One budget of work plus the backlog delay must occupy less than a
    // 16ms frame, so several passes can interleave with painting.
    expect(
      drainBudget + drainBacklogDelay,
      lessThan(const Duration(milliseconds: 16)),
    );
    expect(drainBudget, greaterThan(Duration.zero));
    expect(maxEventsPerDrain, greaterThan(0));
  });
}
