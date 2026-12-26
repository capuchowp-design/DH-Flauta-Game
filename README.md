# DH Flauta Doce Game

Game estilo Guitar Hero para aprender os hinos na **flauta doce soprano**, tocando a **melodia (soprano)**.

- **Tela deitada (paisagem):** os furos da flauta ficam nas duas laterais. As notas **saem do centro** e correm até o furo que deve ser tampado.
- **Mãos:** polegar **T** e furos **1 a 3** = mão esquerda; furos **4 a 7** = mão direita. Por padrão a tela é **espelhada** (celular com a traseira no peito: a esquerda da tela é a mão direita). Dá para trocar em Configurações ou ao abrir o hino.
- **Jogo:** na hora da nota seus dedos precisam estar na **posição** dela (furo sem nota = dedo fora da tela). Notas repetidas: continue segurando. Nota com **½** = meio furo (polegar em pinça, ou o botão azul ½ nos furos 6 e 7).
- **Digitação:** barroca (inglesa), Dó5 a Ré7 (tabela da Dolmetsch). Fica em `FING` no `index.html`; para acrescentar a germânica, crie `FING.germanica` com a mesma estrutura (e `FING_NAMES`): a opção aparece sozinha em Configurações.
- **Oitava:** a flauta soprano começa no Dó5; a voz sobe oitavas inteiras no deslocamento que deixa menos notas fora do alcance (as poucas que sobram são dobradas de oitava).
- **Modos:** Normal (digitação) e Fácil (basta tocar no tempo). Velocidade de 40% a 120%, tolerância, velocidade da queda, nomes das notas (Dó Ré Mi ou C D E).
- **Partitura** em clave de Sol no topo, acompanhando a música.
- **Teclado:** 1 a 8 = T,1…7 (Shift = meio furo), Esc = pausa.

## Sons
`sons/flauta/` vem da soundfont **FluidR3 GM** (instrumento Recorder), via gleitz/midi-js-soundfonts. Veja `baixar-sons.sh`.

## Publicar
Suba tudo no GitHub Pages. A cada versão nova, mude `CACHE_NAME` em `sw.js`.
Para o APK: Actions → "Gerar APK". Os IDs do AdMob vêm como TESTE: troque antes de publicar (veja `PUBLICAR-PLAY.md`).

## Modo leve e offline
- **Modo leve ⚡**: liga sozinho em celular fraco (memória ≤ 2 GB ou ≤ 4 núcleos), pelo botão ⚡ na tela inicial ou com `?lite=1` no endereço (`?lite=0` desliga naquela visita). Desliga animações/sombras, limita a resolução do desenho (DPR ≤ 1,5), tira o reverb e desenha a ~30 quadros/s — a lógica de acerto e o som continuam no tempo normal, sem mudar a jogabilidade.
- **Áudios offline**: botão "⬇ Baixar áudios para usar offline" na tela inicial guarda os sons da flauta (`sons/flauta/`) no aparelho para a versão web/PWA; no APK os sons já vão dentro do app. Hinos abertos também ficam em cache.
