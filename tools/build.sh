#!/bin/sh
# Writes tools/render.html: a page that draws every svg/*.svg onto a 256 px canvas and shows a
# contact sheet. Serve it (python -m http.server, from tools/), open it in a browser, and run
#   await window.ready; JSON.stringify(window.out)
# in the console: a {name: "data:image/png;base64,..."} map to save as png/<name>.png.
cd "$(dirname "$0")/.."
{
  echo '<!doctype html><meta charset=utf-8><body style="margin:0;background:#2b2b2b;font:13px system-ui;color:#ddd"><div id=g style="display:grid;grid-template-columns:repeat(6,150px);gap:14px;padding:16px"></div><script>const icons={'
  for f in svg/*.svg; do echo "\"$(basename "$f" .svg)\":\"data:image/svg+xml;base64,$(base64 -w0 "$f")\","; done
  echo '};window.out={};const g=document.getElementById("g");window.ready=Promise.all(Object.entries(icons).map(([n,u])=>new Promise(r=>{const i=new Image();i.onload=()=>{const c=document.createElement("canvas");c.width=c.height=256;c.getContext("2d").drawImage(i,0,0,256,256);out[n]=c.toDataURL("image/png");const d=document.createElement("div");d.style.textAlign="center";d.innerHTML=`<img src="${out[n]}" width=96 style="display:block;margin:0 auto 6px"><img src="${out[n]}" width=24> ${n}`;g.appendChild(d);r()};i.src=u})));</script>'
} > tools/render.html
