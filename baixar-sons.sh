#!/usr/bin/env bash
# Baixa o Tone.js e os sons da flauta doce (soundfont FluidR3 GM, via gleitz/midi-js-soundfonts) para dentro do projeto.
# Uso no Codespace, na pasta do projeto:   bash baixar-sons.sh
set -uo pipefail
mkdir -p lib sons/flauta
echo "Baixando Tone.js..."
curl -fsSL -o lib/Tone.js "https://cdnjs.cloudflare.com/ajax/libs/tone/14.8.49/Tone.js" \
 || curl -fsSL -o lib/Tone.js "https://cdn.jsdelivr.net/npm/tone@14.8.49/build/Tone.js" \
 || { echo "Falha ao baixar o Tone.js"; exit 1; }
echo "Baixando a soundfont da flauta doce..."
curl -fsSL --max-time 120 -o /tmp/recorder-mp3.js "https://raw.githubusercontent.com/gleitz/midi-js-soundfonts/gh-pages/FluidR3_GM/recorder-mp3.js" \
 || { echo "Falha ao baixar a soundfont"; exit 1; }
python3 - <<'PY'
import re,base64,json
s=open('/tmp/recorder-mp3.js').read()
want={'C4':'C4','Eb4':'Ds4','Gb4':'Fs4','A4':'A4','C5':'C5','Eb5':'Ds5','Gb5':'Fs5','A5':'A5','C6':'C6','Eb6':'Ds6','Gb6':'Fs6','A6':'A6','C7':'C7'}
names=[]
for k,v in want.items():
    m=re.search(r'"%s":\s*"data:audio/mp3;base64,([^"]+)"'%k,s)
    open('sons/flauta/%s.mp3'%v,'wb').write(base64.b64decode(m.group(1))); names.append(v)
json.dump(names,open('sons/flauta/index.json','w'))
print(len(names),'sons salvos')
PY
echo "OK. Agora rode:  bash gerar-apk.sh   (envia tudo para o GitHub e gera o APK)"
