// Převede priklady.txt na content.json (matematika se vykreslí KaTeXem už tady,
// takže hodinky nepotřebují žádný JavaScript navíc ani internet).
//
// Formát priklady.txt:
//   # 10.23 c) $f(z)=ze^z$    nový příklad (nadpis; text před prvním $ je zkratka v menu)
//   $$ ... $$                  vzorec na samostatném řádku
//   > Výsledek: $...$          zvýrazněný výsledek
//   obyčejný text s $inline$ matematikou a **tučným** textem
//   <svg ...>...</svg>        obrázek na jednom řádku (vloží se beze změny)
//   prázdné řádky se ignorují
var fs = require('fs');
var path = require('path');
var katex = require('katex');

var ROOT = path.join(__dirname, '..');
var APP_VERSION = 3;
var src = fs.readFileSync(path.join(ROOT, 'priklady.txt'), 'utf8');

function esc(s) {
  return s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
}
function tex(t, display) {
  return katex.renderToString(t, { displayMode: display, output: 'html', throwOnError: true, strict: false });
}
function inline(s) {
  var out = '';
  var parts = s.split(/(\$[^$]+\$)/);
  for (var i = 0; i < parts.length; i++) {
    var p = parts[i];
    if (!p) continue;
    if (p.charAt(0) === '$' && p.length > 2) out += tex(p.slice(1, -1), false);
    else out += esc(p).replace(/\*\*(.+?)\*\*/g, '<b>$1</b>');
  }
  return out;
}

var cards = [];
var cur = null;
src.split(/\r?\n/).forEach(function (raw, n) {
  var line = raw.trim();
  if (!line) return;
  try {
    if (line.indexOf('# ') === 0) {
      var head = line.slice(2).trim();
      var label = head.split('$')[0].trim() || ('Příklad ' + (cards.length + 1));
      cur = { label: label, head: inline(head), body: '' };
      cards.push(cur);
      return;
    }
    if (!cur) { cur = { label: 'Příklad 1', head: '', body: '' }; cards.push(cur); }
    var m = line.match(/^\$\$(.+)\$\$$/);
    if (line.indexOf('<svg') === 0) cur.body += '<div class="pic">' + line + '</div>';
    else if (m) cur.body += '<div class="dm">' + tex(m[1], true) + '</div>';
    else if (line.indexOf('> ') === 0) cur.body += '<div class="res">' + inline(line.slice(2)) + '</div>';
    else cur.body += '<p>' + inline(line) + '</p>';
  } catch (e) {
    console.error('Chyba na řádku ' + (n + 1) + ': ' + e.message);
    process.exit(1);
  }
});

var html = '';
if (cards.length > 1) {
  html += '<div class="nav">';
  cards.forEach(function (c, i) { html += '<a href="#p' + (i + 1) + '">' + (i + 1) + ' · ' + esc(c.label) + '</a>'; });
  html += '</div>';
}
cards.forEach(function (c, i) {
  html += '<div class="card" id="p' + (i + 1) + '"><h2>' + (cards.length > 1 ? (i + 1) + '. ' : '') + c.head + '</h2>' +
    c.body + (cards.length > 1 ? '<a class="up" href="#top">↑ nahoru</a>' : '') + '</div>';
});
// Starší verze stránky (bez window.APP_VERSION) se sama jednou obnoví, aby načetla nové styly.
html += '<img src="reload.gif" alt="" style="display:none" onerror="if(!window.APP_VERSION){location.reload()}">';

var data = { v: Date.now(), app: APP_VERSION, title: '', html: html };
fs.writeFileSync(path.join(ROOT, 'content.json'), JSON.stringify(data) + '\n');
console.log('OK: ' + cards.length + ' příklad(ů), ' + Math.round(html.length / 1024) + ' kB');
