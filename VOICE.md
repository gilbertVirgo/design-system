# House style: voice first

Every app I build is run by voice first and touch second. At any point I can add, change, remove or ask about anything
by speaking. Touch does everything too, and is how I check and fix what voice did.

Taken from Gain (`~/weight-gain-app/docs/redesign/assistant.md`, the fullest version) and Stint. The look of the mic is
in `DESIGN.md` ("Speak key").

## Rules
1. **Voice reaches everything.** Anything a button can do, a sentence can do, from any screen. A feature isn't done
   until it has a voice action.
2. **One mic, everywhere.** One assistant per app, one key, same behaviour on every screen. Tap: listens until you pause.
   Hold: listens until you let go. The words show live with Cancel.
3. **Act, then Undo.** The change happens at once. One message says exactly what changed ("Bent-over row set 1: 8 → 10
   reps") with Undo for 6 s; Undo reverts the whole utterance.
   **Except** what can't be undone (sending an email or invoice, paying, deleting for good): voice opens the same
   confirm a tap would, filled in, and I say or tap yes.
4. **Best guess, not questions.** Vague words ("change it to 10") apply to what's on screen or what I just did. Ask only
   when there's no sensible guess.
5. **Rambles are fine.** Pick out every item, ignore asides, a correction ("no wait, 4") wins. Reuse names that already
   exist so history carries on.
6. **Questions get answers.** "What did I do last time?" shows an answer card I dismiss. No spoken replies: screen and a
   buzz only.
7. **Never lose words.** If the assistant fails, the transcript stays, editable, with a retry. Say what went wrong in
   plain words: "isn't answering (error 502)" is not "no signal". With no signal the app does the simple commands
   itself and keeps the rest to run when back online ("From earlier: Added Protein bar").
8. **Touch second, but complete.** Everything voice made shows on screen and can be edited or removed by touch.

## How it works
1. **Capture:** on-device speech (`SFSpeechRecognizer` with on-device recognition; web: the Web Speech API, or the
   native wrapper's recogniser).
2. **Context:** send the words with what's on screen and the state an action might touch.
3. **Understand:** a server endpoint asks Claude (`claude-haiku-5-5`, structured output) for a list of **actions** from a
   fixed set. The API key never leaves the server.
4. **Check twice:** the server validates actions against the schema; the app validates again before running them.
5. **Do:** the app runs each action through the same code the buttons use, then shows one message with Undo.

## Adding a feature
- [ ] an action type in the fixed set
- [ ] a server check for it
- [ ] a handler that reuses the button's code path
- [ ] an undo (or the confirm, if it can't be undone)
- [ ] a journey: fake speech in, the screen shows the change, Undo puts it back

## Testing
A journeys script drives the app with fake speech and a stand-in for the model (a few fixed phrases → actions) and checks
the screen. Run it after any UI or assistant change. It proves what happens with a good answer, not that the model
gives one: try real speech on a device before calling it done.
