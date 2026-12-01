# Dead Ends & Investigation Notes

Read before starting a session. Append when stuck after 10+ tool calls with no progress.

Lifecycle: **Active** -> **Resolved** (prefix with RESOLVED + date once understood) -> delete after 20+ sessions.

## Entry format

## <Subsystem or Function Name>
- **Tried**: what approach was attempted
- **Failed because**: root cause of failure
- **Better approach**: what to do instead
- **Session**: NNN

## RESOLVED 2026-11-24: title screen renders as garbage
- **Tried**: rendering at end of vblank
- **Failed because**: $5000 bit 7 (CHR split at line 128) is temporarily clear during far calls in NMI
- **Better approach**: sample mapper state at the end of the visible frame (tools/emu now does)
- **Session**: 001

## RESOLVED 2026-11-24: pointer tables that look truncated
- **Tried**: ending a dialogue table at the first pointer below 8000
- **Failed because**: unused ids are stored as 0000 or ASCII 30 30 mid-table; set 13 decoded 1 of 173 strings
- **Better approach**: skip them; end at the lowest string address. Audit unreferenced bytes to catch this
- **Session**: 001
