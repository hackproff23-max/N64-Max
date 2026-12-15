import struct, glob, sys

def patch(path):
    b = bytearray(open(path, "rb").read())
    if b[:4] != b"\x7fELF" or b[4] != 1 or b[5] != 1:
        return "ignorado (nao e ELF 32-bit little-endian)"
    phoff = struct.unpack_from("<I", b, 0x1C)[0]
    phentsize, phnum = struct.unpack_from("<HH", b, 0x2A)
    dyn = None
    loads = []
    for i in range(phnum):
        o = phoff + i * phentsize
        p_type, p_off, p_va, p_pa, p_fsz, p_msz, p_flags, p_al = struct.unpack_from("<8I", b, o)
        if p_type == 2:
            dyn = (p_off, p_fsz)
        elif p_type == 1:
            loads.append((o, p_flags))
    if dyn is None:
        return "sem secao dynamic"
    off, size = dyn
    found = False
    for o in range(off, off + size, 8):
        tag, val = struct.unpack_from("<II", b, o)
        if tag == 0:
            break
        if tag == 22:
            struct.pack_into("<II", b, o, 0x60000000, 0)
            found = True
        elif tag == 30 and (val & 4):
            struct.pack_into("<II", b, o, tag, val & ~4)
            found = True
    if not found:
        return "sem text relocations (nada a fazer)"
    for o, fl in loads:
        if fl & 1:
            struct.pack_into("<I", b, o + 24, fl | 2)
    open(path, "wb").write(b)
    return "CORRIGIDO"

files = sorted(glob.glob("lib/armeabi-v7a/*.so"))
if not files:
    sys.exit("ERRO: rode na raiz do N64-Max")
for f in files:
    print(f, "->", patch(f))
