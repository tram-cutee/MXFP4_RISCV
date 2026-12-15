'use strict';
/* Tao slides_MXFP4_RISCV.pptx bang pptxgenjs theo skill pptx (.claude/skills/pptx): theme, layout, placeholder, section.
 *
 *   NODE_PATH=<node_modules co pptxgenjs> node slides/build_pptx.js
 *
 * QA tuy chon (khong co LibreOffice thi dung cach nay):
 *   QA_DIR=<dir> WIDTHS=<widths.json> node slides/build_pptx.js
 *   - WIDTHS: sinh bang slides/font_widths.py; script uoc luong chieu cao chu va canh bao khi tran khung.
 *   - QA_DIR: ghi <dir>/preview.html (cung du lieu bo cuc) de chup anh kiem tra.
 */
const fs = require('fs');
const path = require('path');
const pptxgen = require('pptxgenjs');
const { applyTheme } = require(path.resolve(__dirname, '../.claude/skills/pptx/scripts/apply_theme.js'));

const OUT = process.env.OUT || path.resolve(__dirname, '../slides_MXFP4_RISCV.pptx');
const QA_DIR = process.env.QA_DIR || '';
const WIDTHS = process.env.WIDTHS ? JSON.parse(fs.readFileSync(process.env.WIDTHS, 'utf8')) : null;

// ------------------------------------------------------------------ theme
const THEME = {
  name: 'MXFP4 Silicon', headFontFace: 'Arial', bodyFontFace: 'Arial',
  colors: { dk1: '0F1B1F', lt1: 'FFFFFF', dk2: '0F2F36', lt2: 'EAF2F1', accent1: '0A8F80', accent2: 'B86E00',
            accent3: '5B4BD5', accent4: 'C93A40', accent5: '1F6FBF', accent6: '1F8A4C', hlink: '0A8F80', folHlink: '5B4BD5' },
};
const pres = new pptxgen();
pres.layout = 'LAYOUT_WIDE';                       // 13.333 x 7.5 in
pres.theme = { headFontFace: THEME.headFontFace, bodyFontFace: THEME.bodyFontFace };
pres.title = 'MXFP4 trên RISC-V RV32I';
pres.subject = 'Mở rộng phép toán MXFP4 cho RV32I pipeline 5 tầng';
const C = pres.SchemeColor;
const PAL = { ink: [C.text1, 'dk1'], paper: [C.background1, 'lt1'], deep: [C.text2, 'dk2'], mist: [C.background2, 'lt2'],
              teal: [C.accent1, 'accent1'], amber: [C.accent2, 'accent2'], violet: [C.accent3, 'accent3'],
              rose: [C.accent4, 'accent4'], blue: [C.accent5, 'accent5'], green: [C.accent6, 'accent6'] };
const sc = (n) => PAL[n][0];
const hx = (n) => THEME.colors[PAL[n][1]];
const MONO = 'Courier New';
const W = 13.333, LM = 0.6, CW = W - 2 * LM;       // le trai va be rong noi dung

// ------------------------------------------------------------------ van ban: parse, do, doi sang pptxgenjs
function parseInline(str, P) {
  const re = /(\*\*[^*]+\*\*|`[^`]+`|\^\{[^}]*\}|_\{[^}]*\}|\[\[\w+:[^\]]+\]\])/g;
  const runs = [];
  str.split(re).forEach((tok) => {
    if (!tok) return;
    const base = { size: P.size, c: P.color, b: P.b, i: false };
    let m;
    if (tok.startsWith('**')) runs.push({ ...base, t: tok.slice(2, -2), b: true });
    else if (tok.startsWith('`')) runs.push({ ...base, t: tok.slice(1, -1), m: true });
    else if (tok.startsWith('^{')) runs.push({ ...base, t: tok.slice(2, -1), sup: true });
    else if (tok.startsWith('_{')) runs.push({ ...base, t: tok.slice(2, -1), sub: true });
    else if ((m = /^\[\[(\w+):([^\]]+)\]\]$/.exec(tok))) runs.push({ ...base, t: m[2], c: m[1], b: true });
    else runs.push({ ...base, t: tok });
  });
  return runs;
}
function norm(content, d) {
  const items = Array.isArray(content) ? content : [content];
  return items.map((it) => {
    const spec = typeof it === 'string' ? { t: it } : it;
    const P = { size: spec.size || d.size, color: spec.c || d.color, b: spec.b !== undefined ? spec.b : d.bold,
                bullet: spec.bullet !== undefined ? spec.bullet : d.bullet, align: spec.align || d.align,
                after: spec.after !== undefined ? spec.after : d.after };
    P.runs = parseInline(spec.t, P);
    return P;
  });
}
function toPptx(paras) {
  const out = [];
  paras.forEach((p, pi) => {
    p.runs.forEach((r, ri) => {
      const o = { fontSize: r.size, bold: !!r.b, italic: !!r.i, color: sc(r.c) };
      if (r.m) o.fontFace = MONO;
      if (r.sup) o.superscript = true;
      if (r.sub) o.subscript = true;
      if (ri === 0) {
        if (p.bullet) o.bullet = { indent: 14 };
        if (p.align) o.align = p.align;
        if (p.after) o.paraSpaceAfter = p.after;
      }
      if (ri === p.runs.length - 1 && pi < paras.length - 1) o.breakLine = true;
      out.push({ text: r.t, options: o });
    });
  });
  return out;
}
// Uoc luong chieu cao (inch) cua cac doan trong be rong widthIn.
function chW(ch, r) {
  const sz = r.size * (r.sup || r.sub ? 0.7 : 1);
  if (r.m) return 0.6 * sz;
  const t = WIDTHS[r.b ? 'b' : 'r'];
  return ((t[ch] !== undefined ? t[ch] : 600) / 1000) * sz;
}
function measure(paras, widthIn) {
  if (!WIDTHS) return 0;
  let total = 0;
  paras.forEach((p) => {
    const avail = (widthIn - (p.bullet ? 14 / 72 : 0)) * 72 * 0.96;   // pt, tru hao 4% cho an toan
    let lineW = 0, lineH = 0, lines = 0;
    const flush = () => { lines++; total += (lineH || p.size * 1.2) / 72; lineW = 0; lineH = 0; };
    p.runs.forEach((r) => {
      const words = r.t.split(/(?<= )/);
      words.forEach((wd) => {
        let w = 0; for (const ch of wd) w += chW(ch, r);
        const wTrim = w - (wd.endsWith(' ') ? chW(' ', r) : 0);
        if (lineW > 0 && lineW + wTrim > avail) flush();
        lineW += w; lineH = Math.max(lineH, r.size * 1.2);
      });
    });
    flush();
    total += (p.after || 0) / 72;
  });
  return total;
}

// ------------------------------------------------------------------ ghi lai de xem truoc + canh bao
const REC = [];            // moi slide: {bg, items:[]}
let cur = null;            // slide hien tai {s, rec, n}
const WARN = [];
function warn(msg) { WARN.push(`slide ${cur ? cur.n : '?'}: ${msg}`); }

// ------------------------------------------------------------------ cac ham ve
function box(x, y, w, h, o = {}) {
  const opt = { x, y, w, h, objectName: o.name };
  opt.fill = o.fill ? { color: sc(o.fill), transparency: o.fillT || 0 } : undefined;
  if (!o.fill) opt.fill = { type: 'none' };
  opt.line = o.line ? { color: sc(o.line), width: o.lw || 1, dashType: o.dash } : { type: 'none' };
  if (o.r) opt.rectRadius = o.r;
  cur.s.addShape(o.r ? pres.ShapeType.roundRect : pres.ShapeType.rect, opt);
  cur.rec.items.push({ k: 'rect', x, y, w, h, fill: o.fill && hx(o.fill), fillT: o.fillT || 0, line: o.line && hx(o.line), lw: o.lw || 1, r: o.r, dash: o.dash });
}
function ellipse(x, y, w, h, o = {}) {
  cur.s.addShape(pres.ShapeType.ellipse, { x, y, w, h, fill: { color: sc(o.fill), transparency: o.fillT || 0 }, line: { type: 'none' }, objectName: o.name });
  cur.rec.items.push({ k: 'rect', x, y, w, h, fill: hx(o.fill), fillT: o.fillT || 0, r: Math.min(w, h) / 2 });
}
function line(x1, y1, x2, y2, o = {}) {
  const opt = { x: Math.min(x1, x2), y: Math.min(y1, y2), w: Math.abs(x2 - x1), h: Math.abs(y2 - y1),
                line: { color: sc(o.c || 'teal'), width: o.w || 2, dashType: o.dash, endArrowType: o.arrow === false ? undefined : 'triangle', beginArrowType: o.both ? 'triangle' : undefined },
                flipH: x2 < x1, flipV: y2 < y1, objectName: o.name };
  cur.s.addShape(pres.ShapeType.line, opt);
  cur.rec.items.push({ k: 'line', x1, y1, x2, y2, c: hx(o.c || 'teal'), w: o.w || 2, arrow: o.arrow !== false, both: !!o.both, dash: o.dash });
}
function text(x, y, w, h, content, o = {}) {
  const d = { size: o.size || 14, color: o.color || 'ink', bold: o.bold || false, bullet: o.bullet || false, align: o.align, after: o.after !== undefined ? o.after : (o.bullet ? 5 : 0) };
  const paras = norm(content, d);
  const mg = o.margin !== undefined ? o.margin : 4;
  if (WIDTHS) {
    const need = measure(paras, w - 2 * mg / 72) + 2 * mg / 72;
    if (need > h + 0.03) warn(`chu tran khung (${need.toFixed(2)} > ${h.toFixed(2)} in): "${paras[0].runs.map(r => r.t).join('').slice(0, 40)}"`);
  }
  if (y + h > 7.0 + 1e-6 && !o.footer) warn(`khung vuot day slide (y+h=${(y + h).toFixed(2)}): "${paras[0].runs.map(r => r.t).join('').slice(0, 30)}"`);
  const opt = { x, y, w, h, margin: mg, valign: o.valign || 'top', isTextBox: true, objectName: o.name, fit: 'none' };
  if (o.align) opt.align = o.align;
  if (o.fill) { opt.fill = { color: sc(o.fill), transparency: o.fillT || 0 }; }
  if (o.line) opt.line = { color: sc(o.line), width: o.lw || 1, dashType: o.dash };
  if (o.r) { opt.shape = pres.ShapeType.roundRect; opt.rectRadius = o.r; } else if (o.fill || o.line) opt.shape = pres.ShapeType.rect;
  cur.s.addText(toPptx(paras), opt);
  cur.rec.items.push({ k: 'text', x, y, w, h, paras, valign: o.valign || 'top', mg, fill: o.fill && hx(o.fill), fillT: o.fillT || 0, line: o.line && hx(o.line), lw: o.lw || 1, r: o.r, dash: o.dash, align: o.align });
}
function card(x, y, w, h, title, body, o = {}) {
  box(x, y, w, h, { fill: o.fill || 'mist', r: 0.1, fillT: o.fillT, name: 'Card ' + title.slice(0, 20) });
  const tc = o.tc || 'teal';
  text(x + 0.15, y + 0.1, w - 0.3, 0.42, title, { size: o.tsize || 16, bold: true, color: tc, name: 'Tieu de the' });
  text(x + 0.15, y + 0.52, w - 0.3, h - 0.6, body, { size: o.size || 14, bullet: o.bullet, color: o.color || 'ink', after: o.after, name: 'Noi dung the' });
}
function code(x, y, w, h, src, o = {}) {
  box(x, y, w, h, { fill: 'ink', r: 0.08, name: 'Khung code' });
  const lines = src.split('\n').map((l) => ({ t: l, size: o.size || 12, c: 'paper', after: 0 }));
  // thu cong: moi dong mot doan, mono; dung `...` de to mau khong can thiet => dung run mono thang
  const paras = lines.map((l) => ({ size: l.size, color: 'paper', b: false, bullet: false, after: 0, runs: [{ t: l.t === '' ? ' ' : l.t, size: l.size, c: l.c, b: false, m: true }] }));
  const mg = 8;
  if (WIDTHS) {
    const need = measure(paras, w - 2 * mg / 72) + 2 * mg / 72;
    if (need > h + 0.03) warn(`code tran khung (${need.toFixed(2)} > ${h.toFixed(2)})`);
  }
  cur.s.addText(toPptx(paras), { x, y, w, h, margin: mg, valign: 'top', isTextBox: true, objectName: 'Code', fit: 'none' });
  cur.rec.items.push({ k: 'text', x, y, w, h, paras, valign: 'top', mg });
}
function kicker(t) { text(LM, 0.3, 9, 0.3, t.toUpperCase(), { size: 11, bold: true, color: 'teal', margin: 0, name: 'Kicker' }); }
function numCircle(x, y, d, n, fill) {
  ellipse(x, y, d, d, { fill: fill || 'teal', name: 'So ' + n });
  text(x, y, d, d, String(n), { size: 16, bold: true, color: 'paper', align: 'center', valign: 'middle', margin: 0, name: 'So ' + n });
}
// bit field: fields = [nhan, so bit, mau|'z', khoang bit]
function bits(x, y, w, h, fields, o = {}) {
  const gap = 0.04, tot = fields.reduce((a, f) => a + f[1], 0), unit = (w - gap * (fields.length - 1)) / tot;
  let cx = x;
  fields.forEach((f) => {
    const fw = unit * f[1];
    const res = f[2] === 'z';
    box(fw > 0 ? cx : cx, y, fw, h, { fill: res ? 'mist' : f[2], fillT: res ? 0 : 78, line: res ? 'deep' : f[2], lw: 1, dash: res ? 'dash' : undefined, r: 0.06, name: 'Truong ' + f[0] });
    const paras = [{ t: f[0], size: o.size || 13, b: true, c: res ? 'deep' : 'ink', after: 0 }];
    const body = [{ t: `**${f[0]}**`, size: o.size || 13, c: 'ink', after: 0 }];
    if (f[3]) body.push({ t: f[3], size: 10, c: 'deep', after: 0 });
    text(cx, y, fw, h, body, { align: 'center', valign: 'middle', margin: 2, name: 'Nhan ' + f[0] });
    cx += fw + gap;
  });
}
function table(x, y, colW, rows, o = {}) {
  const size = o.size || 14, mh = 6, mv = 3;
  const tw = colW.reduce((a, b) => a + b, 0);
  const prow = [], rowH = [];
  rows.forEach((row, ri) => {
    const head = ri === 0 && o.header !== false;
    let mx = 0;
    const cells = row.map((c, ci) => {
      const spec = typeof c === 'string' ? { t: c } : c;
      const d = { size: spec.size || (head ? Math.min(size, 13) : size), color: head ? 'paper' : (spec.c || 'ink'), bold: head || spec.b || false, align: spec.align };
      let paras;
      if (spec.m) paras = [{ size: d.size, color: d.color, b: d.bold, bullet: false, align: spec.align, after: 0, runs: [{ t: spec.t, size: d.size, c: d.color, b: d.bold, m: true }] }];
      else paras = norm(spec.t, d);
      const hh = measure(paras, colW[ci] - 2 * mh / 72) + 2 * mv / 72;
      mx = Math.max(mx, hh);
      return { spec, paras, head };
    });
    const rh = Math.max(o.minH || 0.34, mx + 0.04);
    rowH.push(rh);
    prow.push(cells);
  });
  const th = rowH.reduce((a, b) => a + b, 0);
  if (WIDTHS && y + th > 6.98) warn(`bang vuot day slide (y+h=${(y + th).toFixed(2)})`);
  const data = prow.map((cells) => cells.map((c) => {
    const fillName = c.head ? 'deep' : (c.spec.fill || null);
    const opts = { valign: 'middle', margin: [mv, mh, mv, mh] };
    if (fillName) opts.fill = { color: sc(fillName), transparency: c.spec.fillT || 0 };
    if (c.spec.hexFill) opts.fill = { color: c.spec.hexFill };
    return { text: toPptx(c.paras), options: opts };
  }));
  cur.s.addTable(data, { x, y, w: tw, colW, rowH, border: { type: 'solid', pt: 0.75, color: 'C9D8D6' }, objectName: o.name || 'Bang' });
  cur.rec.items.push({ k: 'table', x, y, colW, rowH, cells: prow.map((r) => r.map((c) => ({ paras: c.paras, head: c.head, fill: c.spec.hexFill || (c.spec.fill && hx(c.spec.fill)), fillT: c.spec.fillT, align: c.spec.align }))) });
  return y + th;
}
function chart(type, data, x, y, w, h, opts, prev) {
  cur.s.addChart(type, data, { x, y, w, h, objectName: 'Bieu do', ...opts });
  cur.rec.items.push({ k: 'chart', x, y, w, h, ...prev });
}

