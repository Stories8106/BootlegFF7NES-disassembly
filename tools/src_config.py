"""src_config.py: hand-collected facts the tracer (trace_code.py) and source generator (make_src.py) need.
Every entry is something the code does that a straight recursive trace cannot see."""

CODE_BANKS={0x00,0x01,0x02,0x03,0x04,0x09,0x0E}| set(range(0x40))   # vectors/boot stub exist in every bank

# (bank, addr, why): entry points reached only indirectly (from RAM stubs, other banks, pushed addresses)
ENTRIES=[(b,0xFFC0,'boot stub') for b in range(0x40)]+[
    (0x00,0x8000,'entry: Reset (from 02:EA86 stub)'),
    (0x04,0x8000,'entry'),(0x04,0x8003,'entry: battle'),
    (0x0E,0x8000,'entry: field menu'),(0x0E,0x8003,'entry'),(0x0E,0x8006,'entry: shop'),(0x0E,0x8009,'entry: title'),
    (0x09,0xF000,'called by 04:FF30 after switching to bank 09'),
]

# jump tables: (bank, addr, count, kind) kind 'w' = 16-bit pointers, 'w-1' = RTS-style (pointer+1 is the target),
# 'lohi:HHHH' = low bytes at addr, high bytes at HHHH (append '-1' for RTS-style)
TABLES=[
    (0x00,0x9C11,128,'w'),(0x00,0x9D11,38,'w'),       # per-map field code, maps 00-7F / 80-A5 (FieldLoop 9BEB)
    (0x02,0xA16B,128,'w'),(0x02,0xA26B,38,'w'),       # per-map entry code (A128)
    (0x02,0xA326,128,'w'),(0x02,0xA426,38,'w'),       # per-map arrival code (A2FB)
]

FARCALL=set()          # (bank, addr) JSR targets that switch banks (followed in the other bank, not here)
NORET=set()            # (bank, routine) whose JSR never returns to the next byte (inline data / pops return)
NORET_ANY=set()
STOP=set()             # (bank, addr) instruction after which flow does not fall through
SWITCH_CONTINUES=set() # (bank, addr) bank-register writes after which execution continues in this same bank
ALLOW_UNOFFICIAL=set()
GUESS_BANKS={0x00,0x02,0x03,0x04,0x0E}  # where trace_code.guess() may call an unreferenced run code # (bank, addr) unofficial opcodes known to run

# code copied to RAM and run there: (bank, ROM source, RAM destination, max bytes, RAM entry points).
# Only the bytes a trace from the entries reaches are disassembled at the RAM address.
RELOC=[(b,0xFFE7,0x0400,0x19,[0x0400]) for b in range(0x40)]+[   # boot stub (every bank): its copy loop is at FFDB
    (0x00,0xEF6F,0x0400,0x100,[0x0400]),           # LoadHeader, copied by LoadMapHeader EF60
    (0x00,0xF0AB,0x0100,0x60,[0x100,0x110,0x120,0x130,0x140,0x150]),   # far-read stubs, copied by F09D
    (0x00,0xF174,0x06D0,0x10,[0x06D0]),            # SetBankA \
    (0x00,0xF181,0x06E0,0x10,[0x06E0]),            # SetBank   } InstallBankSwitch F10B
    (0x00,0xF18A,0x06F0,0x10,[0x06F0]),            # SetBank0 /
    (0x00,0xF140,0x0400,0x34,[0x0400]),            # copies 01:F800-FDFF to 6800 (F10B)
    (0x00,0xF455,0x0400,0x0E,[0x0400]),            # CallBattle trampoline (F441)
    (0x00,0xF477,0x0400,0x0E,[0x0400]),            # CallTitle (F463)
    (0x00,0xF4C2,0x0400,0x0E,[0x0400]),            # shop (F4AE)
    (0x00,0xF532,0x0400,0x0E,[0x0400]),            # field menu (F51E)
    (0x01,0xF800,0x6800,0x600,[0x6800]),           # UploadMap
    (0x02,0xEA86,0x0400,0x10,[0x0400]),            # back to bank 00 (EA78)
    (0x02,0xEB04,0x0400,0x10,[0x0400]),            # battle from bank 02 (EAF8)
    (0x03,0x9349,0x0400,0x100,[0x0400]),           # copied by 913D
    (0x04,0x96D3,0x0400,0x100,[0x0400]),           # 96C7
    (0x04,0xF25A,0x0400,0x100,[0x0400]),           # return to caller (F249)
    (0x04,0xF27C,0x0400,0x100,[0x0400]),           # F270
    (0x0E,0xDE1E,0x0400,0x100,[0x0400]),           # return to bank 00 (DE12)
    (0x0E,0xDE5C,0x0400,0x100,[0x0400]),           # DE50
]

# high bytes of pointers whose low byte the code computes (index * record size), so the table must start on a page:
# (bank, address of the immediate, target bank, target, why). make_src writes #>Label and .assert <Label = 0
POINTER_HI=[
    (0x04,0x89EF,0x0F,0x8300,'04:89EE: 0F:8300 + 16 * $0D (enemy graphics records, read through the far-read stub)'),
    (0x0E,0x8B19,0x06,0x8000,'0E:8B18: 06:8000 + 2 * $6A (menu text groups, far read)'),
    (0x0E,0x8F0B,0x06,0x8000,'0E:8F0A: 06:8000 + 2 * $6A (menu text groups, far read)'),
]
