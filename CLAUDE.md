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

## Postupy a značení podle skript (Funkce komplexní proměnné)
Skripta jsou v repu: `podklady/funkce_komplexni_promenne.pdf` a text `podklady/skripta-fkp.txt` (uživatel souhlasil se zveřejněním).
Kapitola 10 = sbírka „Příklady k procvičení“ (10.1, 10.2, …) – když uživatel pošle číslo
příkladu, dohledat zadání tam (`grep -n "Příklad 10.23" podklady/skripta-fkp.txt`).
- Intervaly `\langle 0,1\rangle`, okolí `U(z_0,R)`, prstencové `P(z_0)`, `\operatorname{int}\gamma`, `\langle\gamma\rangle`.
- Derivace/holomorfnost (věta 3.4): $u,v$, spojité parciální derivace ⇒ diferencovatelné, C-R
  $u_x=v_y$, $u_y=-v_x$; $f'=u_x+iv_x$. Holomorfní na Ω = derivace v každém bodě otevřené Ω.
- Harmonická (def. 3.7): $C^2$ na M a $\Delta\phi=\phi_{xx}+\phi_{yy}=0$. Sdružená $v$: z C-R (př. 3.13).
- Křivkový integrál (věta 5.5): $\int_\gamma f\,dz=\int_a^b f(\gamma(t))\gamma'(t)\,dt$.
- Cauchyho věta 5.7/5.8 (holomorfní uvnitř ⇒ 0), věta 5.10 (víc singularit → rozdělit na malé kružnice).
- Cauchyho vzorce (věta 5.11): $f^{(n)}(z_0)=\frac{n!}{2\pi i}\int_\gamma\frac{f(z)}{(z-z_0)^{n+1}}dz$.
  „Ověřte použití“: γ jednoduchá, uzavřená, po částech hladká, kladně orient.; f holomorfní na int γ,
  spojitá na int γ ∪ ⟨γ⟩; $z_0\in\operatorname{int}\gamma$.
- Primitivní funkce (věta 5.22): $\int_\gamma f=F(k.b.)-F(p.b.)$.
- Taylor (věta 7.13, př. 7.15): nejdřív „f je holomorfní na $U(z_0,R)$“, pak geometrická řada;
  R = vzdálenost $z_0$ k nejbližší singularitě.
- Singularity (věta 8.6): limita konečná = odstranitelná, ∞ = pól (násobnost n: $\lim(z-z_0)^nf\in\mathbb{C}\setminus\{0\}$), neex. = podstatná.
- Rezidua (věta 9.3): jednoduchý pól $f/g$: $f(z_0)/g'(z_0)$; pól násobnosti k:
  $\frac{1}{(k-1)!}\lim\frac{d^{k-1}}{dz^{k-1}}\big((z-z_0)^kf\big)$; podstatná → Laurentova řada, $a_{-1}$.
- Reziduová věta 9.6: $\int_\gamma f=2\pi i\sum\operatorname{res}$ (singularity uvnitř γ).
- Reálné integrály (9.3): $\int_0^{2\pi}R(\sin,\cos)$: $z=e^{ix}$, $dx=\frac{dz}{iz}$;
  $\int_{-\infty}^{\infty}P/Q=2\pi i\sum_{\operatorname{Im}z_k>0}\operatorname{res}$.