// ------------------------------------------------------------------ layout (slide master)
const PH_TITLE = { x: LM, y: 0.58, w: CW, h: 0.78 };
pres.defineSlideMaster({
  title: 'CONTENT', background: { color: C.background1 },
  objects: [
    { placeholder: { options: { name: 'title', type: 'title', ...PH_TITLE, fontSize: 32, bold: true, color: C.text1, valign: 'middle', margin: 0 }, text: '' } },
    { text: { text: 'MXFP4 · RISC-V RV32I', options: { x: LM, y: 7.08, w: 5, h: 0.28, fontSize: 10, color: C.text2, margin: 0, isTextBox: true } } },
  ],
  slideNumber: { x: W - LM - 1, y: 7.08, w: 1, h: 0.28, fontSize: 10, color: C.text2, align: 'right', margin: 0 },
});
pres.defineSlideMaster({
  title: 'TITLE', background: { color: C.text2 },
  objects: [
    { placeholder: { options: { name: 'title', type: 'title', x: 0.8, y: 1.35, w: 11.7, h: 2.1, fontSize: 40, bold: true, color: C.background1, valign: 'top', margin: 0 }, text: '' } },
    { placeholder: { options: { name: 'body', type: 'body', x: 0.8, y: 3.6, w: 10.8, h: 1.2, fontSize: 20, color: C.background2, valign: 'top', margin: 0 }, text: '' } },
  ],
});
pres.defineSlideMaster({
  title: 'END', background: { color: C.text2 },
  objects: [
    { placeholder: { options: { name: 'title', type: 'title', ...PH_TITLE, fontSize: 32, bold: true, color: C.background1, valign: 'middle', margin: 0 }, text: '' } },
    { text: { text: 'MXFP4 · RISC-V RV32I', options: { x: LM, y: 7.08, w: 5, h: 0.28, fontSize: 10, color: C.background2, margin: 0, isTextBox: true } } },
  ],
  slideNumber: { x: W - LM - 1, y: 7.08, w: 1, h: 0.28, fontSize: 10, color: C.background2, align: 'right', margin: 0 },
});

let slideNo = 0;
let curSection = '';
function section(t) { curSection = t; pres.addSection({ title: t }); }
function slide(layout, title, kick, notes, fn) {
  slideNo++;
  const s = pres.addSlide({ masterName: layout, sectionTitle: curSection });
  const rec = { layout, items: [], title, n: slideNo };
  REC.push(rec);
  cur = { s, rec, n: slideNo };
  if (layout === 'TITLE') {
    s.addText(title, { placeholder: 'title' });
  } else {
    s.addText(title, { placeholder: 'title' });
    if (WIDTHS) {
      const tw = measure(norm(title, { size: 32, bold: true, color: 'ink' }), PH_TITLE.w);
      if (tw > PH_TITLE.h + 0.02) warn(`tieu de xuong dong (${tw.toFixed(2)} in)`);
    }
    if (kick) kicker(kick);
  }
  if (notes) s.addNotes(notes);
  fn(s);
}

// ================================================================== NOI DUNG
section('Giới thiệu');

// ---- 1. Tieu de
slide('TITLE', 'Mở rộng phép toán MXFP4 cho vi xử lý RISC-V RV32I pipeline 5 tầng', '', 'Mở đầu: tên đề tài và phạm vi. Lõi RV32I 5 tầng trên FPGA, thêm 9 lệnh custom cho MXFP4 để nhân ma trận.', (s) => {
  s.addText('Thiết kế, đánh giá lõi RV32I trên FPGA và bổ sung lệnh custom cho nhân ma trận với weight và activation ở định dạng MXFP4 (chuẩn OCP Microscaling).', { placeholder: 'body' });
  cur.rec.items.push({ k: 'ph', which: 'title' }, { k: 'ph', which: 'body', text: 'Thiết kế, đánh giá lõi RV32I trên FPGA và bổ sung lệnh custom cho nhân ma trận với weight và activation ở định dạng MXFP4 (chuẩn OCP Microscaling).' });
  // motif: mot block MX (32 o FP4 + 1 scale)
  const n = 32, x0 = 0.8, wsq = 0.27, g = 0.04;
  for (let i = 0; i < n; i++) box(x0 + i * (wsq + g), 5.1, wsq, 0.5, { fill: 'teal', r: 0.04, name: 'FP4 ' + i });
  box(x0 + n * (wsq + g) + 0.12, 5.1, 1.6, 0.5, { fill: 'amber', r: 0.04, name: 'Scale' });
  text(x0 + n * (wsq + g) + 0.12, 5.1, 1.6, 0.5, 'scale 8 bit', { size: 12, bold: true, color: 'paper', align: 'center', valign: 'middle', margin: 0 });
  text(x0, 5.68, 9.2, 0.3, '32 phần tử FP4 (4 bit) dùng chung một scale: 4,25 bit mỗi phần tử', { size: 12, color: 'mist', margin: 0 });
  const chips = [['RV32I · 37 lệnh', 'teal', 2.3], ['9 lệnh MXFP4 custom', 'violet', 2.7], ['Cyclone IV EP4CE115 · 50 MHz', 'amber', 3.6], ['OCP MX v1.0', 'blue', 1.9]];
  let cx = 0.8;
  chips.forEach((c) => { text(cx, 6.3, c[2], 0.46, c[0], { size: 13, bold: true, color: 'paper', fill: c[1], r: 0.23, align: 'center', valign: 'middle', margin: 2, name: 'Chip' }); cx += c[2] + 0.18; });
});

// ---- 2. Tong quan
slide('CONTENT', 'Tổng quan project', '01 · Tổng quan', 'Ba lớp của project: lõi nền, phần mở rộng MXFP4 và phần mềm kiểm chứng. Các số ở hàng dưới lấy từ log kiểm tra.', (s) => {
  const cw = 3.9, gap = 0.215;
  card(LM, 1.5, cw, 2.75, '① Lõi RV32I nền tảng', ['Pipeline 5 tầng IF/ID/EX/MEM/WB', 'Hazard unit: forwarding, stall load-use, flush branch', 'Không có lệnh M, FPU, CSR, ngắt', 'imem/dmem 64 KB, không UART'], { bullet: true, tc: 'teal' });
  card(LM + cw + gap, 1.5, cw, 2.75, '② Phần mở rộng MXFP4', ['9 lệnh custom (custom-0 và custom-1)', 'Khối `mxfp4_unit` 5 tầng, độ trễ cố định', 'Scale register file 8 × 8 bit', 'Hazard riêng cho GPR và scale'], { bullet: true, tc: 'violet' });
  card(LM + 2 * (cw + gap), 1.5, cw, 2.75, '③ Phần mềm và kiểm chứng', ['Golden model Python bit-exact', 'Testbench, vector, chương trình tự kiểm', 'Header `mxfp4.h`, kernel quantize, dot, matmul', 'Mutation testing'], { bullet: true, tc: 'amber' });
  const st = [['37', 'lệnh RV32I cơ bản', 'teal'], ['9', 'lệnh MXFP4 custom', 'violet'], ['34.664', 'kết quả RTL khớp golden từng bit', 'amber'], ['5 tầng', 'pipeline khối MX: E, M, X1, X2, X3', 'blue']];
  st.forEach((a, i) => {
    const x = LM + i * (2.85 + 0.243);
    box(x, 4.5, 2.85, 1.35, { fill: 'mist', r: 0.1, name: 'Stat' });
    text(x + 0.1, 4.55, 2.65, 0.7, a[0], { size: 36, bold: true, color: a[2], valign: 'middle', name: 'So lieu' });
    text(x + 0.1, 5.2, 2.65, 0.6, a[1], { size: 14, color: 'deep', name: 'Nhan so lieu' });
  });
  text(LM, 6.05, CW, 0.8, 'Cấu trúc repo: `*.sv` (lõi) · `mx/rtl` (khối MX) · `mx/golden` (model Python) · `mx/tb`, `mx/tests` · `mx/sw` (C + inline asm) · `sim/` (toolchain, CoreMark)', { size: 14, color: 'deep' });
});

// ---- 3. Muc dich
slide('CONTENT', 'Mục đích của project', '02 · Mục đích', 'Đề tài có ba mục tiêu nối tiếp nhau: lõi nền, phần mở rộng, ứng dụng nhân ma trận.', (s) => {
  text(LM, 1.45, CW, 0.72, '*Đề tài: Thiết kế, đánh giá vi xử lý RISC-V RV32I pipeline 5 tầng trên FPGA, mở rộng phép toán MXFP4 cho nhân ma trận.*'.replace(/\*/g, ''), { size: 16, color: 'deep' });
  const rows = [
    ['1', 'teal', 'Xây lõi RV32I làm nền tảng', '37 lệnh, pipeline 5 tầng, chạy 50 MHz trên DE2-115. Chỉ tiêu: ~1.500 LUT, ~1.600 FF, 0 DSP, ~0,9 CoreMark/MHz, CPI ~1,4, ~0,1 W.'],
    ['2', 'violet', 'Mở rộng phép toán MXFP4 trong phần cứng', 'Chuyển FP32 ↔ MXFP4, tích vô hướng 8 phần tử, tìm scale, nạp/lưu scale. Đo tài nguyên, tần số, hiệu năng.'],
    ['3', 'amber', 'Nhân ma trận với weight và activation đều là MXFP4', 'So sánh với bản chạy bằng RV32I thuần về độ đúng và số chu kỳ.'],
  ];
  rows.forEach((r, i) => {
    const y = 2.25 + i * 1.3;
    box(LM, y, CW, 1.15, { fill: 'mist', r: 0.1, name: 'Muc tieu ' + r[0] });
    numCircle(LM + 0.25, y + 0.3, 0.55, r[0], r[1]);
    text(LM + 1.05, y + 0.08, CW - 1.3, 0.4, r[2], { size: 18, bold: true, color: 'ink' });
    text(LM + 1.05, y + 0.5, CW - 1.3, 0.62, r[3], { size: 14, color: 'deep' });
  });
  text(LM, 6.25, CW, 0.65, '[[teal:Vì sao MXFP4:]] mỗi phần tử chỉ tốn khoảng 4,25 bit (FP32 là 32 bit), giảm mạnh bộ nhớ và băng thông cho suy luận mạng nơ-ron trên thiết bị nhỏ.', { size: 16 });
});

