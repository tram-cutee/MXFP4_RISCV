# Doc file ELF, tach thanh imem.hex (dia chi < 0x10000) va dmem.hex (0x10000..0x1FFFF)
import struct, sys
elf = open(sys.argv[1], 'rb').read()
out_dir = sys.argv[2]
assert elf[:4] == b'\x7fELF' and elf[4] == 1
e_phoff, = struct.unpack_from('<I', elf, 0x1C)
e_phentsize, e_phnum = struct.unpack_from('<HH', elf, 0x2A)
imem = bytearray(); dmem = bytearray()
def put(buf, off, data):
    if len(buf) < off + len(data): buf.extend(b'\0' * (off + len(data) - len(buf)))
    buf[off:off+len(data)] = data
for i in range(e_phnum):
    p_type, p_off, p_va, p_pa, p_fsz, p_msz, p_fl, p_al = struct.unpack_from('<8I', elf, e_phoff + i*e_phentsize)
    if p_type != 1 or p_fsz == 0: continue
    data = elf[p_off:p_off+p_fsz]
    if p_va < 0x10000: put(imem, p_va, data)
    elif p_va < 0x20000: put(dmem, p_va - 0x10000, data)
    else: sys.exit('dia chi ngoai vung nho: 0x%x' % p_va)
for name, buf in (('imem.hex', imem), ('dmem.hex', dmem)):
    buf += b'\0' * (-len(buf) % 4)
    with open(out_dir + '/' + name, 'w') as f:
        for k in range(0, len(buf), 4):
            f.write('%08x\n' % struct.unpack_from('<I', buf, k))
    print(name, len(buf)//4, 'word')
