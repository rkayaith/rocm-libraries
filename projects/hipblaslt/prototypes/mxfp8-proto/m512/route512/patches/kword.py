import struct, glob, sys
for d in sys.argv[1:]:
    k = open(glob.glob(d + '/caps/*/kernarg.bin')[0], 'rb').read()
    print(d, hex(struct.unpack_from('<I', k, 8)[0]))