// ---- 4. Cai tien
slide('CONTENT', 'Project có gì mới', '03 · Cải tiến mới', 'Điểm mới nhất: MXFP4 trên FPGA, phần cứng tự chọn scale, dot một lần làm tròn, và việc chia khối MX thành 5 tầng để đạt timing.', (s) => {
  const items = [
    ['MXFP4 trên FPGA', 'teal', 'MXDOTP/VMXDOTP (ETH Zurich, Bologna) báo cáo trên ASIC 12 nm. Theo khảo sát của nhóm, chưa thấy triển khai MXFP4 trên FPGA.'],
    ['Phần cứng tự tìm scale', 'violet', '`mx.amax` lấy exponent lớn nhất, `mx.sscale` suy ra scale UE8M0. Phần mềm không cần tính log2.'],
    ['Dot 8 phần tử, một lần làm tròn', 'amber', 'Tích các cặp E2M1 cộng thành số nguyên 12 bit chính xác (|T| ≤ 1152), rồi cộng accumulator FP32 và làm tròn RNE đúng một lần.'],
    ['Không cần FPU', 'blue', 'FP32 chỉ là bit pattern trong thanh ghi x (kiểu Zfinx). Phần cứng FP32 chỉ có phần cần cho convert và accumulate.'],
    ['MX 5 tầng, kênh ghi riêng', 'rose', 'Bản 2 tầng không đạt timing (slack −31,167 ns). Chia 5 tầng và thêm kênh ghi riêng vào W: slack +1,069 ns ở 20 ns.'],
    ['Đúng chuẩn, kiểm chứng chặt', 'green', 'RNE, saturate ±6, subnormal đầy đủ, scale NaN. Golden bit-exact, cờ `illegal_seen`, mutation testing.'],
  ];
  const cw = 3.9, ch = 2.1, gx = 0.215;
  items.forEach((it, i) => card(LM + (i % 3) * (cw + gx), 1.5 + Math.floor(i / 3) * (ch + 0.2), cw, ch, it[0], it[2], { tc: it[1], size: 14 }));
  text(LM, 6.05, CW, 0.85, 'Thêm: scale register file riêng, `mx.lds`/`mx.sts` nạp/lưu scale qua đường byte-lane có sẵn, scoreboard hazard so theo chỉ số scale, header `.insn` không cần sửa GCC/binutils.', { size: 14, color: 'deep' });
});

section('MXFP4 và nền tảng');

// ---- 5. MXFP4 la gi
slide('CONTENT', 'MXFP4 là gì', '04 · MXFP4', 'Mỗi block 32 phần tử FP4 có một scale 8 bit chung. Tổng 136 bit, trung bình 4,25 bit mỗi phần tử.', (s) => {
  text(LM, 1.45, CW, 0.45, 'Định dạng **vi mô (Microscaling)** theo OCP MX v1.0: một [[teal:block 32 phần tử FP4]] dùng chung [[amber:một scale 8 bit]].', { size: 16 });
  const n = 32, wsq = 0.3, g = 0.035, x0 = LM;
  for (let i = 0; i < n; i++) { box(x0 + i * (wsq + g), 2.05, wsq, 0.55, { fill: 'teal', r: 0.04, name: 'FP4 ' + i }); }
  const sx = x0 + n * (wsq + g) + 0.15, sw = LM + CW - sx;
  box(sx, 2.05, sw, 0.55, { fill: 'amber', r: 0.04, name: 'Scale' });
  text(sx, 2.05, sw, 0.55, 'scale 8 bit', { size: 13, bold: true, color: 'paper', align: 'center', valign: 'middle', margin: 0 });
  text(x0, 2.62, 9, 0.3, '32 ô FP4, mỗi ô 4 bit', { size: 11, color: 'deep', margin: 0 });
  const st = [['32 × 4 bit', 'teal', 'payload E2M1 = 128 bit = 16 byte = 4 word'], ['+ 8 bit', 'amber', 'scale UE8M0 dùng chung cho cả block'], ['4,25 bit / phần tử', 'violet', '(128 + 8) / 32. FP32 là 32 bit, nhỏ hơn 7,5 lần']];
  st.forEach((a, i) => {
    const x = LM + i * (3.9 + 0.215);
    box(x, 3.1, 3.9, 1.5, { fill: 'mist', r: 0.1 });
    text(x + 0.15, 3.18, 3.6, 0.65, a[0], { size: 28, bold: true, color: a[1], valign: 'middle' });
    text(x + 0.15, 3.85, 3.6, 0.7, a[2], { size: 14, color: 'deep' });
  });
  box(LM, 4.85, CW, 1.0, { fill: 'deep', r: 0.1, name: 'Cong thuc' });
  text(LM, 4.85, CW, 0.7, 'x_{i}  ≈  2^{E − 127}  ×  P_{i}', { size: 28, bold: true, color: 'paper', align: 'center', valign: 'middle' });
  text(LM, 5.45, CW, 0.35, 'P_{i}: giá trị FP4 của phần tử i · E: scale 8 bit của block', { size: 12, color: 'mist', align: 'center', margin: 0 });
  text(LM, 6.05, CW, 0.8, '**Ý tưởng:** FP4 chỉ biểu diễn từ 0,5 đến 6 nên dải động rất hẹp. Scale chung dịch cả block vào đúng vùng biểu diễn, mỗi phần tử không phải trả thêm bit mũ.', { size: 14, color: 'deep' });
});

// ---- 6. E2M1 + UE8M0
slide('CONTENT', 'Phần tử E2M1 và scale UE8M0', '04 · MXFP4 — định dạng thành phần', 'E2M1 có 8 giá trị không dấu, lớn nhất là 6. Scale UE8M0 là lũy thừa của 2 từ 2^-127 đến 2^127, 0xFF là NaN.', (s) => {
  text(LM, 1.5, 6.2, 0.35, '**E2M1 (FP4, 4 bit):** `s e e m`', { size: 16, color: 'teal' });
  text(LM, 1.88, 6.2, 0.7, 'bit 3 = dấu · bit 2:1 = exponent (bias 1) · bit 0 = mantissa. Không có Inf/NaN, có +0 và −0.', { size: 14, color: 'deep' });
  const vals = [0, 0.5, 1, 1.5, 2, 3, 4, 6], codes = vals.map((_, i) => i.toString(2).padStart(3, '0'));
  const hdr = ['code'].concat(codes), r2 = [{ t: 'giá trị', b: true }].concat(['0', '0,5', '1', '1,5', '2', '3', '4', '6'].map((v) => ({ t: v, m: true, align: 'center' })));
  table(LM, 2.65, [1.2].concat(Array(8).fill(0.625)), [hdr.map((h, i) => ({ t: h, align: i ? 'center' : undefined })), r2], { size: 14, minH: 0.38 });
  chart(pres.charts.BAR, [{ name: 'Giá trị', labels: codes, values: vals }], LM, 3.55, 6.2, 2.5,
    { barDir: 'col', chartColors: [THEME.colors.accent1], showLegend: false, showValue: true, dataLabelPosition: 'outEnd', dataLabelFontSize: 11, dataLabelColor: THEME.colors.dk1, dataLabelFontFace: '+mn-lt',
      catAxisLabelFontSize: 11, valAxisLabelFontSize: 10, catAxisLabelFontFace: '+mn-lt', valAxisLabelFontFace: '+mn-lt', catAxisLabelColor: THEME.colors.dk2, valAxisLabelColor: THEME.colors.dk2,
      valGridLine: { color: 'DDE7E5', size: 0.5 }, catGridLine: { style: 'none' }, valAxisMaxVal: 7, valAxisMajorUnit: 1, barGapWidthPct: 40,
      showTitle: true, title: 'Giá trị theo mã 3 bit (không dấu)', titleFontSize: 12, titleColor: THEME.colors.dk2, titleFontFace: '+mn-lt' },
    { type: 'col', labels: codes, values: vals, color: hx('teal'), title: 'Giá trị theo mã 3 bit (không dấu)', max: 7 });
  text(LM, 6.1, 6.2, 0.8, 'Max = 6 = 2² × 1,5 nên `emax_elem = 2`. Lưới không đều: dày ở gần 0, thưa ở lớn.', { size: 14, color: 'deep' });
  const rx = 7.2, rw = W - LM - rx;
  text(rx, 1.5, rw, 0.4, 'UE8M0 (scale, 8 bit không dấu)', { size: 18, bold: true, color: 'amber' });
  text(rx, 1.95, rw, 2.2, ['Giá trị = `2^{E − 127}`, `E` từ 0 đến 254'.replace('`2^{E − 127}`', '2^{E − 127}'), '`E = 127` → ×1 · `E = 125` → ×0,25', '`0xFF` là NaN: cả block là NaN', 'Không có số 0, không có dấu, không có Inf', 'Reset của scale register: 127 (tức ×1)'], { size: 14, bullet: true });
  text(rx, 4.2, rw, 0.4, 'Đóng gói trong bộ nhớ', { size: 18, bold: true, color: 'violet' });
  text(rx, 4.65, rw, 2.2, ['1 word 32 bit = 8 phần tử, **phần tử i ở bit [4i+3 : 4i]**', 'Block 32 phần tử = 4 word liên tiếp (16 byte, căn 16)', 'Payload block b ở `P + 16·b`, scale block b ở `S + b` (mảng riêng)'], { size: 14, bullet: true });
});

// ---- 7. Background
slide('CONTENT', 'Bối cảnh và công trình liên quan', '05 · Background', 'Chuẩn OCP MX và hai công trình MXDOTP, VMXDOTP là nền tảng. Điểm khác: MXFP4, lõi RV32I vô hướng, đo trên FPGA.', (s) => {
  const end = table(LM, 1.5, [1.9, 4.0], [
    ['Công trình', 'Nội dung'],
    [{ t: '**OCP MX v1.0**' }, 'Chuẩn Microscaling Data Formats for Deep Learning: block 32, scale E8M0, nhiều kiểu phần tử'],
    [{ t: '**MXDOTP** (ASAP 2025)' }, 'Mở rộng ISA RISC-V cho MX dot product, báo cáo trên ASIC 12 nm'],
    [{ t: '**VMXDOTP** (DATE 2026)' }, 'Mở rộng RISC-V Vector cho MX dot product'],
    [{ t: '[[teal:Project này]]' }, 'MXFP4 trên lõi RV32I vô hướng, tổng hợp và đo trên FPGA Cyclone IV'],
  ], { size: 14 });
  text(LM, end + 0.2, 5.9, 1.2, 'Kết luận khảo sát của nhóm: chưa tìm thấy triển khai MXFP4 trên FPGA trong các tài liệu đã đọc, nên đây là hướng có thể đóng góp.', { size: 14, color: 'deep' });
  card(6.85, 1.5, 5.88, 5.35, 'Quy tắc OCP mà thiết kế bám theo', [
    'Chọn scale: `floor(log2 max|x|) − emax_elem` (E2M1: emax = 2)',
    'Làm tròn **roundTiesToEven**, vượt max thì **saturate** về ±6',
    'Scale nhỏ hơn 2^{−127} thì lấy 2^{−127} (S = 0)',
    'Block có Inf/NaN: scale là NaN (`0xFF`)',
    'Dot: `X(A)·X(B)·Σ P(A)·P(B)`; thứ tự và độ chính xác trung gian do implementation quyết định',
    'Chỗ spec để ngỏ (subnormal, NaN khi convert) được chốt và ghi trong `MXFP4_ISA.md`',
  ], { bullet: true, tc: 'amber', size: 14, after: 7 });
});

// ---- 8. Spec
slide('CONTENT', 'Spec đề tài và mức đạt được', '06 · Spec', 'Đối chiếu từng chỉ tiêu của spec.md với hiện trạng. Hai mục còn thiếu: Vivado và công suất cho bản có MX.', (s) => {
  const G = (t) => ({ t, b: true, c: 'green' }), A = (t) => ({ t, b: true, c: 'amber' }), R = (t) => ({ t, b: true, c: 'rose' });
  const end = table(LM, 1.5, [1.9, 2.5, 6.0, 1.73], [
    ['Hạng mục', 'Chỉ tiêu', 'Hiện trạng', 'Đánh giá'],
    ['Tần số', '50 MHz (DE2-115)', 'Quartus STA, 20 ns, góc Slow 85°C: slack +1,546 ns (baseline), +1,069 ns (có MX). Fmax ước tính ~54,2 / ~52,8 MHz. Chưa nạp kit.', G('Đạt (STA)')],
    ['Tài nguyên lõi', '~1.500 LUT, ~1.600 FF, 0 DSP', 'Vivado, chỉ lõi: 1.529 LUT, 1.595 FF, 0 DSP. Quartus báo LE: ~3.000 LE, 1.499 FF.', G('Đạt')],
    ['Hiệu năng RV32I', '~0,9 CoreMark/MHz, CPI ~1,4', '0,9255 CoreMark/MHz, CPI ước tính 1,426, CRC khớp (mô phỏng 10 vòng, không phải điểm chính thức).', G('Đạt')],
    ['Chạy từng lệnh', '37 lệnh RV32I', 'Mỗi lệnh một bài test riêng: 37/37 PASS (Questa 2021.2, xsim 2024.1) + `test_isa.c` 27 test.', G('Đạt')],
    ['Công suất', '~0,1 W', 'Vivado vectorless 0,10 W (chỉ lõi). Chưa đo bản có MX.', A('Một phần')],
    ['Phép toán MXFP4', 'convert, dot, scale', '9 lệnh, khớp golden từng bit, test hazard, illegal, ngẫu nhiên, mutation.', G('Đạt')],
    ['Nhân ma trận MXFP4', 'so với RV32I thuần', '8×64 · 64×8 chạy trên CPU, khớp golden 64/64 ô, đã đo số chu kỳ (slide 24).', G('Đạt')],
    ['Vivado cho bản MX', 'LUT, FF, Fmax, công suất', 'Chưa có.', R('Thiếu')],
  ], { size: 14, minH: 0.4 });
  text(LM, end + 0.1, CW, 0.4, 'Chỉ tiêu ban đầu dựa trên đánh giá sơ bộ, được kiểm chứng trong quá trình thực hiện (`spec.md`, `SPEC_STATUS.md`).', { size: 12, color: 'deep' });
});

