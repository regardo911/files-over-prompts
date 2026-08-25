<!-- SYNTHETIC. An invented PR description for an invented repository. It is written long
     on purpose: chapter 3 wants a module map out of this, and a module map needs entry
     points, a hot path and real file names to chew on. Swap in a real PR description
     when you have one. -->

# PR #12345: fix backpressure stall in the streaming pipeline

**Branch:** fix/streaming-backpressure
**Status:** open, one approval, waiting on a second
**Files changed:** 4

## What this changes

Long responses stall at roughly 64 KB and never finish. The client sees the first
chunk, then nothing, then a timeout at 30 seconds. It reproduces on any response
larger than the sink's high-water mark and it does not reproduce in tests, because the
test sink has no high-water mark set.

## Why it happens

The pipeline is three stages and the middle one never learned to wait.

`source.ts` opens the upstream connection and pushes chunks as they arrive. It exports
`openStream()`, which is the entry point everything else calls.

`pipeline.ts` is the middle. It takes chunks from the source, runs them through three
transforms (decode, filter, re-frame) and hands them to the sink. `runPipeline()` is
the export. This is where the bug is: `runPipeline()` calls `sink.write()` and ignores
the return value. Node streams return `false` from `write()` when the internal buffer
is over the high-water mark, and the caller is supposed to stop and wait for `drain`.
We never did. So the sink's buffer fills, every subsequent write is dropped on the
floor, and nothing tells the source to slow down.

`sink.ts` is the consumer. `createSink()` is the export. It sets a high-water mark of
64 KB, which is why 64 KB is the number everyone keeps reporting.

The happy path, which is most requests, is `openStream() -> runPipeline() -> sink
write -> flush`, and it never touches the buffer limit, which is why this survived
eleven months in production.

## What the fix does

`runPipeline()` now checks the return value of `sink.write()`. On `false` it pauses
the source and resumes on the sink's `drain` event. One `if` and three statements in
`pipeline.ts`, plus a `pause`/`resume` pair added to the `Source` interface so the
pipeline has something to call. The rest of the diff is the test harness.

Also adds a high-water mark to the test sink in `sink.test.ts`, which is what made the
bug invisible to the test suite in the first place.

## Known gotchas for a reviewer

1. The `drain` listener is added once per pipeline run, not once per pause. If you
   move it inside the pause branch you will leak listeners on a long stream.
2. `filter` in the transform chain can emit zero chunks for a given input chunk. The
   pause logic has to survive a write that never happens. There is a test for it.
3. The error path is not touched by this PR. If the sink errors while paused, the
   source stays paused and the request hangs until the outer timeout. That is the same
   behavior as before this change, but it is now easier to hit, and it should be a
   follow-up.

## Not in this PR

Retry on upstream disconnect. The timeout value itself. Any change to the transform
chain.
