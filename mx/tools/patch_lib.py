# Vá file CRLF: chuẩn hóa về LF, mỗi mẫu cũ phải xuất hiện đúng 1 lần, ghi lại bằng CRLF.
import sys
def patch(path, edits):
    raw = open(path, 'rb').read()
    txt = raw.decode('utf-8')
    assert '\r\n' in txt and '\n' not in txt.replace('\r\n', ''), path + ': khong phai CRLF thuan'
    s = txt.replace('\r\n', '\n')
    for old, new in edits:
        n = s.count(old)
        assert n == 1, "%s: mau xuat hien %d lan: %r" % (path, n, old[:70])
        s = s.replace(old, new)
    open(path, 'wb').write(s.replace('\n', '\r\n').encode('utf-8'))