section('Kiến trúc và tập lệnh');

// ---- 9. Kien truc
slide('CONTENT', 'Kiến trúc: lõi RV32I + khối MX 5 tầng', '07 · Kiến trúc hệ thống', 'Lõi RV32I giữ nguyên 5 tầng. Khối MX là một nhánh 5 tầng cố định, kết quả quay về WB qua kênh ghi riêng. Scale register file đọc ở M, ghi ở W.', (s) => {
  const stg = [['IF', 'PC · imem 64 KB @0x0'], ['ID', 'Control_Unit · imm · regfile'], ['EX', 'ALU · branch · forward A/B/C'], ['MEM', 'dmem @0x10000 · byte-lane'], ['WB', 'ResultW (mux 4 nguồn)']];
  const bw = 2.2, bg = 0.28, y1 = 1.5, bh = 0.95;
  stg.forEach((a, i) => {
    const x = LM + i * (bw + bg);
    box(x, y1, bw, bh, { fill: 'blue', fillT: 82, line: 'blue', r: 0.1, name: 'Tang ' + a[0] });
    text(x, y1 + 0.05, bw, 0.4, a[0], { size: 17, bold: true, color: 'ink', align: 'center', margin: 0 });
    text(x + 0.05, y1 + 0.45, bw - 0.1, 0.48, a[1], { size: 11, color: 'deep', align: 'center', margin: 0 });
    if (i < 4) line(x + bw, y1 + bh / 2, x + bw + bg, y1 + bh / 2, { c: 'teal', w: 2 });
  });
  // regfile
  const rx = LM + (bw + bg), ry = 3.05;
  box(rx, ry, bw, 1.3, { fill: 'teal', fillT: 80, line: 'teal', r: 0.1, name: 'regfile' });
  text(rx, ry + 0.05, bw, 1.2, [{ t: '**regfile 32 × 32**', size: 14, c: 'ink' }, { t: '3 cổng đọc: rs1, rs2, rd (acc)', size: 11, c: 'deep' }, { t: '1 cổng ghi · bypass W→D', size: 11, c: 'deep' }], { align: 'center', valign: 'middle', margin: 2 });
  line(rx + bw / 2, ry, rx + bw / 2, y1 + bh, { c: 'teal', both: true });
  // ghi chu
  box(LM, ry, bw, 1.65, { fill: 'mist', r: 0.1, name: 'Ghi chu pipeline' });
  text(LM, ry + 0.05, bw, 1.55, [{ t: '**Lệnh thường:** F D E M W', size: 11, c: 'ink', after: 3 }, { t: '**MX ghi GPR:**', size: 11, c: 'ink', after: 0 }, { t: 'F D E M X1 X2 X3 W', size: 11, c: 'violet', b: true, after: 3 }, { t: 'sscale, sset, lds, sts: F D E M W (ghi scale)', size: 10, c: 'deep' }], { margin: 6 });
  // MX unit
  const mx = LM + 2 * (bw + bg), my = 2.95, mw = W - LM - mx;
  box(mx, my, mw, 1.95, { line: 'violet', lw: 1.5, dash: 'dash', r: 0.12, name: 'Khoi mxfp4_unit' });
  text(mx + 0.1, my + 0.05, mw - 0.2, 0.3, 'mxfp4_unit · độ trễ cố định 5 tầng', { size: 12, bold: true, color: 'violet', margin: 2 });
  const mxs = [['E', 'tích 8 cặp E2M1, tổng T (12 bit)'], ['M', 'đọc scale, cộng exponent'], ['X1', 'căn lề (dịch phải), sticky'], ['X2', 'cộng/trừ, |.|, bit cao nhất'], ['X3', 'chuẩn hóa, RNE, pack']];
  const sw = 1.3, sg = 0.12;
  mxs.forEach((a, i) => {
    const x = mx + 0.1 + i * (sw + sg), y = my + 0.4;
    box(x, y, sw, 1.4, { fill: 'violet', fillT: 80, line: 'violet', r: 0.08, name: 'MX ' + a[0] });
    text(x, y + 0.05, sw, 0.35, a[0], { size: 15, bold: true, color: 'ink', align: 'center', margin: 0 });
    text(x + 0.04, y + 0.42, sw - 0.08, 0.95, a[1], { size: 11, color: 'deep', align: 'center', margin: 0 });
    if (i < 4) line(x + sw, y + 0.7, x + sw + sg, y + 0.7, { c: 'violet', w: 1.5 });
  });
  // EX -> E, X3 -> WB
  const exx = LM + 2 * (bw + bg), eX = mx + 0.1 + sw / 2;
  line(eX, y1 + bh, eX, my + 0.4, { c: 'violet' });
  text(eX + 0.1, y1 + bh + 0.1, 2.6, 0.3, 'rs1, rs2, acc, funct7', { size: 11, color: 'violet', margin: 0 });
  const x3 = mx + 0.1 + 4 * (sw + sg) + sw / 2;
  line(x3, my + 0.4, x3, y1 + bh, { c: 'violet' });
  text(x3 - 2.65, y1 + bh + 0.1, 2.55, 0.3, 'kênh ghi MX → W', { size: 11, color: 'violet', align: 'right', margin: 0 });
  // scale regfile
  const sx = LM + 3 * (bw + bg) - 0.3, sy = 5.3;
  box(sx, sy, 3.4, 0.95, { fill: 'amber', fillT: 80, line: 'amber', r: 0.1, name: 'scale_regfile' });
  text(sx, sy + 0.04, 3.4, 0.9, [{ t: '**scale_regfile 8 × 8 bit**', size: 14, c: 'ink' }, { t: 'reset 127 · đọc ở M · ghi ở W', size: 11, c: 'deep' }], { align: 'center', valign: 'middle', margin: 2 });
  line(mx + 0.1 + (sw + sg) + sw / 2, sy, mx + 0.1 + (sw + sg) + sw / 2, my + 0.4 + 1.4, { c: 'amber', both: true });
  // hazard
  box(LM, 6.4, CW, 0.55, { fill: 'rose', fillT: 82, line: 'rose', r: 0.08, name: 'Hazard_Unit' });
  text(LM, 6.4, CW, 0.55, '**Hazard_Unit:** ForwardA/B/C · lwStall (load-use + acc) · scaleStall (so chỉ số) · mxStall (RAW, WAW, cổng ghi) · FlushE khi PCSrcE', { size: 12, color: 'ink', align: 'center', valign: 'middle', margin: 4 });
});

// ---- 10. Pipeline + hazard
slide('CONTENT', 'Pipeline khối MX và xử lý hazard', '07 · Kiến trúc hệ thống', 'Lệnh MX ghi GPR đi 7 tầng rồi vào W. Stall là cách duy nhất tránh xung đột: một cổng ghi regfile, không có bộ đệm kết quả.', (s) => {
  const rows = [['Lệnh thường', ['F', 'D', 'E', 'M', 'W'], 'n'], ['MX ghi GPR', ['F', 'D', 'E', 'M', 'X1', 'X2', 'X3', 'W'], 'm'], ['scale (sscale…)', ['F', 'D', 'E', 'M', 'W'], 's']];
  const lw = 1.9, cw8 = (CW - lw) / 8;
  rows.forEach((r, ri) => {
    const y = 1.5 + ri * 0.45;
    text(LM, y, lw - 0.1, 0.38, r[0], { size: 13, color: 'deep', align: 'right', valign: 'middle', margin: 2 });
    r[1].forEach((c, ci) => {
      let fill = 'blue', t = 80;
      if (r[2] === 'm' && ci >= 2 && ci <= 6) { fill = 'violet'; }
      if (c === 'W') { fill = 'teal'; }
      if (r[2] === 's' && c === 'M') fill = 'violet';
      text(LM + lw + ci * cw8 + 0.02, y, cw8 - 0.04, 0.38, c, { size: 13, bold: true, color: 'ink', fill, fillT: t, r: 0.06, align: 'center', valign: 'middle', margin: 0, name: 'Tang ' + c });
    });
  });
  const tbW = [1.3, 3.6, 2.2];
  table(LM, 3.05, tbW, [
    ['Hazard', 'Điều kiện (lệnh ở D)', 'Stall'],
    [{ t: '**RAW GPR**' }, 'rs1, rs2 hoặc rd (acc) trùng rd của MX ở E, M, X1, X2', { t: 'max(0, 5−d)', m: true }],
    [{ t: '**WAW**' }, 'lệnh thường ghi cùng rd với MX ở E hoặc M', { t: 'max(0, 4−d)', m: true }],
    [{ t: '**Cổng ghi**' }, 'lệnh ghi GPR ở D khi MX ở X1', { t: '1 chu kỳ', m: true }],
    [{ t: '**RAW scale**' }, 'reader cùng chỉ số với writer scale ở E, M, W', { t: '3 / 2 / 1 / 0 (d = 1, 2, 3, ≥4)', m: true, size: 12 }],
  ], { size: 14 });
  card(7.95, 3.05, W - LM - 7.95, 3.85, 'Quy tắc quan trọng', [
    'Khác chỉ số scale: **0 stall**. `mx.dot` so cả Sa và Sb.',
    'Mọi số hạng stall có `& ~PCSrcE`, nếu không stall thắng flush và **mất branch taken** (lỗi đã bắt ở Phase 3).',
    'Một cổng ghi regfile, không bộ đệm: thứ tự ghi theo chương trình, không deadlock.',
    'MX trong bóng branch bị flush trước E. MX đã vào E luôn hoàn thành.',
    'MX có `rd = x0`: không tạo tag, không stall, không ghi.',
  ], { bullet: true, tc: 'amber', size: 13, after: 5 });
});

// ---- 11. 37 lenh RV32I
slide('CONTENT', '37 lệnh RV32I của lõi', '08 · Tập lệnh RV32I', 'Bảy nhóm lệnh, tổng 37. FENCE, ECALL, EBREAK và CSR không có. Mỗi lệnh có một bài test riêng, 37/37 PASS.', (s) => {
  const groups = [['U-type', 'violet', ['LUI', 'AUIPC']], ['Jump', 'rose', ['JAL', 'JALR']], ['Branch', 'amber', ['BEQ', 'BNE', 'BLT', 'BGE', 'BLTU', 'BGEU']],
                  ['Load', 'blue', ['LB', 'LH', 'LW', 'LBU', 'LHU']], ['Store', 'teal', ['SB', 'SH', 'SW']],
                  ['ALU immediate', 'green', ['ADDI', 'SLTI', 'SLTIU', 'XORI', 'ORI', 'ANDI', 'SLLI', 'SRLI', 'SRAI']],
                  ['ALU register', 'rose', ['ADD', 'SUB', 'SLL', 'SLT', 'SLTU', 'XOR', 'SRL', 'SRA', 'OR', 'AND']]];
  const lab = 2.0, cw = 0.78, gp = 0.07, perRow = 7;
  let y = 1.5;
  groups.forEach((g) => {
    const nrow = Math.ceil(g[2].length / perRow);
    text(LM, y, lab, 0.42, `**${g[0]}** (${g[2].length})`, { size: 14, color: g[1], valign: 'middle', margin: 2 });
    g[2].forEach((n, i) => {
      const cx = LM + lab + (i % perRow) * (cw + gp), cy = y + Math.floor(i / perRow) * 0.5;
      text(cx, cy, cw, 0.42, n, { size: 12, color: 'ink', fill: g[1], fillT: 80, line: g[1], r: 0.06, align: 'center', valign: 'middle', margin: 0, name: 'Lenh ' + n });
      cur.rec.items[cur.rec.items.length - 1].mono = true;
    });
    y += nrow * 0.5 + 0.12;
  });
  const rx = 9.0, rw = W - LM - rx;
  card(rx, 1.5, rw, 2.25, 'Phạm vi', ['Tổng 2+2+6+5+3+9+10 = **37**', 'Không có FENCE, ECALL, EBREAK, CSR, ngắt', 'Không có lệnh M: nhân/chia bằng libgcc'], { bullet: true, tc: 'teal', size: 14 });
  card(rx, 3.9, rw, 2.95, 'Kiểm tra', ['`tb_instruction.sv`: mỗi lệnh một test, so với mô hình Python: **37/37 PASS** (Questa 2021.2, xsim 2024.1)', '`test_isa.c` 27 test và CoreMark', 'Opcode lạ là NOP an toàn; `0x0B`, `0x2B` là custom MX'], { bullet: true, tc: 'amber', size: 14 });
});

