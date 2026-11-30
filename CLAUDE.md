# Hodinky – kalkulačka příkladů na chytré hodinky

Uživatel pošle fotku příkladů → spočítat → zobrazit na hodinkách.

## Postup při každé nové fotce
1. Spočítat všechny příklady z fotky (pečlivě, ověřit výsledek).
2. **Přepsat celý `priklady.txt`** – obsahuje VŽDY jen příklady z poslední fotky/zprávy
   (pošle 5 → bude tam jen 5, pošle 1 → jen 1). Starý obsah vždy smazat.
3. Spustit `sh publish.sh "popis"` (sestaví `content.json` přes KaTeX a pushne).
   Musí vypsat `NAHRÁNO`.

## Formát `priklady.txt`
- `# 10.23 c) $f(z)=ze^z$` – nadpis příkladu (číslo ze sbírky/testu, pokud je, + zadání)
- `$$...$$` – vzorec na samostatném řádku
- `> Výsledek: $...$` – zelený rámeček s výsledkem (na konci každého příkladu)
- běžný text s `$inline$` a `**tučně**`, česky, stručně

## Pravidla pro malý displej (~240 px)
- Zápis jako ve vzorových řešeních: postup krok za krokem, ale stručně.
- Řádek vzorce max. ~18 znaků. Delší rozdělit: víc `$$` řádků nebo
  `\begin{aligned}...\\&\quad ...\end{aligned}`.
- Ověřit, že žádný vzorec nepřetéká (Playwright, viewport 240×240, `.dm` scrollWidth).
