# The bug iron law

Never edit code to fix a bug before you can state its root cause with a file and line and have evidence for it.

## Loop

1. **Capture before-evidence.** Run the failing command (test, script, request). Save command and output; this is the proof you will rerun. If there is no automated repro, write the smallest one first (a failing test is ideal).
2. **Confirm the root cause.** Use a diagnosis from {{ref:debug/references/diagnosis.md}} or produce one now. One sentence: "X happens because Y at path:line".
3. **Plan the smallest change** that removes Y. Check the blast radius: other callers, same pattern elsewhere. Fix all instances of the same defect, not unrelated ones.
4. **Write the regression test first** when feasible. Run it; it must fail for the stated reason.
5. **Apply the fix.** Keep unrelated formatting and code untouched.
6. **Rerun the before-command.** It must now pass. Then run the narrowest wider check (the test file, the package), and the full suite/typecheck/lint if a shared contract changed.
7. **Record after-evidence** next to the before-evidence.

## Attempt counter

Count each attempt that did not turn the before-command green. At three:

- Stop editing.
- Write down: what each attempt assumed, what it showed, why it failed.
- Ask whether the cause is architectural (wrong boundary, shared state, wrong abstraction). Propose the options and let the user choose; do not start a rewrite on your own.

## Do not

- Mask: swallowing errors, adding retries or sleeps, loosening types, `skip` on a test.
- Rewrite the test to match the broken behaviour.
- Fix a second bug in the same commit without saying so.
- Claim success from a green run that did not include the before-command.