// ---- 12. Bang lenh MX
slide('CONTENT', 'Bảng 9 lệnh MXFP4', '09 · Lệnh MXFP4', 'Bảy lệnh ở custom-0, hai lệnh nạp/lưu scale ở custom-1. funct3 = 111 là illegal.', (s) => {
  const M = (t, c) => ({ t, m: true, c, size: 13 });
  const end = table(LM, 1.5, [2.75, 1.15, 0.9, 5.6, 1.73], [
    ['Lệnh', 'Opcode', 'funct3', 'Ngữ nghĩa', 'Ghi vào'],
    [M('mx.dot rd, rs1, rs2', 'violet'), M('custom-0'), M('000'), 'rd ← rd + Σ_{8} A[i]·B[i] · 2^{Sa+Sb−256} (FP32, một lần RNE)', 'GPR rd'],
    [M('mx.cvt.mx rd, rs1, rs2', 'violet'), M('custom-0'), M('001'), '2 FP32 → 2 nibble FP4, chèn vào rd tại nibble 2p và 2p+1', 'GPR rd'],
    [M('mx.cvt.f32 rd, rs1', 'violet'), M('custom-0'), M('010'), 'rd ← FP32 của phần tử e trong rs1 × 2^{S[s]−127}', 'GPR rd'],
    [M('mx.amax rd, rs1, rs2', 'violet'), M('custom-0'), M('011'), 'rd ← max(rd[7:0], exp(rs1), exp(rs2))', 'GPR rd'],
    [M('mx.sscale rs1', 'amber'), M('custom-0'), M('100'), 'S[s] ← scale suy ra từ max exponent trong rs1', 'scale file'],
    [M('mx.sget rd', 'amber'), M('custom-0'), M('101'), 'rd ← zero-extend(S[s])', 'GPR rd'],
    [M('mx.sset rs1', 'amber'), M('custom-0'), M('110'), 'S[s] ← rs1[7:0] (ghi thô)', 'scale file'],
    [M('mx.lds s, imm(rs1)', 'teal'), M('custom-1'), M('100'), 'S[s] ← mem8[rs1+imm]', 'scale file'],
    [M('mx.sts s, imm(rs1)', 'teal'), M('custom-1'), M('000'), 'mem8[rs1+imm] ← S[s]', 'bộ nhớ'],
  ], { size: 14, minH: 0.4 });
  text(LM, end + 0.15, CW, 0.9, 'custom-0 = `0x0B` (`0001011`), custom-1 = `0x2B` (`0101011`). `funct3 = 111` ở custom-0 và mọi bit dự trữ khác 0 là **illegal**: không có tác dụng kiến trúc, bật cờ sticky `illegal_seen`. Chỉ số scale `s` (0..7) nằm trong mã lệnh.', { size: 13, color: 'deep' });
});

// ---- 13. Giai thich tinh toan
slide('CONTENT', 'Lệnh tính toán và chuyển đổi', '09 · Lệnh MXFP4 — giải thích (1/2)', 'Bốn lệnh ghi GPR. mx.dot, mx.cvt.mx và mx.amax dùng rd làm cả nguồn lẫn đích nên regfile có cổng đọc thứ 3.', (s) => {
  const items = [
    ['mx.dot rd, rs1, rs2', 'rs1 và rs2 mỗi bên chứa 8 phần tử FP4. Tính tổng tích 8 cặp (số nguyên chính xác), nhân 2^{Sa+Sb−256}, cộng giá trị cũ của rd (accumulator FP32) và làm tròn **một lần**. Sa, Sb là hai scale chọn bằng funct7. Một block 32 phần tử cần 4 lệnh.'],
    ['mx.cvt.mx rd, rs1, rs2', 'Chuyển hai số FP32 thành hai nibble FP4 dùng scale S[s]: rs1 vào nibble 2p, rs2 vào nibble 2p+1, các nibble khác của rd giữ nguyên. Gọi 4 lần với p = 0..3 để đầy một word 8 phần tử.'],
    ['mx.cvt.f32 rd, rs1', 'Giải mã ngược: lấy phần tử thứ e (0..7) của word rs1, nhân 2^{S[s]−127} thành FP32. Chính xác, trừ khi vượt miền exponent FP32. Scale `0xFF` cho NaN `0x7FC00000`.'],
    ['mx.amax rd, rs1, rs2', 'Lấy trường exponent (bit 30:23, bỏ dấu) của hai số FP32 và giữ giá trị lớn nhất cùng rd[7:0]. Phần mềm khởi tạo rd = 0, gọi 16 lần cho 32 phần tử. Zero và subnormal cho 0, Inf/NaN cho 255.'],
  ];
  const cw = (CW - 0.2) / 2, ch = 2.35;
  items.forEach((it, i) => card(LM + (i % 2) * (cw + 0.2), 1.5 + Math.floor(i / 2) * (ch + 0.2), cw, ch, it[0], it[1], { tc: 'violet', size: 14 }));
  text(LM, 6.45, CW, 0.5, '`mx.dot`, `mx.cvt.mx`, `mx.amax` dùng rd vừa là nguồn vừa là đích nên regfile có thêm cổng đọc thứ 3 và đường forward C.', { size: 13, color: 'deep' });
});

// ---- 14. Giai thich scale
slide('CONTENT', 'Lệnh scale và load/store scale', '09 · Lệnh MXFP4 — giải thích (2/2)', 'Năm lệnh còn lại thao tác trên scale register file. lds và sts dùng đường byte-lane của lbu và sb.', (s) => {
  const cw = (CW - 0.4) / 3;
  card(LM, 1.5, cw, 2.55, 'mx.sscale rs1', 'E = rs1[7:0] (max exponent). Nếu E = 255 thì S = `0xFF` (block NaN), ngược lại `S = (E ≤ 2) ? 0 : E − 2`, ghi vào S[s]. Không ghi GPR.', { tc: 'amber' });
  card(LM + cw + 0.2, 1.5, cw, 2.55, 'mx.sget rd / mx.sset rs1', '`sget` đọc S[s] ra GPR. `sset` ghi thô rs1[7:0] vào S[s], dùng để đặt scale bằng tay hoặc phục hồi scale đã lưu.', { tc: 'amber' });
  card(LM + 2 * (cw + 0.2), 1.5, cw, 2.55, 'mx.lds / mx.sts', '`lds` nạp 1 byte từ bộ nhớ vào S[s], không qua GPR. `sts` lưu S[s] ra 1 byte. Dùng đường byte-lane của `lbu`/`sb` có sẵn (funct3 = 100 và 000).', { tc: 'teal' });
  const w2 = (CW - 0.2) / 2;
  card(LM, 4.25, w2, 2.6, 'Scale register file', ['8 thanh ghi × 8 bit, S0..S7, reset 127 (×1)', 'Chọn scale bằng chỉ số tường minh 3 bit, không có scale "hiện hành" ngầm', 'Mọi lệnh đọc scale đọc ở tầng M, ghi ở tầng W'], { bullet: true, tc: 'deep' });
  card(LM + w2 + 0.2, 4.25, w2, 2.6, 'Vì sao có lệnh riêng', ['`lw/sw` không chạm được scale file', 'Scale tách khỏi GPR nên dot dùng được 2 scale (A, B) mà không tốn thanh ghi x', 'Layout: scale block b ở `S + b`, mỗi block 1 byte'], { bullet: true, tc: 'deep' });
});

// ---- 15. Cau truc custom-0
slide('CONTENT', 'Cấu trúc lệnh custom-0 (opcode 0x0B)', '10 · Cấu trúc lệnh', 'R-type trên opcode custom-0. funct3 chọn lệnh, funct7 mang chỉ số scale và các trường phụ.', (s) => {
  bits(LM, 1.5, CW, 0.8, [['funct7', 7, 'violet', '31:25'], ['rs2', 5, 'blue', '24:20'], ['rs1', 5, 'blue', '19:15'], ['funct3', 3, 'amber', '14:12'], ['rd', 5, 'teal', '11:7'], ['opcode 0001011', 7, 'rose', '6:0']], { size: 14 });
  text(LM, 2.4, CW, 0.55, 'funct3 chọn lệnh. rd vừa là accumulator (đọc) vừa là đích (ghi). funct7 mang chỉ số scale và các trường phụ, bit dự trữ phải bằng 0.', { size: 14, color: 'deep' });
  const hdrY = 3.05;
  text(LM, hdrY, 2.6, 0.3, 'LỆNH', { size: 11, bold: true, color: 'deep', margin: 0 });
  text(LM + 2.7, hdrY, 5.6, 0.3, 'FUNCT7 [6:0]', { size: 11, bold: true, color: 'deep', margin: 0 });
  text(LM + 8.5, hdrY, 3.6, 0.3, 'TRƯỜNG', { size: 11, bold: true, color: 'deep', margin: 0 });
  const rows = [
    ['mx.dot', 'violet', [['0', 1, 'z', '6'], ['Sb', 3, 'blue', '5:3'], ['Sa', 3, 'teal', '2:0']], 'Sa, Sb: chỉ số hai scale (A, B)'],
    ['mx.cvt.mx', 'violet', [['00', 2, 'z', '6:5'], ['s', 3, 'teal', '4:2'], ['p', 2, 'amber', '1:0']], 's: scale · p: cặp nibble (0..3)'],
    ['mx.cvt.f32', 'violet', [['0', 1, 'z', '6'], ['s', 3, 'teal', '5:3'], ['e', 3, 'amber', '2:0']], 's: scale · e: phần tử (0..7) · rs2 bỏ qua'],
    ['mx.amax', 'violet', [['0000000', 7, 'z', '6:0']], 'không dùng funct7'],
    ['sscale / sget / sset', 'amber', [['0000', 4, 'z', '6:3'], ['s', 3, 'teal', '2:0']], 's: scale (sscale, sset đọc rs1; sget ghi rd)'],
  ];
  rows.forEach((r, i) => {
    const y = 3.4 + i * 0.7;
    text(LM, y, 2.6, 0.6, `\`${r[0]}\``, { size: 14, color: r[1], valign: 'middle', bold: true, margin: 2 });
    bits(LM + 2.7, y, 5.6, 0.6, r[2], { size: 13 });
    text(LM + 8.5, y, W - LM - (LM + 8.5), 0.6, r[3], { size: 14, color: 'deep', valign: 'middle', margin: 2 });
  });
});

// ---- 16. custom-1 + vi du
slide('CONTENT', 'Cấu trúc custom-1 và ví dụ mã hóa', '10 · Cấu trúc lệnh', 'mx.lds là I-type, mx.sts là S-type. Ví dụ mx.dot a0, a1, a2 với Sa = 2, Sb = 5 mã hóa thành 0x54C5850B.', (s) => {
  text(LM, 1.45, CW, 0.32, '[[teal:mx.lds s, imm(rs1)]]: I-type, funct3 = 100, `instr[9:7]` = chỉ số s, `instr[11:10]` phải = 0', { size: 13 });
  bits(LM, 1.8, CW, 0.6, [['imm[11:0]', 12, 'blue', '31:20'], ['rs1', 5, 'blue', '19:15'], ['100', 3, 'amber', '14:12'], ['00', 2, 'z', '11:10'], ['s', 3, 'teal', '9:7'], ['0101011', 7, 'rose', '6:0']], { size: 13 });
  text(LM, 2.5, CW, 0.5, '[[teal:mx.sts s, imm(rs1)]]: S-type, funct3 = 000, `instr[22:20]` = chỉ số s, `instr[24:23]` phải = 0. Dữ liệu ghi là S[s], không phải rs2.', { size: 13 });
  bits(LM, 3.05, CW, 0.6, [['imm[11:5]', 7, 'blue', '31:25'], ['00', 2, 'z', '24:23'], ['s', 3, 'teal', '22:20'], ['rs1', 5, 'blue', '19:15'], ['000', 3, 'amber', '14:12'], ['imm[4:0]', 5, 'blue', '11:7'], ['0101011', 7, 'rose', '6:0']], { size: 13 });
  text(LM, 3.8, CW, 0.4, '[[violet:Ví dụ:]] `mx.dot a0, a1, a2` với Sa = 2, Sb = 5', { size: 16 });
  bits(LM, 4.25, CW, 0.7, [['0101010', 7, 'violet', 'funct7 = {0, Sb=101, Sa=010}'], ['01100', 5, 'blue', 'rs2 = a2 (x12)'], ['01011', 5, 'blue', 'rs1 = a1 (x11)'], ['000', 3, 'amber', 'dot'], ['01010', 5, 'teal', 'rd = a0 (x10)'], ['0001011', 7, 'rose', 'custom-0']], { size: 13 });
  box(LM, 5.2, 4.6, 1.65, { fill: 'mist', r: 0.1, name: 'Ma may' });
  text(LM + 0.15, 5.28, 4.3, 0.4, 'Mã máy', { size: 14, color: 'deep' });
  text(LM + 0.15, 5.65, 4.3, 0.6, '0x54C5850B', { size: 30, bold: true, color: 'teal', margin: 0 });
  text(LM + 0.15, 6.3, 4.3, 0.5, 'đã kiểm bằng script, khớp macro mẫu', { size: 12, color: 'deep' });
  code(5.4, 5.2, W - LM - 5.4, 1.65, '// mxfp4.h: không cần sửa GCC/binutils\n#define MX_DOT(acc,a,b,sa,sb) \\\n asm volatile(".insn r 0x0b, 0, %3, %0, %1, %2" \\\n  : "+r"(acc) : "r"(a),"r"(b),"i"((sa)|((sb)<<3)))', { size: 12 });
});

section('Chuyển đổi và tính toán');

