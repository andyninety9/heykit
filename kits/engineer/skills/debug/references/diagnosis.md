# Diagnosis procedure

1. **State the symptom precisely.** Expected vs actual, where, since when, how often. Pull a tracked issue's text if there is one.
2. **Reproduce.** Smallest command or input that fails. Run it, keep the output verbatim. Intermittent: run it enough times to get a rate and note what varies.
3. **Gather facts.** `git log -p` on the suspect paths, recent dependency or config changes, environment differences (OS, versions), logs around the first error.
4. **List hypotheses** (at least two when the cause is not obvious), each with a prediction: "if H1 is true, then X will be observable".
5. **Test the cheapest prediction first.** Read code, add a temporary log or assertion, run a bisect (`git bisect` when there is a known-good revision), or shrink the input. Record what each probe showed.
6. **Eliminate and confirm.** Discard hypotheses with evidence. The surviving one must explain every observation, including why it did not fail earlier.
7. **Find the root, not the symptom.** Ask "why" until the answer is a decision or a missing check in code, not a downstream effect (the null deref is not the cause; the missing validation upstream is).
8. **Measure the blast radius.** Grep for other callers of the faulty path and for the same pattern elsewhere.
9. **Clean up** every temporary probe. `git status` should show no change from debugging.

## Branch notes

- **Trace:** start from the failing line, list each frame, check inputs at each boundary, stop at the first frame where the value is already wrong.
- **CI/logs:** identify the first failing step and its first error line; diff environment and lockfile against the last green run; reproduce locally with the same command when possible. Note flaky vs deterministic.
- **Perf:** baseline numbers (time, memory, query count) with the command that produced them; profile or count; change nothing until the hotspot is shown with data. Report before/after only with measured values.
- **UI:** reproduce in the running app, note the viewport/browser, check console and network, find the component and state that renders it.

## Stop conditions

After three hypotheses disproved with no new lead, stop, summarise what is known, and ask for a missing fact or call {{agent:counsel}}. Do not drift into fixing.