// ---- 17. FP32 -> MXFP4
slide('CONTENT', 'Đổi FP32 sang MXFP4: 4 bước', '11 · Chuyển đổi', 'Bốn bước: lấy max exponent, chọn scale, chia scale, làm tròn RNE và saturate. Ví dụ 8 phần tử cho ra word 0x079360C2.', (s) => {
  const st = [['① Max exponent', 'teal', '`mx.amax` ×16: exp = bit 30:23, lấy max'], ['② Chọn scale', 'amber', '`mx.sscale`: S = E − 2 (kẹp 0..254, E=255 → 0xFF)'], ['③ Chia scale', 'violet', 'v = x · 2^{127−S}, chính xác, chỉ trừ exponent'], ['④ Làm tròn', 'rose', '`mx.cvt.mx` ×16: RNE về lưới E2M1, saturate ±6']];
  const bw = 2.85, bg = 0.243;
  st.forEach((a, i) => {
    const x = LM + i * (bw + bg);
    box(x, 1.5, bw, 1.15, { fill: 'mist', r: 0.1, name: 'Buoc ' + (i + 1) });
    text(x + 0.1, 1.54, bw - 0.2, 0.34, a[0], { size: 15, bold: true, color: a[1], margin: 2 });
    text(x + 0.1, 1.9, bw - 0.2, 0.72, a[2], { size: 12, color: 'deep', margin: 2 });
    if (i < 3) text(x + bw - 0.02, 1.8, bg + 0.04, 0.4, '→', { size: 16, bold: true, color: 'teal', align: 'center', margin: 0 });
  });
  text(LM, 2.8, 7.9, 0.3, 'Ví dụ 8 phần tử: max |x| = 1,975 có exp = 127 → S = 125 (scale 2^{−2} = 0,25)', { size: 13, color: 'deep', margin: 0 });
  table(LM, 3.15, [1.1, 1.15, 3.0, 1.0, 1.1], [
    ['x (FP32)', 'v = x / 0,25', 'lưới gần nhất', 'nibble', 'giải mã'],
    [{ t: '0,2', m: true }, { t: '0,8', m: true }, '1 (0,75 là điểm giữa)', { t: '0010', m: true }, { t: '0,25', m: true }],
    [{ t: '−0,625', m: true }, { t: '−2,5', m: true }, 'hòa 2 và 3 → chẵn: 2', { t: '1100', m: true }, { t: '−0,5', m: true }],
    [{ t: '0,025', m: true }, { t: '0,1', m: true }, '0', { t: '0000', m: true }, { t: '0', m: true }],
    [{ t: '1,25', m: true }, { t: '5,0', m: true }, 'hòa 4 và 6 → chẵn: 4', { t: '0110', m: true }, { t: '1,0', m: true }],
    [{ t: '0,325', m: true }, { t: '1,3', m: true }, '1,5', { t: '0011', m: true }, { t: '0,375', m: true }],
    [{ t: '−0,0825', m: true }, { t: '−0,33', m: true }, '−0,5 (0,25 là điểm giữa)', { t: '1001', m: true }, { t: '−0,125', m: true }],
    [{ t: '1,975', m: true }, { t: '7,9', m: true }, 'vượt 6 → [[rose:saturate]]', { t: '0111', m: true }, { t: '1,5', m: true }],
    [{ t: '0,0', m: true }, { t: '0', m: true }, '0', { t: '0000', m: true }, { t: '0', m: true }],
  ], { size: 13, minH: 0.36 });
  const rx = 9.15, rw = W - LM - rx;
  card(rx, 2.8, rw, 4.1, 'Kết quả đóng gói', [
    'Phần tử 0..7 → nibble `2 C 0 6 3 9 7 0`',
    'Word = **0x079360C2** (phần tử 0 ở nibble thấp nhất)',
    'Phần tử lớn nhất 1,975 bị saturate về 1,5: đặc tính của luật chọn scale OCP với emax = 2.',
    '**Chiều ngược lại:** `mx.cvt.f32` nhân nibble với 2^{S−127}. Phần tử 1: `1100` → −0,5 = `0xBF000000`.',
  ], { bullet: true, tc: 'violet', size: 13, after: 5 });
});

// ---- 18. Quantize block
slide('CONTENT', 'Quantize một block 32 phần tử', '12 · Quantize', 'Chuỗi lệnh: amax x16, sscale, cvt.mx x16, sw x4, sts. Đo trên CPU 1.024 phần tử: 8.186 chu kỳ so với 112.260 của C thuần, nhanh 13,7 lần.', (s) => {
  const st = [['`mx.amax` × 16', '32 FP32 → max exp'], ['`mx.sscale`', 'ghi S0'], ['`mx.cvt.mx` × 16', '4 word payload'], ['`sw` × 4', 'payload ra bộ nhớ'], ['`mx.sts`', '1 byte scale']];
  const bw = 2.2, bg = 0.28;
  st.forEach((a, i) => {
    const x = LM + i * (bw + bg);
    box(x, 1.5, bw, 0.9, { fill: 'mist', r: 0.1 });
    text(x, 1.55, bw, 0.4, a[0], { size: 14, bold: true, color: 'ink', align: 'center', margin: 0 });
    text(x, 1.95, bw, 0.4, a[1], { size: 12, color: 'deep', align: 'center', margin: 0 });
    if (i < 4) line(x + bw, 1.95, x + bw + bg, 1.95, { c: 'teal', w: 2 });
  });
  code(LM, 2.65, 7.0, 4.2, [
    '// mxfp4.h: mx_quantize_block',
    'uint32_t m = 0;',
    'for (int i = 0; i < 32; i += 2)',
    '    MX_AMAX(m, x[i], x[i+1]);',
    'MX_SSCALE(0, m);',
    'for (int k = 0; k < 4; k++) {',
    '    const uint32_t *p = x + 8*k;',
    '    uint32_t w = 0;',
    '    MX_CVT_MX(w, p[0], p[1], 0, 0);',
    '    MX_CVT_MX(w, p[2], p[3], 0, 1);',
    '    MX_CVT_MX(w, p[4], p[5], 0, 2);',
    '    MX_CVT_MX(w, p[6], p[7], 0, 3);',
    '    dst->w[k] = w;',
    '}',
    'MX_STS(0, scale_dst, 0);'].join('\n'), { size: 12 });
  const rx = 7.85, rw = W - LM - rx;
  card(rx, 2.65, rw, 2.1, 'Đo trên CPU (1.024 phần tử, 32 block)', ['Lệnh MX: **8.186** chu kỳ', 'C thuần RV32I: **112.260** chu kỳ', 'Tăng tốc: [[teal:13,7×]] (≈ 8 chu kỳ/phần tử, bị chặn bởi load và branch, chưa unroll)'], { bullet: true, tc: 'teal', size: 14, after: 4 });
  card(rx, 4.9, rw, 1.95, 'Lưu ý căn lề', ['Payload phải căn 16 byte: `dmem` bỏ qua `addr[1:0]` của `lw/sw`, lệch sẽ sai mà không báo lỗi', 'Header dùng `aligned(16)` + `_Static_assert`'], { bullet: true, tc: 'amber', size: 13, after: 3 });
});

// ---- 19. Nhan hai phan tu
slide('CONTENT', 'Nhân hai phần tử MXFP4', '13 · Tính toán giữa hai số MXFP4', 'Tích hai phần tử tách thành phần định trị (số nguyên) và phần scale (cộng exponent một lần). Bảng bên phải là tích P x Q chưa nhân scale.', (s) => {
  text(LM, 1.5, 5.9, 0.7, 'Hai phần tử a_{i} = P_{i}·2^{Sa−127} và b_{i} = Q_{i}·2^{Sb−127}:', { size: 15 });
  box(LM, 2.2, 5.9, 0.75, { fill: 'deep', r: 0.1, name: 'Cong thuc' });
  text(LM, 2.2, 5.9, 0.75, 'a_{i}·b_{i} = (P_{i}·Q_{i}) · 2^{Sa+Sb−254}', { size: 20, bold: true, color: 'paper', align: 'center', valign: 'middle', margin: 2 });
  text(LM, 3.15, 5.9, 3.75, [
    '**Phần định trị:** P, Q thuộc {0, 0,5, 1, 1,5, 2, 3, 4, 6}. Đổi sang đơn vị 0,5 thành số nguyên {0, 1, 2, 3, 4, 6, 8, 12}, nên P·Q là số nguyên theo đơn vị 0,25 (tối đa 144).',
    '**Dấu:** sign(P) XOR sign(Q).',
    '**Phần scale:** không nhân từng phần tử. Cộng exponent `Sa + Sb` một lần cho cả 8 phần tử.',
    'Tổng 8 tích: `T` số nguyên có dấu, |T| ≤ 1152, vừa 12 bit.',
  ], { size: 14, bullet: true, after: 6 });
  const V = [0, 0.5, 1, 1.5, 2, 3, 4, 6], fmt = (v) => String(v).replace('.', ',');
  const mix = (h, k) => { // tron mau accent3 voi trang theo k (0..1)
    const c = [parseInt(h.slice(0, 2), 16), parseInt(h.slice(2, 4), 16), parseInt(h.slice(4, 6), 16)];
    return c.map((v) => Math.round(255 - (255 - v) * k).toString(16).padStart(2, '0')).join('').toUpperCase();
  };
  const rows = [[{ t: 'P \\ Q', align: 'center' }].concat(V.map((v) => ({ t: fmt(v), align: 'center' })))];
  V.forEach((a) => rows.push([{ t: fmt(a), b: true, c: 'teal', align: 'center' }].concat(V.map((b) => ({ t: fmt(a * b), m: true, align: 'center', hexFill: mix(THEME.colors.accent3, 0.08 + 0.55 * Math.min(1, (a * b) / 36)) })))));
  text(6.8, 1.5, 5.9, 0.3, 'Bảng P × Q (giá trị thực, chưa nhân scale)', { size: 13, color: 'deep', margin: 0 });
  const end = table(6.8, 1.85, [0.9].concat(Array(8).fill(0.625)), rows, { size: 13, minH: 0.42 });
  text(6.8, end + 0.15, 5.9, 1.2, 'Trong RTL: mã E2M1 đổi sang số nguyên (`half_units`: 0, 1, 2, 3, 4, 6, 8, 12), nhân hai số 4 bit, cộng/trừ theo dấu vào `T`. Không cần bộ nhân FP.', { size: 14, color: 'deep' });
});

// ---- 20. Vi du dot
slide('CONTENT', 'Ví dụ mx.dot từng bước', '13 · Tính toán giữa hai số MXFP4', 'Ví dụ: A là các mã 0..7, B toàn 0,5, Sa = 125, Sb = 128, acc = 1,0. T = 36, nhân 2^-3 được 4,5, cộng acc được 5,5 = 0x40B00000.', (s) => {
  box(LM, 1.5, 6.0, 1.7, { fill: 'mist', r: 0.1 });
  text(LM + 0.1, 1.55, 5.8, 1.6, [
    '[[teal:A]] = `0x76543210` → 0, 0,5, 1, 1,5, 2, 3, 4, 6 · Sa = 125',
    '[[violet:B]] = `0x11111111` → 8 phần tử đều 0,5 · Sb = 128',
    '[[amber:acc]] = 1,0 (`0x3F800000`) · scale: ×0,25 (Sa) và ×2 (Sb)',
  ], { size: 14, after: 5 });
  box(6.73, 1.5, W - LM - 6.73, 1.7, { fill: 'mist', r: 0.1 });
  text(6.83, 1.55, W - LM - 6.93, 1.6, [
    '**Kết quả mong đợi:** Σ A·B = 0,5 × (0+0,5+1+1,5+2+3+4+6) = 9, nhân 2^{125+128−254} = 0,5 → 4,5',
    '[[teal:acc + 4,5 = 1,0 + 4,5 = 5,5]] (tương đương T = 36 theo đơn vị 0,25: 36 · 2^{−3})',
  ], { size: 14, after: 5 });
  const st = [['E', '8 tích theo đơn vị 0,25: 0, 1, 2, 3, 4, 6, 8, 12 × 1', 'T = 36'], ['M', 'đọc Sa, Sb, cộng exponent: 125 + 128 − 256 = −3', ''], ['X1', 'căn lề 36 · 2^{−3} = 4,5 với acc = 1,0', ''], ['X2', 'cộng chính xác: 5,5, tìm bit cao nhất', ''], ['X3', 'RNE một lần, pack', '0x40B00000']];
  const bw = 2.2, bg = 0.28;
  st.forEach((a, i) => {
    const x = LM + i * (bw + bg);
    box(x, 3.45, bw, 1.75, { fill: 'violet', fillT: 85, line: 'violet', r: 0.1, name: 'Tang ' + a[0] });
    text(x, 3.5, bw, 0.38, a[0], { size: 16, bold: true, color: 'violet', align: 'center', margin: 0 });
    text(x + 0.08, 3.9, bw - 0.16, 0.95, a[1], { size: 12, color: 'ink', align: 'center', margin: 0 });
    if (a[2]) text(x + 0.08, 4.75, bw - 0.16, 0.38, a[2], { size: 14, bold: true, color: 'teal', align: 'center', margin: 0 });
    if (i < 4) line(x + bw, 4.3, x + bw + bg, 4.3, { c: 'violet', w: 2 });
  });
  text(LM, 5.4, CW, 0.75, 'Kết quả [[teal:0x40B00000]] = 5,5 khớp golden model. Vì T là số nguyên chính xác và chỉ làm tròn ở cuối, mỗi lệnh `mx.dot` có **một** sai số làm tròn FP32, không tích lũy theo từng phần tử.', { size: 15 });
  text(LM, 6.25, CW, 0.65, 'Đặc biệt: Sa hoặc Sb = `0xFF` → NaN canonical `0x7FC00000` · acc là NaN → NaN · acc là Inf → giữ Inf · tràn → ±Inf · hỗ trợ đầy đủ subnormal.', { size: 13, color: 'deep' });
});

// ---- 21. Matmul
slide('CONTENT', 'Nhân ma trận MXFP4: C = A · B', '14 · Nhân ma trận', 'A là activation 8x64 quantize theo hàng, B là weight 64x8 lưu chuyển vị. Mỗi ô C cần 8 lệnh mx.dot. Kết quả khớp golden 64/64 ô.', (s) => {
  text(LM, 1.5, 6.1, 3.6, [
    'A: activation **8 × 64**, quantize theo hàng, block 32 dọc K',
    'B: weight **64 × 8**, lưu chuyển vị Bᵗ, quantize theo cột',
    'Mỗi ô C[i][j] = 2 block × 4 lệnh `mx.dot` = 8 lệnh, chuỗi phụ thuộc trên acc FP32',
    'Tổng: 64 ô × 8 = **512 lệnh mx.dot**, 4.096 phép nhân-cộng',
    'Mỗi block: `mx.lds` nạp scale A vào S0, scale B vào S1, không qua GPR',
    'Đối chứng: C thuần số nguyên trên cùng payload, cùng cấu trúc làm tròn nên khớp bit',
  ], { size: 14, bullet: true, after: 5 });
  code(6.95, 1.5, W - LM - 6.95, 3.6, [
    '// mx_matmul.c (rút gọn)',
    'mx_quantize(in_a,  pay_a,  sc_a,  M*KB);',
    'mx_quantize(in_bt, pay_bt, sc_bt, N*KB);',
    '',
    'for (i = 0; i < M; i++)',
    '  for (j = 0; j < N; j++)',
    '    c_mx[i*N+j] = mx_dot_vec(',
    '        pay_a  + i*KB, sc_a  + i*KB,',
    '        pay_bt + j*KB, sc_bt + j*KB, KB);',
    '',
    '// mx_dot_vec, mỗi block:',
    'MX_LDS(0, sa + i, 0);  MX_LDS(1, sb + i, 0);',
    'MX_DOT(acc, a0, b0, 0, 1);  // x 4 word'].join('\n'), { size: 12 });
  const st = [['64 / 64', 'teal', 'ô C khớp golden từng bit (cả đường MX và C thuần)'], ['2,58%', 'amber', 'sai số lượng tử hóa 4 bit trung bình (tối đa 7,65%) so với FP32, tính theo Σ|a·b|'], ['5.401 vs 684.099', 'violet', 'chu kỳ matmul: MX và C thuần RV32I']];
  st.forEach((a, i) => {
    const x = LM + i * (3.9 + 0.215);
    box(x, 5.3, 3.9, 1.55, { fill: 'mist', r: 0.1 });
    text(x + 0.15, 5.35, 3.6, 0.65, a[0], { size: 28, bold: true, color: a[1], valign: 'middle' });
    text(x + 0.15, 6.0, 3.6, 0.8, a[2], { size: 13, color: 'deep' });
  });
});

section('Kiểm chứng và kết quả');

// ---- 22. Moi truong test
slide('CONTENT', 'Môi trường test', '15 · Môi trường test', 'Mô phỏng bằng xsim, Questa và iverilog; tổng hợp bằng Quartus cho Cyclone IV và Vivado cho lõi baseline.', (s) => {
  const end = table(LM, 1.5, [1.95, 5.5, 4.68], [
    ['Thành phần', 'Công cụ', 'Ghi chú'],
    [{ t: '**Mô phỏng RTL**' }, 'Vivado xsim 2024.1 · Questa Intel FPGA 2021.2 · iverilog 12.0', '`run_iverilog.sh` (SIM=questa), `run_instr.sh [questa|xsim]`'],
    [{ t: '**Biên dịch C/asm**' }, '`riscv64-unknown-elf-gcc -march=rv32i -mabi=ilp32 -O2`, `crt0.S`, `link.ld`, `.insn`', 'Không sửa GCC/binutils. GCC 13.2.0 khi phát triển, 12.2.0 (Xilinx) trên máy này'],
    [{ t: '**Golden model**' }, 'Python 3.13, `fractions.Fraction`, `unittest`', 'Tính chính xác, không sai số ngoài ý muốn'],
    [{ t: '**Tổng hợp, timing**' }, 'Quartus 24.1std Lite, Cyclone IV E `EP4CE115F29C7` (DE2-115) · Vivado Artix-7 `xc7a100t` (chỉ lõi)', 'SDC `create_clock -period 20` + `derive_clock_uncertainty`, góc Slow 1200 mV 85°C'],
    [{ t: '**Chạy trên CPU**' }, '`top` = riscv_32i + imem + dmem; `tb_mx_cpu.sv`, `tb_coremark.sv`, `tb_instruction.sv`', 'imem `0x0`, dmem `0x10000`, ra ký tự `0x10000000`, mã thoát `0x10000004`, đếm chu kỳ `0x10000008`'],
  ], { size: 13 });
  text(LM, end + 0.2, CW, 1.1, '`tb_mx_cpu` kiểm bất biến mỗi chu kỳ: không có `StallF & PCSrcE`; forward từ M không lấy từ load/MX; `lw/sw` không lệch căn lề; mỗi kết quả MX ghi đúng một lần đúng rd; không hai nguồn ghi W cùng chu kỳ; `illegal_seen` đúng kỳ vọng.', { size: 13, color: 'deep' });
});

// ---- 23. Cac buoc test
slide('CONTENT', 'Các bước test', '16 · Các bước test', 'Tám bước từ golden model đến timing. Mỗi bước có lệnh chạy cụ thể trong repo.', (s) => {
  const steps = [
    ['Golden model tự kiểm', 'python3 mx/golden/test_mxfp4.py', '42 test: bảng E2M1, hòa RNE, saturate, subnormal, NaN, dot'],
    ['Sinh vector', 'python3 mx/golden/gen_vectors.py', 'seed 20261214, 5 file .hex, 17.844 lệnh (dot, cvt, amax, sscale…)'],
    ['Unit test khối MX', 'tb_mxfp4_unit.sv', '34.664 kết quả khớp bit-exact, 2 lượt: back-to-back, rồi hoán vị + bong bóng'],
    ['Chương trình tự kiểm trên CPU', 'gen_p3/p4/p6_tests.py → build.sh → run_iverilog.sh', 'p3_func (314 CHK), p3_illegal (50), p4_func (63), p4_illegal (71)'],
    ['Hazard và ngẫu nhiên', 'mx/sim/run_p6.sh', '21 chương trình p6_hazard (1.335 CHK), p6_rand_1..8 có mô hình Python'],
    ['Hồi quy RV32I', 'run_instr.sh · test_isa.c · CoreMark', '37/37 lệnh, 27/27 test; CoreMark 10 vòng: CRC khớp, 10.846.150 chu kỳ như baseline'],
    ['Mutation testing', 'mutate_cpu.py · mutate_p5.py · mutate_p6.py', '53 mutant CPU: 51 bị bắt, 2 tương đương. 18 mutant kernel: 17 bị bắt'],
    ['Kernel, matmul, timing', 'run_p5.sh · run_matmul.sh · Quartus STA', 'đo chu kỳ, so golden, đo slack, LE, FF'],
  ];
  const cw = (CW - 0.4) / 2, ch = 1.28;
  steps.forEach((st, i) => {
    const col = Math.floor(i / 4), row = i % 4;
    const x = LM + col * (cw + 0.4), y = 1.5 + row * (ch + 0.08);
    numCircle(x, y + 0.08, 0.5, i + 1, 'teal');
    text(x + 0.65, y, cw - 0.65, 0.34, st[0], { size: 15, bold: true, color: 'ink', margin: 2 });
    text(x + 0.65, y + 0.34, cw - 0.65, 0.3, `\`${st[1]}\``.replace(/`/g, ''), { size: 12, color: 'teal', margin: 2 });
    cur.rec.items[cur.rec.items.length - 1].mono = true;
    text(x + 0.65, y + 0.66, cw - 0.65, 0.6, st[2], { size: 13, color: 'deep', margin: 2 });
  });
});

// ---- 24. Ket qua
slide('CONTENT', 'Kết quả kiểm tra và hiệu năng', '17 · Kết quả', 'Số chu kỳ do chạy lại trên RTL hiện tại (kiến trúc B, xsim). Tăng tốc từ 13,7 lần (quantize) đến 788 lần (dot so với C float mềm).', (s) => {
  const tiles = [['42 / 42', 'test golden model'], ['37 / 37', 'lệnh RV32I, mỗi lệnh một test'], ['0,9255', 'CoreMark/MHz, CPI 1,426, CRC khớp'], ['64 / 64', 'ô matmul khớp golden']];
  tiles.forEach((a, i) => {
    const x = LM + i * (2.85 + 0.243);
    box(x, 1.5, 2.85, 1.15, { fill: 'mist', r: 0.1 });
    text(x + 0.1, 1.52, 2.65, 0.6, a[0], { size: 28, bold: true, color: 'green', valign: 'middle' });
    text(x + 0.1, 2.1, 2.65, 0.5, a[1], { size: 12, color: 'deep' });
  });
  const T = (t) => ({ t, m: true, align: 'right' }), X = (t) => ({ t, m: true, b: true, c: 'teal', align: 'right' });
  const end = table(LM, 2.85, [3.85, 1.25, 1.55, 1.2], [
    ['Kernel (đếm chu kỳ ở 0x10000008)', { t: 'Lệnh MX', align: 'right' }, { t: 'C thuần', align: 'right' }, { t: 'Tăng tốc', align: 'right' }],
    ['Quantize 1 vector, 1.024 phần tử', T('8.186'), T('112.260'), X('13,7×')],
    ['Dot 1.024 phần tử, vs C số nguyên tối ưu (bit-exact)', T('1.259'), T('148.151'), X('117,7×')],
    ['Dot, vs C "ngây thơ" (float mềm, lệch 6 ulp)', T('1.259'), T('991.989'), X('788×')],
    ['Matmul 8×64 · 64×8 (đã có payload)', T('5.401'), T('684.099'), X('126,7×')],
    ['Matmul gồm cả quantize A và B', T('13.608'), T('684.099'), X('50,3×')],
  ], { size: 13, minH: 0.38 });
  chart(pres.charts.BAR, [{ name: 'Tăng tốc (lần)', labels: ['Quantize', 'Dot (C tối ưu)', 'Dot (C float mềm)', 'Matmul', 'Matmul + quantize'], values: [13.7, 117.7, 788, 126.7, 50.3] }],
    8.65, 2.75, W - LM - 8.65, 3.25,
    { barDir: 'bar', chartColors: [THEME.colors.accent1], showLegend: false, showValue: true, dataLabelPosition: 'outEnd', dataLabelFontSize: 11, dataLabelColor: THEME.colors.dk1, dataLabelFontFace: '+mn-lt', dataLabelFormatCode: '0.0',
      catAxisLabelFontSize: 11, valAxisLabelFontSize: 10, catAxisLabelFontFace: '+mn-lt', valAxisLabelFontFace: '+mn-lt', catAxisLabelColor: THEME.colors.dk2, valAxisLabelColor: THEME.colors.dk2, catAxisOrientation: 'maxMin',
      valGridLine: { color: 'DDE7E5', size: 0.5 }, catGridLine: { style: 'none' }, valAxisLogScaleBase: 10, valAxisMinVal: 1, valAxisMaxVal: 10000, barGapWidthPct: 45,
      showTitle: true, title: 'Tăng tốc so với C thuần (lần, thang log)', titleFontSize: 12, titleColor: THEME.colors.dk2, titleFontFace: '+mn-lt' },
    { type: 'bar', labels: ['Quantize', 'Dot (C tối ưu)', 'Dot (C float mềm)', 'Matmul', 'Matmul + quantize'], values: [13.7, 117.7, 788, 126.7, 50.3], color: hx('teal'), title: 'Tăng tốc so với C thuần (lần, thang log)', log: true });
  text(LM, Math.max(end, 6.0) + 0.1, CW, 0.85, 'Số chu kỳ do tôi chạy lại trên RTL hiện tại (kiến trúc B, Vivado xsim, GCC 12.2). Số Phase 5 trong `MXFP4_ISA.md` (7.354 chu kỳ quantize, 875 chu kỳ dot) đo trên bản MX 2 tầng nên khác. C thuần dùng libgcc soft-float vì RV32I không có FPU. CoreMark lấy từ log Phase 6.', { size: 12, color: 'deep' });
});

// ---- 25. Tai nguyen + timing
slide('CONTENT', 'Tài nguyên và timing (Quartus)', '17 · Kết quả', 'Chia khối MX thành 5 tầng đưa slack từ -31 ns về +1,07 ns. Đường tới hạn nằm trong tầng X3 của khối MX, không ở logic hazard của CPU.', (s) => {
  const R = (t, c) => ({ t, m: true, align: 'right', c, b: !!c });
  const end = table(LM, 1.5, [2.3, 1.45, 1.6, 1.6], [
    ['', { t: 'Baseline', align: 'right' }, { t: 'MX 2 tầng', align: 'right' }, { t: 'MX Arch B', align: 'right' }],
    ['Setup slack (20 ns)', R('+1,546 ns'), R('−31,167 ns', 'rose'), R('+1,069 ns', 'green')],
    ['LE', R('~3.000'), R('6.775'), R('6.813')],
    ['Thanh ghi', R('1.499'), R('1.843'), R('2.049')],
    ['Fmax ước tính', R('~54,2 MHz'), R('< 50 MHz'), R('~52,8 MHz')],
  ], { size: 13, minH: 0.4 });
  chart(pres.charts.BAR, [{ name: 'Setup slack (ns)', labels: ['Baseline', 'MX 2 tầng', 'MX Arch B'], values: [1.546, -31.167, 1.069] }],
    LM, end + 0.2, 6.95, 6.85 - end - 0.2,
    { barDir: 'col', chartColors: [THEME.colors.accent1, THEME.colors.accent4, THEME.colors.accent6], showLegend: false, showValue: true, dataLabelPosition: 'outEnd', dataLabelFontSize: 12, dataLabelColor: THEME.colors.dk1, dataLabelFontFace: '+mn-lt', dataLabelFormatCode: '0.0',
      catAxisLabelFontSize: 11, valAxisLabelFontSize: 10, catAxisLabelFontFace: '+mn-lt', valAxisLabelFontFace: '+mn-lt', catAxisLabelColor: THEME.colors.dk2, valAxisLabelColor: THEME.colors.dk2, catAxisLabelPos: 'low',
      valGridLine: { color: 'DDE7E5', size: 0.5 }, catGridLine: { style: 'none' }, valAxisMinVal: -35, valAxisMaxVal: 5, valAxisMajorUnit: 10, barGapWidthPct: 60,
      showTitle: true, title: 'Setup slack (ns), góc Slow 85°C', titleFontSize: 12, titleColor: THEME.colors.dk2, titleFontFace: '+mn-lt' },
    { type: 'col', labels: ['Baseline', 'MX 2 tầng', 'MX Arch B'], values: [1.546, -31.167, 1.069], colors: [hx('teal'), hx('rose'), hx('green')], title: 'Setup slack (ns), góc Slow 85°C', min: -35, max: 5 });
  card(7.8, 1.5, W - LM - 7.8, 5.35, 'Đọc kết quả', [
    'Chia khối MX từ 2 lên 5 tầng đưa slack từ −31 ns về +1,07 ns, kém baseline ~0,48 ns.',
    'Đường tới hạn Arch B nằm trong tầng X3 (chuẩn hóa, cộng làm tròn 25 bit): 18,77 ns, 16 mức logic, không ở logic hazard/forward của CPU.',
    'Chi phí: +~3.800 LE, +550 thanh ghi so với baseline.',
    'Vivado baseline (chỉ lõi): 1.529 LUT, 1.595 FF, 0 DSP, WNS +2,459 ns, ~0,10 W.',
    'Mới đo góc Slow 85°C, chưa nạp kit thật. Chưa có Vivado và công suất cho bản MX.',
  ], { bullet: true, tc: 'amber', size: 13, after: 6 });
});

// ---- 26. Ket luan
slide('END', 'Kết luận và việc còn lại', '', 'Tóm tắt: đã đạt các mục tiêu chính. Còn lại là Vivado và công suất cho bản MX, kiểm thêm góc timing, và các tối ưu.', (s) => {
  const cw = (CW - 0.25) / 2;
  const dk = (x, title, items, tc) => {
    box(x, 1.6, cw, 3.7, { fill: 'paper', fillT: 90, r: 0.1, name: 'The ' + title });
    text(x + 0.2, 1.7, cw - 0.4, 0.45, title, { size: 18, bold: true, color: tc });
    text(x + 0.2, 2.2, cw - 0.4, 3.05, items, { size: 14, bullet: true, color: 'paper', after: 6 });
  };
  dk(LM, 'Đã hoàn thành', ['Lõi RV32I 5 tầng đạt chỉ tiêu: 0,9255 CoreMark/MHz, ~1.500 LUT (Vivado), slack dương ở 50 MHz; 37/37 lệnh có test riêng', '9 lệnh MXFP4, phần cứng tự chọn scale, dot 8 phần tử một lần làm tròn', 'Khối MX 5 tầng, hazard đầy đủ, timing đạt ở 20 ns (STA)', 'Bit-exact với golden trên 34.664 kết quả; hazard, random, mutation đều qua', 'Matmul MXFP4 nhanh 50× (gồm quantize) đến 127× so với RV32I thuần'], 'mist');
  dk(LM + cw + 0.25, 'Còn lại', ['Tổng hợp bản MX bằng Vivado (LUT, FF, Fmax) và đo công suất bản MX', 'Kiểm góc Slow 0°C và Fast, nạp thử lên DE2-115', 'Tối ưu: đọc `acc` trễ để chuỗi `mx.dot` không stall; write-through cho scale', 'Unroll vòng quantize để giảm stall load/branch', 'Cập nhật số liệu mới vào `MXFP4_ISA.md`'], 'mist');
  text(LM, 5.5, CW, 0.9, '[[mist:MXFP4]] đem lại ~7,5× giảm bộ nhớ cho tensor, và lệnh custom đưa phép tính đó vào một lõi RV32I nhỏ trên FPGA với tăng tốc hàng chục đến hàng trăm lần so với phần mềm.', { size: 18, color: 'paper', align: 'center', valign: 'middle' });
  text(LM, 6.45, CW, 0.4, 'Cảm ơn đã lắng nghe. Xin mời đặt câu hỏi.', { size: 16, color: 'mist', align: 'center' });
});

// ================================================================== xuat file + preview
function previewHtml() {
  const PX = 96, esc = (t) => t.replace(/&/g, '&amp;').replace(/</g, '&lt;');
  const rgba = (h, t) => { const a = 1 - (t || 0) / 100; return `rgba(${parseInt(h.slice(0, 2), 16)},${parseInt(h.slice(2, 4), 16)},${parseInt(h.slice(4, 6), 16)},${a})`; };
  const css = (o) => `left:${o.x * PX}px;top:${o.y * PX}px;width:${o.w * PX}px;height:${o.h * PX}px;`;
  const parasHtml = (paras, mono) => paras.map((p) => {
    const runs = p.runs.map((r) => `<span style="font-size:${r.size * PX / 72}px;font-weight:${r.b ? 700 : 400};color:#${hx(r.c)};font-family:${r.m || mono ? "'Liberation Mono','Courier New',monospace" : "'Liberation Sans',Arial,sans-serif"};${r.sup ? 'vertical-align:super;font-size:' + r.size * 0.7 * PX / 72 + 'px;' : ''}${r.sub ? 'vertical-align:sub;font-size:' + r.size * 0.7 * PX / 72 + 'px;' : ''}">${esc(r.t)}</span>`).join('');
    return `<div style="${p.bullet ? 'padding-left:' + 14 * PX / 72 + 'px;text-indent:-' + 14 * PX / 72 + 'px;' : ''}margin-bottom:${(p.after || 0) * PX / 72}px;text-align:${p.align || 'left'};line-height:1.2">${p.bullet ? '<span style="display:inline-block;width:' + 14 * PX / 72 + 'px;text-indent:0">•</span>' : ''}${runs}</div>`;
  }).join('');
  let h = '<!DOCTYPE html><html><head><meta charset="utf-8"><style>body{margin:0;background:#888}.sl{position:relative;width:1280px;height:720px;overflow:hidden;margin:0 0 6px;}.a{position:absolute;box-sizing:border-box}</style></head><body>';
  REC.forEach((rec, idx) => {
    const dark = rec.layout !== 'CONTENT';
    h += `<div class="sl" id="s${rec.n}" style="background:#${dark ? THEME.colors.dk2 : 'FFFFFF'}">`;
    if (rec.layout === 'CONTENT' || rec.layout === 'END') {
      h += `<div class="a" style="${css({ ...PH_TITLE })}display:flex;align-items:center;font:bold ${32 * PX / 72}px 'Liberation Sans';color:#${dark ? 'FFFFFF' : THEME.colors.dk1}">${esc(rec.title)}</div>`;
      h += `<div class="a" style="left:${LM * PX}px;top:${7.08 * PX}px;font:${10 * PX / 72}px 'Liberation Sans';color:#${dark ? THEME.colors.lt2 : THEME.colors.dk2}">MXFP4 · RISC-V RV32I</div><div class="a" style="right:${LM * PX}px;top:${7.08 * PX}px;font:${10 * PX / 72}px 'Liberation Sans';color:#${dark ? THEME.colors.lt2 : THEME.colors.dk2}">${rec.n}</div>`;
    }
    rec.items.forEach((it) => {
      if (it.k === 'ph') {
        if (it.which === 'title') h += `<div class="a" style="left:${0.8 * PX}px;top:${1.35 * PX}px;width:${11.7 * PX}px;height:${2.1 * PX}px;font:bold ${40 * PX / 72}px 'Liberation Sans';color:#fff;line-height:1.2">${esc(rec.title)}</div>`;
        else h += `<div class="a" style="left:${0.8 * PX}px;top:${3.6 * PX}px;width:${10.8 * PX}px;height:${1.2 * PX}px;font:${20 * PX / 72}px 'Liberation Sans';color:#${THEME.colors.lt2};line-height:1.2">${esc(it.text)}</div>`;
      } else if (it.k === 'rect') {
        h += `<div class="a" style="${css(it)}${it.fill ? 'background:' + rgba(it.fill, it.fillT) + ';' : ''}${it.line ? 'border:' + it.lw * PX / 72 + 'px ' + (it.dash ? 'dashed' : 'solid') + ' #' + it.line + ';' : ''}${it.r ? 'border-radius:' + it.r * PX + 'px;' : ''}"></div>`;
      } else if (it.k === 'text') {
        h += `<div class="a" style="${css(it)}padding:${it.mg * PX / 72}px;${it.fill ? 'background:' + rgba(it.fill, it.fillT) + ';' : ''}${it.line ? 'border:1px solid #' + it.line + ';' : ''}${it.r ? 'border-radius:' + it.r * PX + 'px;' : ''}display:flex;flex-direction:column;justify-content:${it.valign === 'middle' ? 'center' : 'flex-start'};overflow:visible;color:#000">${parasHtml(it.paras, it.mono)}</div>`;
      } else if (it.k === 'line') {
        const dx = it.x2 - it.x1, dy = it.y2 - it.y1, len = Math.hypot(dx, dy) * PX, ang = Math.atan2(dy, dx) * 180 / Math.PI;
        h += `<div class="a" style="left:${it.x1 * PX}px;top:${it.y1 * PX - it.w / 2}px;width:${len}px;height:${it.w}px;background:#${it.c};transform-origin:0 50%;transform:rotate(${ang}deg)"></div>`;
        const ex = it.x2 * PX, ey = it.y2 * PX;
        if (it.arrow) h += `<div class="a" style="left:${ex - 6}px;top:${ey - 6}px;width:12px;height:12px;background:#${it.c};clip-path:polygon(0 0,100% 50%,0 100%);transform-origin:50% 50%;transform:rotate(${ang}deg)"></div>`;
        if (it.both) h += `<div class="a" style="left:${it.x1 * PX - 6}px;top:${it.y1 * PX - 6}px;width:12px;height:12px;background:#${it.c};clip-path:polygon(0 0,100% 50%,0 100%);transform:rotate(${ang + 180}deg)"></div>`;
      } else if (it.k === 'table') {
        let yy = it.y;
        it.cells.forEach((row, ri) => {
          let xx = it.x;
          row.forEach((c, ci) => {
            h += `<div class="a" style="left:${xx * PX}px;top:${yy * PX}px;width:${it.colW[ci] * PX}px;height:${it.rowH[ri] * PX}px;padding:${3 * PX / 72}px ${6 * PX / 72}px;border:1px solid #C9D8D6;background:${c.head ? '#' + THEME.colors.dk2 : (c.fill ? '#' + c.fill : 'transparent')};display:flex;flex-direction:column;justify-content:center;overflow:hidden">${parasHtml(c.paras)}</div>`;
            xx += it.colW[ci];
          });
          yy += it.rowH[ri];
        });
      } else if (it.k === 'chart') {
        h += `<div class="a" style="${css(it)}border:1px dashed #9ab;font:${12 * PX / 72}px 'Liberation Sans';color:#${THEME.colors.dk2}"><div style="padding:4px 8px">${esc(it.title || '')}</div>`;
        const n = it.values.length, ih = it.h * PX - 60, iw = it.w * PX - 20;
        const min = it.min !== undefined ? it.min : 0, max = it.max !== undefined ? it.max : Math.max(...it.values);
        it.values.forEach((v, i) => {
          if (it.type === 'col') {
            const bw = iw / n * 0.6, zero = (0 - min) / (max - min), top = Math.max(v, 0), bot = Math.min(v, 0);
            const y0 = 30 + ih * (1 - (top - min) / (max - min)), y1 = 30 + ih * (1 - (bot - min) / (max - min));
            h += `<div class="a" style="left:${10 + i * iw / n + iw / n * 0.2}px;top:${y0}px;width:${bw}px;height:${Math.max(2, y1 - y0)}px;background:#${(it.colors ? it.colors[i] : it.color)}"></div><div class="a" style="left:${10 + i * iw / n}px;top:${30 + ih + 4}px;width:${iw / n}px;text-align:center">${esc(it.labels[i])}</div><div class="a" style="left:${10 + i * iw / n}px;top:${y0 - 16}px;width:${iw / n}px;text-align:center">${v}</div>`;
          } else {
            const bh = ih / n * 0.6, frac = it.log ? Math.log10(v) / 4 : v / max;
            h += `<div class="a" style="left:${it.w * PX * 0.38}px;top:${30 + i * ih / n}px;width:${it.w * PX * 0.58 * frac}px;height:${bh}px;background:#${it.color}"></div><div class="a" style="left:6px;top:${30 + i * ih / n}px;width:${it.w * PX * 0.36}px;font-size:11px">${esc(it.labels[i])}</div><div class="a" style="left:${it.w * PX * 0.38 + it.w * PX * 0.58 * frac + 4}px;top:${30 + i * ih / n}px">${v}</div>`;
          }
        });
        h += '</div>';
      }
    });
    h += '</div>';
  });
  return h + "<script>var n=(location.hash||'#1').slice(1);document.querySelectorAll('.sl').forEach(function(e){e.style.display=e.id==='s'+n?'block':'none'});</script></body></html>";
}

(async () => {
  await pres.writeFile({ fileName: OUT });
  await applyTheme(OUT, THEME);
  console.log('wrote', OUT, '(' + REC.length + ' slides)');
  if (QA_DIR) { fs.mkdirSync(QA_DIR, { recursive: true }); fs.writeFileSync(path.join(QA_DIR, 'preview.html'), previewHtml()); }
  if (WARN.length) { console.log('CANH BAO (' + WARN.length + '):'); WARN.forEach((w) => console.log('  ' + w)); } else if (WIDTHS) console.log('Khong co canh bao do vua chu.');
})().catch((e) => { console.error(e); process.exit(1); });
