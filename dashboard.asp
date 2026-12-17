<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="color-scheme" content="dark light">
<script>(function(){var t;try{t=localStorage.getItem("rtdash_theme")}catch(e){}if(!t)t=matchMedia("(prefers-color-scheme: light)").matches?"light":"dark";document.documentElement.dataset.theme=t;var l;try{l=localStorage.getItem("rtdash_lang")}catch(e){}if(!l)l=(navigator.language||"en").slice(0,2)==="tr"?"tr":"en";window.RT_LANG=l;window.RT_LOCALE=l==="tr"?"tr-TR":"en-US";window.rtTr=function(x){return x};document.documentElement.lang=l})()</script>
<meta http-equiv="Cache-Control" content="no-store">
<title>RT-BE92U · Orbit</title>
<style>
:root{
  --bg:#05070b; --bg2:#0a0e15;
  --panel:rgba(16,20,29,.66); --panel-solid:#0e121a;
  --line:rgba(var(--w),.07); --line2:rgba(var(--w),.12);
  --text:#eef2f8; --muted:#9aa5b8; --dim:#7a869a;
  --b24:#ffb454; --b5:#5cc8ff; --b6:#b497ff; --wired:#7be0b0;
  --ok:#5eeaa8; --warn:#ffb454; --bad:#ff6b7a;
  --down:#e9f1ff; --up:#ff8fb8;
  --r:20px;
  --font:"Inter","Geist",ui-sans-serif,-apple-system,BlinkMacSystemFont,"SF Pro Display","Segoe UI",Roboto,system-ui,sans-serif;
  --mono:ui-monospace,"SF Mono","Geist Mono","JetBrains Mono",Menlo,Consolas,monospace;
  --rail:84px;
  --w:255,255,255;
}
*{box-sizing:border-box;margin:0;padding:0}
html,body{height:100%}
body{background:var(--bg);color:var(--text);font:14px/1.45 var(--font);-webkit-font-smoothing:antialiased;overflow:hidden;
  font-feature-settings:"tnum" 1,"cv11" 1,"ss01" 1}
button{font:inherit;color:inherit;background:none;border:0;cursor:pointer}
a{color:inherit;text-decoration:none}
svg{display:block}
.i{width:20px;height:20px;fill:none;stroke:currentColor;stroke-width:1.7;stroke-linecap:round;stroke-linejoin:round}
.mono{font-family:var(--mono);font-variant-numeric:tabular-nums}

/* ───────── shell ───────── */
.app{height:100vh;height:100dvh;display:grid;grid-template-columns:var(--rail) 1fr;position:relative;isolation:isolate}
.app::before{content:"";position:absolute;inset:0;z-index:-1;pointer-events:none;
  background:
   radial-gradient(900px 600px at 55% 38%,rgba(92,200,255,.07),transparent 65%),
   radial-gradient(700px 500px at 85% 90%,rgba(180,151,255,.07),transparent 60%),
   radial-gradient(600px 400px at 10% 100%,rgba(255,180,84,.045),transparent 60%),
   radial-gradient(rgba(var(--w),.05) 1px,transparent 1.2px) 0 0/26px 26px;
  -webkit-mask:radial-gradient(ellipse at 50% 45%,#000 30%,transparent 95%);mask:radial-gradient(ellipse at 50% 45%,#000 30%,transparent 95%)}

/* rail */
.rail{display:flex;flex-direction:column;align-items:center;padding:18px 0 16px;gap:6px;border-right:1px solid var(--line);
  background:linear-gradient(180deg,rgba(var(--w),.025),rgba(var(--w),0))}
.logo{width:42px;height:42px;border-radius:14px;display:grid;place-items:center;margin-bottom:18px;position:relative;
  background:radial-gradient(circle at 30% 25%,#2a3550,#0f1522 70%);border:1px solid var(--line2);box-shadow:0 8px 24px -8px rgba(92,200,255,.45),inset 0 1px 0 rgba(var(--w),.12)}
.logo svg{width:24px;height:24px}
.nav{display:flex;flex-direction:column;gap:6px;width:100%;padding:0 10px}
.nav a{position:relative;display:flex;flex-direction:column;align-items:center;gap:5px;padding:11px 4px 9px;border-radius:14px;color:var(--muted);
  font-size:10.5px;line-height:1.15;text-align:center;letter-spacing:.01em;transition:color .2s,background .2s}
.nav a:hover{color:var(--text);background:rgba(var(--w),.04)}
.nav a.on{color:var(--text);background:linear-gradient(180deg,rgba(var(--w),.09),rgba(var(--w),.03));box-shadow:inset 0 0 0 1px var(--line2),0 10px 26px -14px rgba(92,200,255,.55)}
.nav a.on::before{content:"";position:absolute;left:-10px;top:22%;bottom:22%;width:3px;border-radius:0 3px 3px 0;background:linear-gradient(var(--b5),var(--b6));box-shadow:0 0 14px var(--b5)}
.nav a.on .i{color:var(--b5)}
.rail .sp{flex:1}
.railstat{display:flex;flex-direction:column;align-items:center;gap:6px;font-size:10px;color:var(--muted)}
.dot{width:8px;height:8px;border-radius:50%;background:var(--ok);box-shadow:0 0 0 0 rgba(94,234,168,.6);animation:ping 2.4s infinite}
@keyframes ping{0%{box-shadow:0 0 0 0 rgba(94,234,168,.55)}70%,100%{box-shadow:0 0 0 9px rgba(94,234,168,0)}}

/* main */
main{display:flex;flex-direction:column;min-width:0;min-height:0}
.top{height:60px;flex:none;display:flex;align-items:center;justify-content:space-between;padding:0 28px;gap:16px}
.crumb{display:flex;align-items:baseline;gap:12px;min-width:0}
.crumb h1{font-size:15px;font-weight:600;letter-spacing:.01em;white-space:nowrap}
.crumb span{color:var(--dim);font-size:12.5px;white-space:nowrap}
.chips{display:flex;gap:10px;align-items:center}
.chip{display:inline-flex;align-items:center;gap:8px;height:30px;padding:0 12px;border-radius:999px;font-size:12px;color:var(--muted);
  background:rgba(var(--w),.035);border:1px solid var(--line);white-space:nowrap}
.chip b{color:var(--text);font-weight:500}
button.chip{cursor:pointer;justify-content:center;min-width:34px}
.chip .i{width:15px;height:15px}
.chip .live{width:6px;height:6px;border-radius:50%;background:var(--b5);box-shadow:0 0 10px var(--b5);animation:blink 1.6s infinite}
@keyframes blink{50%{opacity:.35}}
.views{flex:1;min-height:0;position:relative}
.view{position:absolute;inset:0;overflow:auto;opacity:0;visibility:hidden;transform:translateY(8px);transition:opacity .35s ease,transform .35s ease,visibility 0s .35s;scrollbar-width:thin;scrollbar-color:#242b38 transparent}
.view.on{opacity:1;visibility:visible;transform:none;transition:opacity .35s ease,transform .35s ease}
.foot{flex:none;height:34px;display:flex;align-items:center;justify-content:center;font-size:11.5px;color:var(--dim);border-top:1px solid var(--line)}
.foot a{color:var(--muted);margin-left:4px;border-bottom:1px solid var(--line2)}
.foot a:hover{color:var(--text)}

/* glass */
.glass{position:relative;border-radius:var(--r);background:linear-gradient(180deg,rgba(var(--w),.045),rgba(var(--w),.012)),var(--panel);
  border:1px solid var(--line);backdrop-filter:blur(22px) saturate(1.3);-webkit-backdrop-filter:blur(22px) saturate(1.3);
  box-shadow:0 30px 60px -30px rgba(0,0,0,.7),inset 0 1px 0 rgba(var(--w),.07)}
.eyebrow{font-size:10.5px;letter-spacing:.14em;text-transform:uppercase;color:var(--dim);font-weight:600}
.btn{display:inline-flex;align-items:center;justify-content:center;gap:8px;height:38px;padding:0 16px;border-radius:12px;font-size:13px;font-weight:550;
  background:rgba(var(--w),.06);border:1px solid var(--line2);transition:background .2s,transform .15s,border-color .2s,opacity .2s}
.btn:hover{background:rgba(var(--w),.1)}
.btn:active{transform:scale(.97)}
.btn[disabled]{opacity:.5;pointer-events:none}
.btn.pri{background:linear-gradient(180deg,#f5f8ff,#c9d6ee);color:#0a0f18;border-color:transparent;box-shadow:0 10px 26px -10px rgba(160,200,255,.6)}
.btn.pri:hover{background:linear-gradient(180deg,#fff,#d8e3f8)}
.btn.danger{color:#ffb0b9;border-color:rgba(255,107,122,.28);background:rgba(255,107,122,.08)}
.btn.danger:hover{background:rgba(255,107,122,.15)}
.btn.go{color:#06140d;background:linear-gradient(180deg,#8bf5c4,#4fd99a);border-color:transparent}
.btn .i{width:16px;height:16px}
.spin{animation:rot .9s linear infinite}
@keyframes rot{to{transform:rotate(360deg)}}

/* ───────── overview ───────── */
#v-overview{overflow:hidden}
.stage{position:absolute;inset:0}
.map{position:absolute;left:0;right:0;top:0;bottom:176px;min-height:0}
.map svg{position:absolute;inset:0;width:100%;height:100%;overflow:visible}
.map[hidden],.map3[hidden],.mapmode[hidden]{display:none}
.map3{position:absolute;left:0;right:0;top:0;bottom:176px;min-height:0}
.mapmode{position:absolute;left:50%;transform:translateX(-50%);bottom:178px;z-index:3;backdrop-filter:blur(12px)}
.mapmode button{height:30px}
.map3d,.map3d-stage,.map3d-labels{position:absolute;inset:0}
.map3d{overflow:hidden}
.map3d-stage{cursor:grab;touch-action:none}
@media (min-width:1000px){
  .panel-l{bottom:176px;overflow-y:auto;scrollbar-width:none}
  .panel-l>*{flex:none}
}
.map3d-stage:active{cursor:grabbing}
.map3d-stage canvas{width:100%;height:100%;display:block}
.map3d-labels{pointer-events:none}
.map3d-labels>*{position:absolute;left:0;top:0;white-space:nowrap}
.map3d-node{pointer-events:auto;display:flex;flex-direction:column;align-items:center;gap:2px;color:var(--text);background:none;border:0;padding:0;cursor:pointer;transform-origin:50% 16px}
.map3d-node i{width:32px;height:32px;border-radius:50%;display:grid;place-items:center;background:var(--panel-solid);border:1.5px solid var(--c)}
.map3d-node svg{width:17px;height:17px;fill:none;stroke:var(--c);stroke-width:1.7;stroke-linecap:round;stroke-linejoin:round}
.map3d-node b{font-size:11.5px;font-weight:600;text-shadow:0 1px 3px var(--bg),0 0 8px var(--bg)}
.map3d-node small{font:500 10px var(--mono);color:var(--muted);text-shadow:0 1px 3px var(--bg)}
.map3d-node.sel i{box-shadow:0 0 0 4px color-mix(in srgb,var(--c) 30%,transparent),0 0 18px var(--c)}
.map3d-ring{display:flex;gap:7px;align-items:center;padding:4px 10px;border-radius:999px;font-size:10.5px;background:var(--panel-solid);border:1px solid color-mix(in srgb,var(--c) 40%,transparent);z-index:5}
.map3d-ring b{font-weight:600;color:var(--c)}
.map3d-ring span{color:var(--muted)}
html[data-theme="light"] .map3d-ring b{color:var(--text)}
.map3d-router{font:600 10.5px var(--mono);letter-spacing:.04em;color:var(--text);text-shadow:0 1px 3px var(--bg),0 0 8px var(--bg);z-index:8}
@media (max-width:999px){
  .map3d-stage{touch-action:pan-y}
  .map3d-ring,.map3d-node small{display:none}
  .map3d-node b{font-size:10.5px}
}
.panel-l{position:absolute;left:24px;top:6px;width:304px;display:flex;flex-direction:column;gap:14px;z-index:2}
.panel-r{position:absolute;right:24px;top:6px;width:336px;z-index:2}
.thru{position:absolute;left:24px;right:24px;bottom:16px;height:150px;z-index:2;display:grid;grid-template-columns:260px 1fr;overflow:hidden}

.status{padding:20px 20px 18px}
.pill{display:inline-flex;align-items:center;gap:8px;height:26px;padding:0 11px 0 10px;border-radius:999px;font-size:11.5px;font-weight:550;
  color:var(--ok);background:rgba(94,234,168,.09);border:1px solid rgba(94,234,168,.22)}
.pill.off{color:var(--bad);background:rgba(255,107,122,.09);border-color:rgba(255,107,122,.25)}
.pill .dot{width:7px;height:7px}
.pill i{font-style:normal;color:var(--muted);font-weight:500}
.status h2{margin:16px 0 10px;font-size:29px;line-height:1.08;font-weight:620;letter-spacing:-.028em}
.status h2 em{font-style:normal;background:linear-gradient(100deg,#fff 20%,#9fd8ff 60%,#c1adff);-webkit-background-clip:text;background-clip:text;color:transparent}
.status .up{display:flex;align-items:center;gap:8px;color:var(--muted);font-size:12.5px}
.status .up b{color:var(--text);font-weight:550}
.status .up .i{width:15px;height:15px}

.vitals{display:grid;grid-template-columns:1fr 1fr;gap:10px}
.vit{padding:13px 14px;border-radius:16px;display:flex;flex-direction:column;gap:8px;min-height:84px}
.vit .l{display:flex;justify-content:space-between;align-items:center;color:var(--muted);font-size:11.5px}
.vit .v{font-size:25px;font-weight:600;letter-spacing:-.03em;line-height:1}
.vit .v small{font-size:12px;color:var(--muted);font-weight:500;margin-left:3px;letter-spacing:0}
.bar{height:4px;border-radius:4px;background:rgba(var(--w),.07);overflow:hidden}
.bar i{display:block;height:100%;border-radius:4px;background:linear-gradient(90deg,var(--b5),var(--b6));transition:width .8s cubic-bezier(.2,.8,.2,1)}
.dots{display:flex;gap:5px;flex-wrap:wrap}
.dots i{width:9px;height:9px;border-radius:50%;box-shadow:0 0 8px currentColor}

.legend{display:none}
.inspect{padding:16px 18px;min-height:112px}
.inspect .empty{color:var(--muted);font-size:12.5px;margin-top:8px;line-height:1.5}
.inspect .hd{display:flex;align-items:center;gap:12px;margin-top:10px}
.avatar{width:38px;height:38px;border-radius:12px;display:grid;place-items:center;flex:none;background:rgba(var(--w),.05);border:1px solid var(--line2)}
.hd .n{font-weight:600;font-size:14.5px;letter-spacing:-.01em}
.hd .s{font-size:12px;color:var(--muted)}
.kv{display:grid;grid-template-columns:auto 1fr;gap:6px 14px;margin-top:12px;font-size:12px}
.kv dt{color:var(--dim)}.kv dd{text-align:right}

/* zapret module */
.zap{padding:22px 22px 20px;overflow:hidden}
.zap::before{content:"";position:absolute;left:50%;top:-80px;width:380px;height:300px;transform:translateX(-50%);pointer-events:none;
  background:radial-gradient(closest-side,rgba(94,234,168,.20),transparent 75%);transition:opacity .6s}
.zap.stopped::before{opacity:0}
.zap-hd{display:flex;justify-content:space-between;align-items:flex-start;position:relative}
.zap h3{font-size:19px;font-weight:620;letter-spacing:-.02em;margin-top:6px}
.zap h3 span{display:block;font-size:12px;font-weight:450;color:var(--muted);letter-spacing:0;margin-top:2px}
.shield{position:relative;width:104px;height:104px;margin:14px auto 12px;display:grid;place-items:center}
.shield svg.ring{position:absolute;inset:0;width:100%;height:100%}
.shield .core{width:60px;height:60px;border-radius:20px;display:grid;place-items:center;color:var(--ok);
  background:radial-gradient(circle at 30% 20%,rgba(94,234,168,.28),rgba(94,234,168,.06) 70%);border:1px solid rgba(94,234,168,.35);box-shadow:0 0 40px -4px rgba(94,234,168,.5),inset 0 1px 0 rgba(var(--w),.15);transition:all .5s}
.shield .core .i{width:28px;height:28px}
.zap.stopped .core{color:var(--dim);background:rgba(var(--w),.04);border-color:var(--line2);box-shadow:none}
.zap.busy .core{color:var(--warn);border-color:rgba(255,180,84,.4);box-shadow:0 0 40px -4px rgba(255,180,84,.45);background:radial-gradient(circle at 30% 20%,rgba(255,180,84,.25),rgba(255,180,84,.05) 70%)}
.ringa{animation:rot 16s linear infinite;transform-origin:50% 50%}
.zap.stopped .ringa,.zap.busy .ringa{animation-play-state:paused;opacity:.4}
.zstate{text-align:center;position:relative}
.zstate b{font-size:17px;font-weight:620;letter-spacing:-.015em;display:block}
.zstate span{font-size:12px;color:var(--muted)}
.rows{margin:16px 0 14px;border-top:1px solid var(--line);position:relative}
.rows div{display:flex;justify-content:space-between;padding:10px 0;border-bottom:1px solid var(--line);font-size:12.5px}
.rows dt,.rows div>span:first-child{color:var(--muted)}
.rows .mono{font-size:12px}
.acts{display:grid;grid-template-columns:1fr 1fr;gap:10px;position:relative}
.zap-bk{margin-top:16px;padding-top:14px;border-top:1px solid var(--line);display:flex;flex-direction:column;gap:12px;position:relative}
.zap-bk .t{flex:1;min-width:0;font-size:12px;color:var(--muted);line-height:1.45}
.zap-bk .t b{display:block;color:var(--text);font-weight:550;font-size:12.5px}
.zap-bk .btn{height:38px;width:100%}

/* throughput */
.thru .rd{padding:18px 20px;display:flex;flex-direction:column;justify-content:space-between;border-right:1px solid var(--line)}
.thru .rd .eyebrow{display:flex;align-items:center;gap:8px}
.rd .pair{display:flex;gap:26px}
.rd .m small{display:flex;align-items:center;gap:6px;font-size:11.5px;color:var(--muted)}
.rd .m small i{width:8px;height:3px;border-radius:2px}
.rd .m b{display:block;font-size:34px;font-weight:600;letter-spacing:-.04em;line-height:1.1;margin-top:4px}
.rd .m b span{font-size:12px;font-weight:500;color:var(--muted);letter-spacing:0;margin-left:4px}
.thru .gr{position:relative;min-width:0}
.thru canvas{position:absolute;inset:0;width:100%;height:100%}
.thru .scl{position:absolute;right:18px;top:12px;font-size:11px;color:var(--dim);display:flex;gap:14px;font-family:var(--mono)}

/* ───────── generic sub views ───────── */
.page{padding:8px 28px 40px;max-width:1180px;margin:0 auto}
.ph{display:flex;justify-content:space-between;align-items:flex-end;gap:20px;margin:16px 0 20px;flex-wrap:wrap}
.ph .eyebrow{margin-bottom:10px}
.ph h2{font-size:32px;font-weight:620;letter-spacing:-.035em;line-height:1.05}
.ph p{color:var(--muted);margin-top:8px;font-size:14px;max-width:560px}

/* wifi */
.bands{display:flex;flex-direction:column;gap:12px}
.band{padding:18px 24px;display:grid;grid-template-columns:230px 1fr;gap:28px;align-items:center;overflow:hidden}
.band::before{content:"";position:absolute;left:-60px;top:-60px;width:260px;height:260px;background:radial-gradient(closest-side,var(--c),transparent);opacity:.13;pointer-events:none}
.band .id .f{font-size:44px;font-weight:600;letter-spacing:-.05em;line-height:1;color:var(--c)}
.band .id .f small{font-size:15px;color:var(--muted);letter-spacing:0;font-weight:500;margin-left:4px}
.band .id .ss{margin-top:10px;font-size:18px;font-weight:580;letter-spacing:-.015em}
.band .id .sub{font-size:12px;color:var(--muted);margin-top:2px}
.facts{display:flex;gap:30px;margin-bottom:16px;flex-wrap:wrap}
.facts div small{display:block;font-size:11px;color:var(--dim);letter-spacing:.08em;text-transform:uppercase;font-weight:600}
.facts div b{font-size:20px;font-weight:600;letter-spacing:-.02em}
.facts div b span{font-size:12px;color:var(--muted);font-weight:500;margin-left:3px}
.spec{position:relative;height:66px;border-radius:12px;background:rgba(var(--w),.03);border:1px solid var(--line);overflow:hidden}
.spec .tk{position:absolute;bottom:0;width:0;border-left:1px solid rgba(var(--w),.1);height:8px}
.spec .tk.m{height:14px}
.spec .tl{position:absolute;bottom:18px;font-size:9.5px;color:var(--dim);transform:translateX(-50%);font-family:var(--mono)}
.spec .blk{position:absolute;top:8px;bottom:0;border-radius:8px 8px 0 0;background:linear-gradient(180deg,color-mix(in srgb,var(--c) 55%,transparent),color-mix(in srgb,var(--c) 6%,transparent));border:1px solid color-mix(in srgb,var(--c) 70%,transparent);border-bottom:0;box-shadow:0 0 24px -4px var(--c);animation:glow 3.5s ease-in-out infinite}
@keyframes glow{50%{filter:brightness(1.35)}}
.spec .lbl{position:absolute;transform:translateX(-50%);font-size:10.5px;font-weight:650;color:#fff;font-family:var(--mono);white-space:nowrap;text-shadow:0 1px 6px rgba(0,0,0,.6)}
.cl{display:flex;gap:8px;margin-top:14px;flex-wrap:wrap;align-items:center}
.cl .none{font-size:12px;color:var(--dim)}
.tag{display:inline-flex;align-items:center;gap:8px;height:30px;padding:0 12px 0 8px;border-radius:999px;background:rgba(var(--w),.04);border:1px solid var(--line);font-size:12px}
.tag .i{width:15px;height:15px;color:var(--c)}
.tag em{font-style:normal;color:var(--dim);font-size:11px;font-family:var(--mono)}

/* devices */
.tools{display:flex;gap:12px;align-items:center;flex-wrap:wrap;margin-bottom:14px}
.search{flex:1;min-width:220px;position:relative}
.search .i{position:absolute;left:14px;top:50%;transform:translateY(-50%);width:17px;height:17px;color:var(--dim)}
.search input{width:100%;height:44px;border-radius:14px;padding:0 44px 0 42px;background:rgba(var(--w),.04);border:1px solid var(--line2);color:var(--text);font:inherit;outline:0;transition:border-color .2s,box-shadow .2s}
.search input::placeholder{color:var(--dim)}
.search input:focus{border-color:rgba(92,200,255,.6);box-shadow:0 0 0 4px rgba(92,200,255,.12)}
.search kbd{position:absolute;right:12px;top:50%;transform:translateY(-50%);font:11px var(--mono);color:var(--dim);border:1px solid var(--line2);border-radius:6px;padding:1px 6px}
.seg{display:flex;gap:4px;padding:4px;border-radius:14px;background:rgba(var(--w),.035);border:1px solid var(--line);overflow:auto;max-width:100%}
.seg button{height:34px;padding:0 13px;border-radius:10px;font-size:12.5px;color:var(--muted);white-space:nowrap;display:flex;align-items:center;gap:7px}
.seg button i{width:7px;height:7px;border-radius:50%;background:var(--c,#fff)}
.seg button.on{background:rgba(var(--w),.1);color:var(--text);box-shadow:inset 0 0 0 1px var(--line2)}
.tbl{padding:6px 8px;overflow:hidden}
.tr{display:grid;grid-template-columns:minmax(0,2.2fr) minmax(0,1.5fr) minmax(0,1.3fr) minmax(0,1.3fr);gap:16px;align-items:center;padding:12px 16px;border-radius:14px;transition:background .15s}
.tr.h{padding:10px 16px 8px;font-size:10.5px;letter-spacing:.12em;text-transform:uppercase;color:var(--dim);font-weight:600}
.tr.h button{display:inline-flex;gap:6px;align-items:center;letter-spacing:inherit;text-transform:inherit;font-weight:inherit}
.tr.h button:hover,.tr.h button.on{color:var(--text)}
.tr:not(.h):hover{background:rgba(var(--w),.04)}
.tr + .tr:not(.h){box-shadow:0 -1px 0 var(--line)}
.dn{display:flex;align-items:center;gap:13px;min-width:0}
.dn .avatar{color:var(--c);border-color:color-mix(in srgb,var(--c) 30%,transparent);background:color-mix(in srgb,var(--c) 9%,transparent)}
.dn b{font-weight:560;font-size:14px;letter-spacing:-.01em;display:block;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.dn small{color:var(--dim);font-size:11.5px}
.net{display:flex;align-items:center;gap:9px;color:var(--muted);font-size:13px;min-width:0}
.net i{width:8px;height:8px;border-radius:50%;background:var(--c);box-shadow:0 0 10px var(--c);flex:none}
.net span{overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.ipc{font-size:12.5px;color:var(--text);display:inline-flex;gap:8px;align-items:center;justify-self:start;padding:4px 8px;margin-left:-8px;border-radius:8px}
.ipc:hover{background:rgba(var(--w),.06)}
.ipc .i{width:13px;height:13px;color:var(--dim);opacity:0;transition:opacity .15s}
.ipc:hover .i{opacity:1}
.sig{display:flex;align-items:center;gap:10px;font-size:12.5px}
.sig .none{color:var(--dim)}
.bars{display:flex;align-items:flex-end;gap:2.5px;height:16px}
.bars i{width:4px;border-radius:2px;background:rgba(var(--w),.14)}
.bars i:nth-child(1){height:5px}.bars i:nth-child(2){height:8px}.bars i:nth-child(3){height:12px}.bars i:nth-child(4){height:16px}
.bars i.f{background:var(--sc)}
.nores{padding:50px 20px;text-align:center;color:var(--muted)}
.count{color:var(--dim);font-size:12.5px;margin:12px 4px 0}

/* zapret view */
.zgrid{display:grid;grid-template-columns:1.15fr 1fr;gap:16px;align-items:start}
.bigz{padding:34px 34px 30px;overflow:hidden}
.bigz::before{content:"";position:absolute;left:-80px;top:-120px;width:520px;height:420px;background:radial-gradient(closest-side,rgba(94,234,168,.2),transparent);pointer-events:none;transition:opacity .6s}
.bigz.stopped::before{opacity:0}
.bigz .top2{display:flex;align-items:center;gap:26px;position:relative}
.bigz .shield{margin:0;flex:none;width:128px;height:128px}
.bigz .shield .core{width:72px;height:72px;border-radius:24px}
.bigz h3{font-size:30px;font-weight:620;letter-spacing:-.035em;line-height:1.1;margin-top:8px}
.bigz .lead{color:var(--muted);margin-top:8px;font-size:13.5px;max-width:340px}
.bigz .rows{margin-top:28px}
.bigz .acts{max-width:420px;margin-top:4px}
.bk{padding:28px}
.bk h3{font-size:22px;font-weight:620;letter-spacing:-.025em;margin-top:8px}
.bk .big{display:flex;gap:30px;margin:22px 0 22px;flex-wrap:wrap}
.bk .big small{display:block;font-size:11px;color:var(--dim);letter-spacing:.08em;text-transform:uppercase;font-weight:600;margin-bottom:5px}
.bk .big b{font-size:22px;font-weight:600;letter-spacing:-.03em}
.bk .big b span{font-size:13px;color:var(--muted);font-weight:500;margin-left:4px}
.slots{display:grid;grid-template-columns:repeat(14,1fr);gap:5px;margin-bottom:8px}
.slots i{height:44px;border-radius:7px;background:rgba(var(--w),.07);border:1px solid var(--line);position:relative;overflow:hidden}
.slots i::after{content:"";position:absolute;left:0;right:0;bottom:0;height:var(--h,60%);background:linear-gradient(180deg,rgba(124,240,201,.25),rgba(124,240,201,.05))}
.slots i:last-child{border-color:rgba(124,240,201,.7);box-shadow:0 0 18px -2px rgba(124,240,201,.6)}
.slots i:last-child::after{background:linear-gradient(180deg,#7cf0c9,rgba(124,240,201,.25));height:100%}
.slots.new i:last-child{animation:pop .7s}
@keyframes pop{0%{transform:scaleY(.2);opacity:0}100%{transform:none;opacity:1}}
.slotl{display:flex;justify-content:space-between;font-size:11px;color:var(--dim);margin-bottom:22px}
.progress{height:4px;border-radius:4px;background:rgba(var(--w),.07);overflow:hidden;margin-top:14px;opacity:0;transition:opacity .3s}
.progress.on{opacity:1}
.progress i{display:block;height:100%;width:0;background:linear-gradient(90deg,var(--ok),var(--b5));transition:width 1.6s cubic-bezier(.3,.7,.2,1)}

/* classic */
.classic{padding:44px 40px;display:grid;grid-template-columns:1.1fr 1fr;gap:40px;align-items:center;overflow:hidden}
.classic::before{content:"";position:absolute;right:-120px;top:-140px;width:520px;height:520px;background:radial-gradient(closest-side,rgba(180,151,255,.22),transparent);pointer-events:none}
.classic h3{font-size:34px;font-weight:620;letter-spacing:-.04em;line-height:1.08}
.classic p{margin:14px 0 26px;color:var(--muted);max-width:420px;font-size:14.5px}
.shortcuts{display:grid;grid-template-columns:1fr 1fr;gap:10px;position:relative}
.sc{padding:15px 16px;border-radius:16px;background:rgba(var(--w),.035);border:1px solid var(--line);display:flex;flex-direction:column;gap:10px;transition:background .2s,border-color .2s,transform .2s}
.sc:hover{background:rgba(var(--w),.07);border-color:var(--line2);transform:translateY(-2px)}
.sc .i{width:18px;height:18px;color:var(--b6)}
.sc b{font-weight:560;font-size:13.5px;display:flex;justify-content:space-between;align-items:center}
.sc b .i{width:13px;height:13px;color:var(--dim)}
.sc small{color:var(--dim);font-size:11.5px;margin-top:-6px}

/* loading and connection problems */
.notice{position:fixed;left:50%;top:12px;transform:translateX(-50%);z-index:60;padding:9px 16px;border-radius:12px;font-size:13px;
  background:rgba(60,16,24,.95);border:1px solid rgba(255,107,122,.45);max-width:calc(100% - 24px)}
.notice[hidden]{display:none}
body.loading .views,body.loading .foot{visibility:hidden}
body.loading .view.on{visibility:hidden}

/* forms */
.field{display:flex;flex-direction:column;gap:6px;min-width:0}
.field>span{font-size:11px;color:var(--dim);letter-spacing:.08em;text-transform:uppercase;font-weight:600}
.in{height:42px;border-radius:12px;padding:0 12px;background:rgba(var(--w),.04);border:1px solid var(--line2);color:var(--text);font:inherit;outline:0;width:100%;min-width:0}
.in:focus-visible{border-color:rgba(92,200,255,.6);box-shadow:0 0 0 4px rgba(92,200,255,.12)}
select.in option{background:#0d121b;color:var(--text)}
.frow{display:flex;gap:10px;align-items:flex-end;flex-wrap:wrap}
.frow .field{flex:1;min-width:150px}
.frow .btn,.sact .btn{height:42px}
.hint{font-size:12.5px;color:var(--muted);line-height:1.5}
.chan{margin-top:16px;padding-top:16px;border-top:1px solid var(--line)}
.chan .field{max-width:260px}
.sgrid{display:grid;grid-template-columns:1fr 1fr;gap:16px;align-items:start}
.sbox{padding:22px;display:flex;flex-direction:column;gap:14px}
.sbox h3{font-size:17px;font-weight:600;letter-spacing:-.015em}
.sbox.wide{grid-column:1/-1}
.sact{display:flex;gap:10px;flex-wrap:wrap}
.two{display:grid;grid-template-columns:1fr 1fr;gap:10px}
.two[hidden]{display:none}
.logv{max-height:340px;overflow:auto;padding:14px;border-radius:12px;background:rgba(0,0,0,.35);border:1px solid var(--line);font:11.5px/1.6 var(--mono);white-space:pre-wrap;word-break:break-word}
.logv[hidden]{display:none}
button.dn{text-align:left;color:inherit;font:inherit;cursor:pointer}
button.dn:hover b{text-decoration:underline;text-underline-offset:3px}
.badge{display:inline-block;margin-left:8px;padding:1px 7px;border-radius:999px;font-size:10.5px;font-weight:600;color:#ffb0b9;border:1px solid rgba(255,107,122,.35);vertical-align:1px}
.blocked{margin-top:16px;padding:16px 20px;display:flex;flex-direction:column;gap:10px}
.blocked[hidden]{display:none}
.blocked div{display:flex;justify-content:space-between;align-items:center;gap:12px}
.inspect .btn{width:100%;height:36px;margin-top:12px}
dialog{margin:auto;width:min(440px,calc(100% - 24px));max-height:calc(100% - 24px);border-radius:20px;border:1px solid var(--line2);background:#0d121b;color:var(--text);padding:24px}
dialog::backdrop{background:rgba(3,5,8,.72);backdrop-filter:blur(4px)}
dialog form{display:flex;flex-direction:column;gap:16px}
dialog h3{font-size:19px;font-weight:600;letter-spacing:-.02em;overflow-wrap:anywhere}

/* per-device speed, schedules */
.sig{flex-wrap:wrap;row-gap:2px}
.rate{font-size:11px;color:var(--dim);flex-basis:100%}
.chk{display:flex;gap:10px;align-items:center;font-size:14px;cursor:pointer}
.chk input{width:18px;height:18px;accent-color:#9fd8ff}
#schBox[hidden]{display:none!important}
.days{display:flex;gap:6px;flex-wrap:wrap}
.days label{display:flex;align-items:center;gap:6px;height:34px;padding:0 10px;border-radius:10px;background:rgba(var(--w),.04);border:1px solid var(--line);font-size:12.5px;cursor:pointer}
.days input{accent-color:#9fd8ff}
.badge.sch{color:var(--muted);border-color:var(--line2)}

/* alert bar, history, speed test, port forwarding */
.alertbar{display:flex;justify-content:space-between;align-items:center;gap:12px;flex-wrap:wrap;margin:0 28px 10px;padding:10px 14px;border-radius:14px;background:rgba(255,180,84,.1);border:1px solid rgba(255,180,84,.35);font-size:13px}
.alertbar[hidden]{display:none}
.alertbar .btn{height:32px}
.hgrid{display:grid;grid-template-columns:1fr 1fr;gap:16px}
.hbox{padding:20px;display:flex;flex-direction:column;gap:12px;min-width:0}
.hbox.wide{grid-column:1/-1}
.hbox h3{font-size:16px;font-weight:600;letter-spacing:-.015em;display:flex;gap:14px;align-items:center;flex-wrap:wrap}
.hbox h3 small{font-size:11.5px;font-weight:500;color:var(--muted);display:inline-flex;gap:6px;align-items:center}
.hbox h3 small i{width:8px;height:8px;border-radius:50%;background:var(--c)}
.hc{position:relative;height:190px}
.hc canvas{width:100%;height:100%;display:block}
.tip{position:absolute;top:4px;pointer-events:none;padding:5px 9px;border-radius:8px;background:rgba(10,14,22,.92);border:1px solid var(--line2);font:11px/1.5 var(--mono);white-space:nowrap}
.tip[hidden]{display:none}
.nodata{padding:50px 0;text-align:center;color:var(--muted);font-size:13px}
.sres{display:flex;gap:34px;flex-wrap:wrap}
.sres small{display:block;font-size:11px;color:var(--dim);letter-spacing:.08em;text-transform:uppercase;font-weight:600}
.sres b{font-size:32px;font-weight:600;letter-spacing:-.03em}
.sres b span{font-size:13px;color:var(--muted);font-weight:500;margin-left:4px}
.hist{display:flex;flex-direction:column;font-size:12.5px;color:var(--muted)}
.hist div{display:flex;justify-content:space-between;gap:12px;padding:7px 0;border-top:1px solid var(--line)}
.fwrow{display:flex;justify-content:space-between;align-items:center;gap:12px;padding:10px 0;border-top:1px solid var(--line);font-size:13px}
.fwrow .btn{height:32px}
.fwform{display:grid;grid-template-columns:1.3fr .8fr 1.5fr .8fr .8fr auto;gap:10px;align-items:end}
@media (max-width:1000px){.hgrid{grid-template-columns:1fr}.fwform{grid-template-columns:1fr 1fr}.fwform .btn{grid-column:1/-1}.alertbar{margin:0 14px 10px}}

/* offline devices, data usage */
.offrow{display:flex;justify-content:space-between;align-items:center;gap:12px}
.offrow small{display:block;color:var(--dim);font-size:11.5px}
.offrow .sact .btn{height:32px}
.urow{display:grid;grid-template-columns:minmax(0,1.2fr) minmax(0,2fr) auto;gap:14px;align-items:center;padding:9px 0;border-top:1px solid var(--line);font-size:13px}
.urow .bar2{height:8px;border-radius:5px;background:rgba(var(--w),.07);overflow:hidden;display:flex}
.urow .bar2 i{display:block;height:100%}
.urow .tot{font-size:12px;color:var(--muted);text-align:right;white-space:nowrap}
@media (max-width:700px){.urow{grid-template-columns:1fr auto}.urow .bar2{grid-column:1/-1;order:3}}

/* wifi qr, site lists */
.band .id .btn{margin-top:14px;height:32px;padding:0 12px;font-size:12.5px}
#qrDlg form,#qrDlg .qrbox{display:flex;flex-direction:column;gap:16px;align-items:stretch}
#qrCanvas{width:220px;height:220px;align-self:center;border-radius:12px;background:#fff;image-rendering:pixelated}
.pwrow{display:flex;gap:10px;align-items:center;justify-content:space-between}
.pwrow code{font-size:15px;word-break:break-all}
.zl{display:grid;grid-template-columns:1fr 1fr;gap:26px}
.zl>div{display:flex;flex-direction:column;gap:12px;min-width:0}
.zl .frow{align-items:stretch}
.zl .frow .in{flex:1;min-width:0}
.zchips{display:flex;flex-wrap:wrap;gap:8px;max-height:260px;overflow:auto}
.zchips .tag{height:28px;padding:0 6px 0 12px;font-family:var(--mono);font-size:12px}
.zchips .tag button{border:0;background:transparent;color:var(--muted);cursor:pointer;font-size:15px;line-height:1;padding:2px 6px;border-radius:6px}
.zchips .tag button:hover{color:var(--bad)}
@media (max-width:800px){.zl{grid-template-columns:1fr}}

/* notifications */
.evs{display:flex;flex-direction:column;gap:10px}
#notifyForm .sact{flex-wrap:wrap}
@media (min-width:1000px){#notifyForm{grid-column:1/-1}#notifyForm .evs{flex-direction:row;flex-wrap:wrap;gap:10px 26px}}

/* keyboard focus and touch */
:where(a,button,select,input,textarea,[tabindex]):focus-visible{outline:2px solid var(--b5);outline-offset:2px}
.node:focus-visible{outline:0}
@media (pointer:coarse){
  .btn,.seg button,.chip,button.chip{min-height:44px}
  .in,.search input{min-height:44px}
  .days label{height:44px}
  .zchips .tag{height:36px}.zchips .tag button{padding:6px 10px}
  .chk{min-height:44px}
}

.swide{grid-column:1/-1}
.vtemp{margin-left:8px;color:var(--muted)}
.temps{display:flex;flex-wrap:wrap;gap:8px}
.temp{display:flex;gap:10px;align-items:center;padding:8px 14px;border-radius:12px;border:1px solid var(--line2);font-size:12.5px;color:var(--muted)}
.temp b{color:var(--text);font-size:14px}
.temp.hot{border-color:var(--bad)}
.temp.hot b{color:var(--bad)}
.warnt{color:var(--warn)}
#statusCard a{color:var(--text)}
.vpns{list-style:none;display:flex;flex-direction:column;gap:8px;font-size:13px}
.vpns li{display:flex;gap:10px;align-items:center;flex-wrap:wrap}
.vdot{width:8px;height:8px;border-radius:50%;background:var(--dim)}
.vdot.up{background:var(--ok)}.vdot.connecting{background:var(--warn)}.vdot.error{background:var(--bad)}
.vname{color:var(--muted)}
.vstate{margin-left:auto;color:var(--muted)}
.fwchip{border-color:var(--warn);color:var(--warn);text-decoration:none}
.fwchip[hidden]{display:none}
.pz{display:block;font-style:normal;color:var(--warn);font-size:12px}
.pause{display:flex;flex-wrap:wrap;gap:8px}
.olist{display:flex;flex-direction:column;gap:8px;margin:0;padding:0;list-style:none;max-height:260px;overflow:auto}
.olist li{display:flex;justify-content:space-between;gap:12px;flex-wrap:wrap}
.olist .dur{color:var(--warn)}
#guestCard{margin-top:16px}
#zHealth[hidden],#zStrat[hidden]{display:none}
#zHealth,#zStrat{margin-top:16px}
.zsite{display:flex;justify-content:space-between;align-items:center;gap:12px}
.zsite .ok{color:var(--ok,#4ade80)}.zsite .bad{color:var(--warn)}
#guestCard[hidden],#updChip[hidden],#diagBox[hidden],#dlgPause[hidden],#pauseBtns[hidden],#pauseOff[hidden],#updRun[hidden]{display:none}
.guest{display:flex;justify-content:space-between;align-items:center;gap:12px;flex-wrap:wrap}

/* toast */
.toast{position:fixed;left:50%;bottom:28px;transform:translate(-50%,20px);opacity:0;pointer-events:none;z-index:50;padding:11px 18px;border-radius:14px;font-size:13px;
  background:rgba(20,26,38,.92);border:1px solid var(--line2);backdrop-filter:blur(14px);box-shadow:0 20px 50px -10px #000;transition:all .35s cubic-bezier(.2,.8,.2,1)}
.toast.on{opacity:1;transform:translate(-50%,0)}

/* svg map */
.ringl{fill:none;stroke-width:1}
.node{cursor:pointer;outline:0}
.node .bg{fill:#0b0f17;stroke-width:1.5;transition:stroke-width .2s,filter .2s}
.node .nm{font-size:15px;font-weight:560;fill:#e8edf6;letter-spacing:-.005em;paint-order:stroke;stroke:#05070b;stroke-width:4px}
.node .sg{font-size:12.5px;fill:#7e899b;font-family:var(--mono);paint-order:stroke;stroke:#05070b;stroke-width:4px}
.node .hit{fill:transparent}
.node:hover .bg,.node.sel .bg,.node:focus-visible .bg{stroke-width:2.6;filter:drop-shadow(0 0 10px var(--c))}
.node .halo{fill:none;stroke:var(--c);opacity:0;transition:opacity .3s}
.node.sel .halo{opacity:.5}
.lnk{stroke:var(--c);stroke-opacity:.17;stroke-width:1;transition:stroke-opacity .25s}
.lnk.hl{stroke-opacity:.7;stroke-width:1.5}
.plbl rect{fill:rgba(10,14,21,.92);stroke-width:1}
.plbl text{font-size:12px;font-weight:600;fill:#dfe6f2;font-family:var(--font)}
.plbl text.c{fill:#8590a3;font-family:var(--mono);font-weight:500;font-size:11px}

/* desktop: let single-purpose pages fill the viewport */
@media (min-width:1000px){
  #v-zapret .page,#v-classic .page{padding-bottom:28px}
  .zgrid{min-height:520px;align-items:stretch}
  .bigz,.bk{display:flex;flex-direction:column;justify-content:space-between}
  .bigz .shield{width:150px;height:150px}.bigz .shield .core{width:84px;height:84px;border-radius:28px}.bigz .shield .core .i{width:36px;height:36px}
  .bigz .rows{margin:28px 0 22px}
  .bigz .acts{max-width:none}
  .slots i{height:84px}
  .classic{min-height:440px}
  .shortcuts{grid-auto-rows:1fr;align-self:stretch;margin:-6px 0}
  .sc{justify-content:space-between}
}
/* ───────── responsive ───────── */
@media (max-width:1279px) and (min-width:1000px){
  .panel-l{width:268px}.panel-r{width:300px}
  .status h2{font-size:25px}
}
@media (max-width:999px){
  :root{--rail:0px}
  body{overflow:auto}
  .app{grid-template-columns:1fr;height:auto;min-height:100dvh;display:block}
  .rail{position:fixed;left:0;right:0;bottom:0;top:auto;flex-direction:row;height:68px;padding:0 8px env(safe-area-inset-bottom);z-index:40;border-right:0;border-top:1px solid var(--line2);
    background:rgba(8,11,17,.82);backdrop-filter:blur(20px);-webkit-backdrop-filter:blur(20px)}
  .rail .logo,.rail .sp,.railstat{display:none}
  .nav{flex-direction:row;padding:0;gap:2px;align-items:center;height:100%}
  .nav a{flex:1;padding:8px 2px 6px;font-size:10px;gap:4px;height:56px;justify-content:center}
  .nav a.on::before{left:30%;right:30%;top:-5px;bottom:auto;width:auto;height:3px;border-radius:0 0 3px 3px}
  main{min-height:100dvh;padding-bottom:78px;display:block}
  .top{height:auto;padding:16px 18px 6px;position:sticky;top:0;z-index:30;background:linear-gradient(var(--bg) 60%,transparent)}
  .crumb span{display:none}
  .views{position:static}
  .view{position:static;display:none;opacity:1;visibility:visible;transform:none;overflow:visible}
  .view.on{display:block}
  .foot{height:auto;padding:14px 20px;text-align:center;border-top:0;line-height:1.5}
  .stage{position:static;display:flex;flex-direction:column;gap:14px;padding:6px 16px 18px}
  .map,.map3{position:relative;order:2;height:auto;aspect-ratio:1/1;margin:0 -8px;bottom:auto}
  .mapmode{position:static;transform:none;order:2;align-self:center}
  .panel-l,.panel-r,.thru{position:static;width:auto}
  .panel-l{order:1;display:contents}
  .panel-l .status{order:1}
  .legend{display:flex;order:3;flex-wrap:wrap;gap:8px;justify-content:center;margin-top:-6px}
  .legend span{display:inline-flex;align-items:center;gap:8px;height:30px;padding:0 12px;border-radius:999px;background:rgba(var(--w),.04);border:1px solid var(--line);font-size:12px;color:var(--muted)}
  .legend span i{width:7px;height:7px;border-radius:50%;background:var(--c);box-shadow:0 0 8px var(--c)}
  .legend span b{color:var(--text);font-weight:550}
  .panel-l .inspect{order:4}
  .panel-l .vitals{order:5}
  .map,.map3{order:2}
  .plbl{display:none}
  .thru{order:6;height:190px;grid-template-columns:1fr;grid-template-rows:auto 1fr}
  .thru .rd{flex-direction:row;border-right:0;border-bottom:1px solid var(--line);padding:14px 18px;gap:12px;align-items:center}
  .thru .rd .eyebrow{display:none}
  .rd .pair{width:100%;justify-content:space-between}
  .rd .m b{font-size:27px}
  .panel-r{order:7}
  .page{padding:6px 16px 30px}
  .ph h2{font-size:30px}
  .band{grid-template-columns:1fr;gap:18px;padding:20px}
  .zgrid{grid-template-columns:1fr}
  .classic{grid-template-columns:1fr;padding:28px 22px;gap:28px}
  .bigz{padding:26px 22px}
  .bigz .top2{flex-direction:column;align-items:flex-start;gap:18px}
  .bk{padding:24px 20px}
  .tr{grid-template-columns:1fr auto auto;grid-template-areas:"n n s" "w i i";gap:6px 12px;padding:13px 12px}
  .tr.h{display:none}
  .tr .sig .mono{display:none}
  .tr .dn{grid-area:n}.tr .sig{grid-area:s;justify-self:end}.tr .net{grid-area:w;padding-left:51px}.tr .ipc{grid-area:i;justify-self:end;margin:0}
  .node .nm,.node .sg{display:none}
  .node.sel .nm{display:block}
}
@media (max-width:760px){
  .sgrid{grid-template-columns:1fr}
}
@media (max-width:520px){
  .two{grid-template-columns:1fr}
  .chip.hide-s,.live+*,.chip>#upd{display:none}
  .fwchip{font-size:0;width:34px;justify-content:center;padding:0}
  .fwchip::after{content:"↑";font-size:16px}
  #updChip{display:none}
  .crumb h1{font-size:13.5px}
  .status h2{font-size:27px}
  .shortcuts{grid-template-columns:1fr}
  .slots{gap:3px}
  .slots i{height:36px}
}
@media (prefers-reduced-motion:reduce){*{animation:none!important;transition:none!important}}

/* ───────── light theme ───────── */
html[data-theme="light"]{color-scheme:light;
  --bg:#eef1f6;--bg2:#e6eaf1;--panel:rgba(255,255,255,.78);--panel-solid:#fff;
  --line:rgba(20,30,50,.10);--line2:rgba(20,30,50,.18);
  --text:#121826;--muted:#4a566a;--dim:#5b677b;
  --b24:#c46a00;--b5:#0b78b8;--b6:#6a45e0;--wired:#12875a;
  --ok:#0f8f5c;--warn:#c46a00;--bad:#d12b3e;--down:#1f6feb;--up:#d6336c;--w:20,30,50}
html[data-theme="dark"]{color-scheme:dark}
html[data-theme="light"] .btn.pri{background:linear-gradient(180deg,#2b3957,#141c30);color:#fff;box-shadow:0 10px 24px -12px rgba(20,30,50,.5)}
html[data-theme="light"] .btn.pri:hover{background:linear-gradient(180deg,#34456a,#1b2540)}
html[data-theme="light"] .btn.danger,html[data-theme="light"] .badge{color:#b3202f;border-color:rgba(209,43,62,.3)}
html[data-theme="light"] .btn.go{color:#fff;background:linear-gradient(180deg,#22a06b,#0f8f5c)}
html[data-theme="light"] .status h2 em{background:linear-gradient(100deg,#0b78b8 20%,#6a45e0 80%);-webkit-background-clip:text;background-clip:text}
html[data-theme="light"] dialog,html[data-theme="light"] select.in option{background:#fff}
html[data-theme="light"] .tip{background:rgba(255,255,255,.96)}
html[data-theme="light"] .logv{background:rgba(20,30,50,.05)}
html[data-theme="light"] .notice{background:rgba(255,236,239,.98)}
html[data-theme="light"] .toast{color:#eef2f8}
html[data-theme="light"] .logo{background:radial-gradient(circle at 30% 25%,#fff,#dfe7f5 70%)}
html[data-theme="light"] .node .bg{fill:#fff}
html[data-theme="light"] .node .nm{fill:#121826;stroke:#eef1f6}
html[data-theme="light"] .node .sg{fill:#586274;stroke:#eef1f6}
html[data-theme="light"] .plbl rect{fill:rgba(255,255,255,.95)}
html[data-theme="light"] .plbl text{fill:#121826}
html[data-theme="light"] #rg stop:nth-child(1){stop-color:#fff}
html[data-theme="light"] #rg stop:nth-child(2){stop-color:#eef2fa}
html[data-theme="light"] #rg stop:nth-child(3){stop-color:#dce4f2}
html[data-theme="light"] .spec .lbl{color:var(--text);text-shadow:none}
html[data-theme="light"] #map text[style*="cfe0f5"]{fill:#121826!important}
html[data-theme="light"] .logo svg{stroke:#0b78b8!important}
html[data-theme="light"] .glass{box-shadow:0 18px 40px -26px rgba(20,30,50,.35),inset 0 1px 0 rgba(255,255,255,.8)}
@media (max-width:999px){html[data-theme="light"] .rail{background:rgba(255,255,255,.88)}}
</style>
</head>
<body class="loading">
<div class="notice" id="notice" role="alert" hidden></div>
<svg width="0" height="0" style="position:absolute" aria-hidden="true">
 <defs>
  <symbol id="i-overview" viewBox="0 0 24 24"><circle cx="12" cy="12" r="2.2"/><circle cx="12" cy="12" r="6.2"/><circle cx="12" cy="12" r="9.6" stroke-dasharray="2 3.2"/></symbol>
  <symbol id="i-wifi" viewBox="0 0 24 24"><path d="M2.5 9.2a14 14 0 0 1 19 0"/><path d="M5.6 12.6a9.4 9.4 0 0 1 12.8 0"/><path d="M8.8 16a4.7 4.7 0 0 1 6.4 0"/><circle cx="12" cy="19.4" r=".9" fill="currentColor"/></symbol>
  <symbol id="i-devices" viewBox="0 0 24 24"><rect x="3" y="4.5" width="13.5" height="10" rx="2"/><path d="M7 18.5h6.5M10.2 14.5v4"/><rect x="17.5" y="9" width="4" height="9.5" rx="1.2"/></symbol>
  <symbol id="i-shield" viewBox="0 0 24 24"><path d="M12 3 4.5 6v5.6c0 4.4 3.1 8 7.5 9.4 4.4-1.4 7.5-5 7.5-9.4V6z"/><path d="m8.8 12.2 2.3 2.3 4.2-4.6"/></symbol>
  <symbol id="i-sliders" viewBox="0 0 24 24"><path d="M4 7h9M17 7h3M4 17h3M11 17h9"/><circle cx="15" cy="7" r="2"/><circle cx="9" cy="17" r="2"/></symbol>
  <symbol id="i-phone" viewBox="0 0 24 24"><rect x="6.5" y="2.5" width="11" height="19" rx="3"/><path d="M10.5 18.5h3"/></symbol>
  <symbol id="i-laptop" viewBox="0 0 24 24"><rect x="4.5" y="5" width="15" height="10.5" rx="1.8"/><path d="M2.5 19h19"/></symbol>
  <symbol id="i-robot" viewBox="0 0 24 24"><circle cx="12" cy="12" r="8.6"/><circle cx="12" cy="12" r="3.4"/><path d="M12 3.4v2"/></symbol>
  <symbol id="i-bulb" viewBox="0 0 24 24"><path d="M9 17.5h6M10 20.5h4"/><path d="M12 3a6 6 0 0 0-3.6 10.8c.7.6 1.1 1.3 1.1 2.2h5c0-.9.4-1.6 1.1-2.2A6 6 0 0 0 12 3z"/></symbol>
  <symbol id="i-plug" viewBox="0 0 24 24"><path d="M9 3v4.5M15 3v4.5"/><path d="M6.5 7.5h11v4a5.5 5.5 0 0 1-11 0z"/><path d="M12 17v4"/></symbol>
  <symbol id="i-tv" viewBox="0 0 24 24"><rect x="2.5" y="4.5" width="19" height="12.5" rx="2"/><path d="M8 20.5h8"/></symbol>
  <symbol id="i-chip" viewBox="0 0 24 24"><rect x="6" y="6" width="12" height="12" rx="2.5"/><path d="M9.5 2.8v3.2M14.5 2.8v3.2M9.5 18v3.2M14.5 18v3.2M2.8 9.5H6M2.8 14.5H6M18 9.5h3.2M18 14.5h3.2"/></symbol>
  <symbol id="i-router" viewBox="0 0 24 24"><rect x="3" y="12.5" width="18" height="7" rx="2.2"/><path d="M7 16h.01M10.5 16h.01"/><path d="M7.5 12.5 6 5M16.5 12.5 18 5"/></symbol>
  <symbol id="i-search" viewBox="0 0 24 24"><circle cx="11" cy="11" r="6.5"/><path d="m20 20-4.2-4.2"/></symbol>
  <symbol id="i-copy" viewBox="0 0 24 24"><rect x="8.5" y="8.5" width="11" height="11" rx="2.5"/><path d="M15.5 8.5V6.5a2 2 0 0 0-2-2h-7a2 2 0 0 0-2 2v7a2 2 0 0 0 2 2h2"/></symbol>
  <symbol id="i-clock" viewBox="0 0 24 24"><circle cx="12" cy="12" r="8.5"/><path d="M12 7.5V12l3 2"/></symbol>
  <symbol id="i-restart" viewBox="0 0 24 24"><path d="M20 12a8 8 0 1 1-2.5-5.8"/><path d="M20 4v4.5h-4.5"/></symbol>
  <symbol id="i-stop" viewBox="0 0 24 24"><rect x="6.5" y="6.5" width="11" height="11" rx="2.5"/></symbol>
  <symbol id="i-play" viewBox="0 0 24 24"><path d="M8 5.5v13l10.5-6.5z"/></symbol>
  <symbol id="i-save" viewBox="0 0 24 24"><path d="M12 4v11m0 0-4-4m4 4 4-4"/><path d="M4.5 16.5v1.5a2 2 0 0 0 2 2h11a2 2 0 0 0 2-2v-1.5"/></symbol>
  <symbol id="i-ext" viewBox="0 0 24 24"><path d="M14 4.5h5.5V10M19.5 4.5 11 13"/><path d="M17.5 14v3.5a2 2 0 0 1-2 2h-8a2 2 0 0 1-2-2v-8a2 2 0 0 1 2-2H10"/></symbol>
  <symbol id="i-globe" viewBox="0 0 24 24"><circle cx="12" cy="12" r="8.6"/><path d="M3.4 12h17.2M12 3.4c2.4 2.4 3.5 5.3 3.5 8.6s-1.1 6.2-3.5 8.6c-2.4-2.4-3.5-5.3-3.5-8.6s1.1-6.2 3.5-8.6z"/></symbol>
  <symbol id="i-lan" viewBox="0 0 24 24"><rect x="9" y="3.5" width="6" height="5" rx="1.2"/><rect x="3" y="15.5" width="6" height="5" rx="1.2"/><rect x="15" y="15.5" width="6" height="5" rx="1.2"/><path d="M12 8.5v3.5M6 15.5V12h12v3.5"/></symbol>
  <symbol id="i-lock" viewBox="0 0 24 24"><rect x="5" y="10.5" width="14" height="10" rx="2.5"/><path d="M8.5 10.5V8a3.5 3.5 0 0 1 7 0v2.5"/></symbol>
  <symbol id="i-log" viewBox="0 0 24 24"><path d="M6 3.5h9l3.5 3.5v13H6z"/><path d="M9 11h6M9 14.5h6M9 18h3.5"/></symbol>
  <symbol id="i-sun" viewBox="0 0 24 24"><circle cx="12" cy="12" r="4"/><path d="M12 3v2M12 19v2M3 12h2M19 12h2M5.6 5.6 7 7M17 17l1.4 1.4M5.6 18.4 7 17M17 7l1.4-1.4"/></symbol>
  <symbol id="i-moon" viewBox="0 0 24 24"><path d="M20 14.5A8 8 0 0 1 9.5 4a8 8 0 1 0 10.5 10.5z"/></symbol>
  <symbol id="i-user" viewBox="0 0 24 24"><circle cx="12" cy="8.5" r="3.6"/><path d="M5 20c.6-3.6 3.4-5.6 7-5.6s6.4 2 7 5.6"/></symbol>
 </defs>
</svg>

<div class="app">
  <aside class="rail">
    <div class="logo" title="RT-BE92U"><svg viewBox="0 0 24 24" class="i" style="stroke:#9fd8ff;width:24px;height:24px"><use href="#i-overview"/></svg></div>
    <nav class="nav" id="nav"></nav>
    <div class="sp"></div>
    <div class="railstat"><span class="dot"></span><span id="railOn">Online</span></div>
  </aside>

  <main>
    <header class="top">
      <div class="crumb"><h1 id="model">RT-BE92U</h1><span id="crumbSub">Asuswrt-Merlin</span></div>
      <div class="chips">
        <button type="button" class="chip" id="langBtn" title="Language" aria-label="Language">EN</button>
        <button type="button" class="chip" id="themeBtn" aria-label="Switch theme" title="Switch theme"></button>
        <span class="chip hide-s"><b id="chipWan">PPPoE</b></span>
        <a class="chip fwchip" id="fwChip" href="#/settings" title="Firmware update" aria-label="Firmware update" hidden>Firmware update</a>
        <a class="chip fwchip" id="updChip" href="#/settings" hidden>Update available</a>
        <span class="chip"><span class="live"></span>Updated <b class="mono" id="upd">–</b></span>
      </div>
    </header>

    <div class="alertbar" id="newBar" role="status" hidden></div>

    <div class="views">
      <!-- OVERVIEW -->
      <section class="view" id="v-overview" aria-label="Overview">
        <div class="stage">
          <div class="map" id="map"></div>
          <div class="map3" id="map3d" hidden></div>
          <div class="seg mapmode" id="mapMode" role="group" aria-label="Map view" hidden><button type="button" data-mode="2d">2D</button><button type="button" data-mode="3d">3D</button></div>
          <div class="legend" id="legend"></div>

          <div class="panel-l">
            <div class="glass status">
              <span class="pill" id="pill"><span class="dot"></span><span id="pillTxt">Online</span><i id="pillWan"></i></span>
              <h2 id="headline"></h2>
              <div class="up"><svg class="i"><use href="#i-clock"/></svg>Uptime <b class="mono" id="uptime"></b></div>
            </div>
            <div class="vitals" id="vitals"></div>
            <div class="glass inspect" id="inspect"></div>
          </div>

          <div class="panel-r"><div class="glass zap" id="zapCard"></div></div>

          <div class="glass thru">
            <div class="rd">
              <div class="eyebrow">Live throughput</div>
              <div class="pair">
                <div class="m"><small><i style="background:var(--down)"></i>Download</small><b class="mono"><span style="margin:0;font-size:inherit;color:inherit;font-weight:inherit;letter-spacing:inherit" id="dl">0.0</span><span>Mbps</span></b></div>
                <div class="m"><small><i style="background:var(--up)"></i>Upload</small><b class="mono"><span style="margin:0;font-size:inherit;color:inherit;font-weight:inherit;letter-spacing:inherit" id="ul">0.0</span><span>Mbps</span></b></div>
              </div>
            </div>
            <div class="gr"><canvas id="chart"></canvas><div class="scl"><span id="scale"></span><span>last 60 s</span></div></div>
          </div>
        </div>
      </section>

      <!-- WIFI -->
      <section class="view" id="v-wifi" aria-label="Wi-Fi"><div class="page">
        <div class="ph"><div><div class="eyebrow">Wi-Fi</div><h2>Three bands, one sky.</h2><p id="wifiSub"></p></div></div>
        <div class="bands" id="bands"></div>
        <div class="glass sbox" id="guestCard" hidden>
          <h3>Guest Wi-Fi</h3>
          <div id="guestList"></div>
        </div>
      </div></section>

      <!-- DEVICES -->
      <section class="view" id="v-devices" aria-label="Devices"><div class="page">
        <div class="ph"><div><div class="eyebrow">Devices</div><h2 id="devTitle">Devices</h2><p>Everything currently connected to your router.</p></div></div>
        <div class="tools">
          <label class="search"><svg class="i"><use href="#i-search"/></svg><input id="q" type="search" placeholder="Search name, IP or network" autocomplete="off" spellcheck="false"><kbd>/</kbd></label>
          <div class="seg" id="seg"></div>
        </div>
        <div class="glass tbl" id="tbl"></div>
        <div class="count" id="devCount"></div>
        <div class="glass blocked" id="blocked" hidden></div>
        <div class="glass blocked" id="offline" hidden></div>
      </div></section>

      <!-- HISTORY -->
      <section class="view" id="v-history" aria-label="History"><div class="page">
        <div class="ph"><div><div class="eyebrow">History</div><h2>What your network did.</h2><p id="histSub">Traffic, ping and load, sampled every minute.</p></div>
          <div class="seg" id="histRange"><button data-r="day" class="on">24 hours</button><button data-r="week">7 days</button></div></div>
        <div class="hgrid">
          <div class="glass hbox wide"><h3>Internet traffic <small style="--c:var(--down)"><i></i>Download</small><small style="--c:var(--up)"><i></i>Upload</small></h3><div class="hc"><canvas id="hTraffic"></canvas><div class="tip" hidden></div></div></div>
          <div class="glass hbox"><h3>Ping to the internet</h3><div class="hc"><canvas id="hPing"></canvas><div class="tip" hidden></div></div></div>
          <div class="glass hbox"><h3>Router load <small style="--c:#ffb454"><i></i>CPU</small><small style="--c:#b497ff"><i></i>Memory</small></h3><div class="hc"><canvas id="hLoad"></canvas><div class="tip" hidden></div></div></div>
          <div class="glass hbox wide" id="usageCard">
            <h3>Data used by device <small>Wi-Fi devices only</small></h3>
            <div class="seg" id="usageRange" style="align-self:flex-start"><button data-u="day" class="on">Today</button><button data-u="week">7 days</button><button data-u="month">30 days</button></div>
            <div id="usageList"></div>
          </div>
          <div class="glass hbox wide" id="speedCard">
            <h3>Speed test</h3>
            <div class="sres" id="speedNow"></div>
            <p class="hint" id="speedHint">Measured from this device through your router, using Cloudflare's servers. It takes about 20 seconds and uses your connection fully while it runs.</p>
            <div class="sact"><button class="btn pri" id="speedRun" type="button">Run speed test</button></div>
            <div class="hist" id="speedHist"></div>
          </div>
          <div class="glass hbox wide" id="outageCard">
            <h3>Internet outages</h3>
            <p class="hint">Times the router could not reach the internet for at least two minutes.</p>
            <p id="outSum"></p>
            <ul class="olist" id="outList"></ul>
          </div>
        </div>
      </div></section>

      <!-- ZAPRET -->
      <section class="view" id="v-zapret" aria-label="Zapret"><div class="page">
        <div class="ph"><div><div class="eyebrow">Zapret</div><h2>DPI bypass, under control.</h2><p>Start, stop and back up the Zapret service running on your router.</p></div></div>
        <div class="zgrid">
          <div class="glass bigz" id="bigZ"></div>
          <div class="glass bk" id="bkCard"></div>
        </div>
        <div class="glass sbox" id="zHealth" hidden>
          <h3>Does the bypass work?</h3>
          <p id="zState"></p>
          <div id="zSites"></div>
          <form class="frow" id="zSiteForm"><input class="in mono" id="zSite" maxlength="253" placeholder="example.com" autocomplete="off" autocapitalize="off" spellcheck="false" aria-label="Test site"><button class="btn" type="submit">Add test site</button></form>
          <p class="hint">The router opens these sites every five minutes. If none opens, Zapret is restarted once, then you get a phone notification. A stopped process or missing firewall rules are put back within a minute.</p>
          <div class="sact"><button class="btn pri" id="zTest" type="button">Test now</button></div>
          <ul class="olist" id="zEvents"></ul>
        </div>
        <form class="glass sbox" id="zStrat" hidden>
          <h3>Strategy</h3>
          <label class="field" style="max-width:420px"><span>Method</span><select class="in" id="zStratSel">
            <option value="superonline">Fake with MD5 signature (Superonline)</option>
            <option value="fake">Fake packet, short TTL</option>
            <option value="fakedsplit">Fake split, short TTL</option>
            <option value="multisplit">Multi split</option>
          </select></label>
          <p class="hint">The new method is tried on the test sites. If they do not open, the old one comes back by itself. Connections can stall for a few seconds.</p>
          <div class="sact"><button class="btn pri" type="submit">Try and apply</button></div>
        </form>
        <form class="glass sbox" id="zScope" style="margin-top:16px">
          <h3>Which sites get the bypass?</h3>
          <label class="field" style="max-width:420px"><span>Scope</span><select class="in" id="zMode">
            <option value="none">All sites</option>
            <option value="hostlist">Only the sites on my list</option>
            <option value="autohostlist">Learn blocked sites automatically</option>
          </select></label>
          <p class="hint">Custom strategies and blockcheck are on the Zapret page of the stock interface. Changing the scope restarts Zapret for a few seconds.</p>
          <div class="sact"><button class="btn pri" type="submit">Apply</button><a class="btn" href="user1.asp" target="_blank" rel="noopener">Open Zapret settings</a></div>
        </form>
        <div class="glass sbox" id="zLists" style="margin-top:16px">
          <h3>Site lists</h3>
          <p class="hint">The first list is used when the scope is "Only the sites on my list". Sites on the second list never get the bypass. Every change restarts Zapret for a few seconds.</p>
          <div class="zl">
            <div><div class="eyebrow">Bypass these sites</div>
              <form class="frow" data-zl="user"><input class="in mono" maxlength="253" placeholder="example.com" autocomplete="off" autocapitalize="off" spellcheck="false" aria-label="Site to bypass"><button class="btn" type="submit">Add</button></form>
              <div class="zchips" id="zlUser"></div></div>
            <div><div class="eyebrow">Never bypass</div>
              <form class="frow" data-zl="exclude"><input class="in mono" maxlength="253" placeholder="example.com" autocomplete="off" autocapitalize="off" spellcheck="false" aria-label="Site to skip"><button class="btn" type="submit">Add</button></form>
              <div class="zchips" id="zlExclude"></div></div>
          </div>
        </div>
      </div></section>

      <!-- SETTINGS -->
      <section class="view" id="v-settings" aria-label="Settings"><div class="page">
        <div class="ph"><div><div class="eyebrow">Settings</div><h2>Change it from here.</h2><p>Internet, network and system controls. Changes are saved on the router.</p></div></div>
        <div class="sgrid">
          <div class="glass sbox swide" id="statusCard">
            <h3>Router status</h3>
            <div class="temps" id="temps"></div>
            <p class="hint"><span id="fwState"></span> <span class="mono" id="fwCurrent"></span> <a href="/Advanced_FirmwareUpgrade_Content.asp" target="_top">Firmware page</a></p>
            <ul class="vpns" id="vpnList"></ul>
          </div>

          <form class="glass sbox" id="dnsForm">
            <h3>DNS server</h3>
            <label class="field"><span>Provider</span><select class="in" id="dnsPreset">
              <option value="auto">Automatic (from your ISP)</option>
              <option value="8.8.8.8,8.8.4.4">Google</option>
              <option value="1.1.1.1,1.0.0.1">Cloudflare</option>
              <option value="9.9.9.9,149.112.112.112">Quad9</option>
              <option value="custom">Custom</option>
            </select></label>
            <div class="two" id="dnsCustom">
              <label class="field"><span>Primary</span><input class="in mono" id="dns1" inputmode="decimal" autocomplete="off"></label>
              <label class="field"><span>Secondary</span><input class="in mono" id="dns2" inputmode="decimal" autocomplete="off"></label>
            </div>
            <label class="chk" id="dnsDotRow"><input type="checkbox" id="dnsDot"> Encrypt queries (DNS over TLS)</label>
            <p class="hint">Encrypted queries cannot be read or changed by your provider. Works with Google, Cloudflare and Quad9.</p>
            <p class="hint">Saving restarts the internet connection for a few seconds.</p>
            <div class="sact"><button class="btn pri" type="submit">Save DNS</button></div>
          </form>

          <form class="glass sbox" id="cakeForm">
            <h3>Upload speed limit</h3>
            <label class="field"><span>Mbps (0 turns it off)</span><input class="in mono" id="cake" type="number" min="0" max="2000" step="1" required></label>
            <p class="hint">CAKE can keep ping low during uploads, but traffic handled by hardware acceleration skips it. On many routers this limit then has little or no effect.</p>
            <div class="sact"><button class="btn pri" type="submit">Save limit</button></div>
          </form>

          <form class="glass sbox" id="notifyForm">
            <h3>Phone notifications</h3>
            <label class="field"><span>ntfy address</span><input class="in mono" id="ntfyUrl" maxlength="140" placeholder="https://ntfy.sh/your-secret-topic" autocomplete="off" autocapitalize="off" spellcheck="false"></label>
            <div class="evs" id="ntfyEvents">
              <label class="chk"><input type="checkbox" value="new"> A new device joins the network</label>
              <label class="chk"><input type="checkbox" value="wan"> The internet comes back after an outage</label>
              <label class="chk"><input type="checkbox" value="zapret"> Zapret stops running or stops working (also when you stop it yourself)</label>
              <label class="chk"><input type="checkbox" value="backup"> No Zapret backup for 26 hours</label>
              <label class="chk"><input type="checkbox" value="firmware"> New router firmware is available</label>
            </div>
            <p class="hint">Install the ntfy app on your phone and subscribe to the same topic. Messages travel through the ntfy service and name the device, so use a long random topic and keep it secret. Use "Make a secret address" for one.</p>
            <div class="sact"><button class="btn pri" type="submit">Save</button><button class="btn" type="button" id="ntfyMake">Make a secret address</button><button class="btn" type="button" id="ntfyTest">Send a test</button><button class="btn danger" type="button" id="ntfyOff">Turn off</button></div>
          </form>

          <div class="glass sbox">
            <h3>UPnP</h3>
            <p class="hint" id="upnpState"></p>
            <p class="hint">UPnP lets devices open ports to the internet by themselves. Keep it off unless a game or app needs it.</p>
            <div class="sact"><button class="btn" id="upnpBtn" type="button">Turn on</button></div>
          </div>

          <div class="glass sbox">
            <h3>Router</h3>
            <p class="hint" id="routerHint">A full backup saves settings and files to the USB drive. A restart takes about two minutes.</p>
            <div class="sact">
              <button class="btn" id="fullBackup" type="button">Full backup</button>
              <button class="btn danger" id="reboot" type="button">Restart router</button>
            </div>
          </div>

          <div class="glass sbox wide" id="fwBox">
            <h3>Port forwarding</h3>
            <p class="hint">Opens a port on your internet connection and sends it to one device. Anyone on the internet can reach that port, so only forward what you need.</p>
            <div id="fwList"></div>
            <form class="fwform" id="fwForm">
              <label class="field"><span>Name</span><input class="in" id="fwName" maxlength="24" required autocomplete="off"></label>
              <label class="field"><span>Port</span><input class="in mono" id="fwExt" inputmode="numeric" placeholder="8080" required autocomplete="off"></label>
              <label class="field"><span>Send to</span><select class="in" id="fwIp"></select></label>
              <label class="field"><span>Device port</span><input class="in mono" id="fwPort" inputmode="numeric" placeholder="same" autocomplete="off"></label>
              <label class="field"><span>Protocol</span><select class="in" id="fwProto"><option value="TCP">TCP</option><option value="UDP">UDP</option><option value="BOTH">Both</option></select></label>
              <button class="btn pri" type="submit">Add</button>
            </form>
          </div>

          <div class="glass sbox" id="updCard">
            <h3>Dashboard updates</h3>
            <p class="hint"><span id="updState"></span></p>
            <label class="chk"><input type="checkbox" id="updAuto"> Check once a day</label>
            <p class="hint">The check asks GitHub for the version number. Nothing about your router is sent.</p>
            <div class="sact"><button class="btn pri" id="updRun" type="button" hidden>Update</button><button class="btn" id="updCheck" type="button">Check now</button></div>
          </div>

          <div class="glass sbox">
            <h3>Problem report</h3>
            <p class="hint">Collects the model, firmware, Wi-Fi radios and missing tools for a bug report. It holds no network names, addresses, device names or passwords.</p>
            <div class="sact"><button class="btn" id="diagBtn" type="button">Create report</button></div>
            <div id="diagBox" hidden>
              <pre class="logv" id="diagView" tabindex="0"></pre>
              <div class="sact"><button class="btn pri" id="diagCopy" type="button">Copy</button><a class="btn" href="https://github.com/Jarvis322/Asus-Merlin-Orbit-Dashboard/issues/new" target="_blank" rel="noopener">Open a GitHub issue</a></div>
            </div>
          </div>

          <div class="glass sbox wide">
            <h3>System log</h3>
            <div class="sact"><button class="btn" id="logBtn" type="button">Show latest entries</button></div>
            <pre class="logv" id="logView" tabindex="0" hidden></pre>
          </div>
        </div>
      </div></section>

      <!-- CLASSIC -->
      <section class="view" id="v-classic" aria-label="Classic settings"><div class="page">
        <div class="ph"><div><div class="eyebrow">Classic settings</div><h2>The full control room.</h2></div></div>
        <div class="glass classic">
          <div style="position:relative">
            <h3>Detailed settings stay in the stock Merlin interface.</h3>
            <p>Firewall rules, VPN, DHCP, system logs and every advanced option live in the classic Asuswrt-Merlin UI. This dashboard is the quick, live view of your network.</p>
            <a class="btn pri" id="classicBtn" target="_blank" rel="noopener">Open classic settings <svg class="i"><use href="#i-ext"/></svg></a>
          </div>
          <div class="shortcuts" id="shortcuts"></div>
        </div>
      </div></section>
    </div>

    <footer class="foot"><span>Live data from your router. Detailed settings stay in <a href="#/classic">Classic settings</a>.</span></footer>
  </main>
</div>
<dialog id="qrDlg" aria-labelledby="qrSsid">
  <div class="qrbox">
    <div><h3 id="qrSsid"></h3><p class="hint">Point a phone camera at the code to join this network.</p></div>
    <canvas id="qrCanvas" width="1" height="1" role="img" aria-label="Wi-Fi QR code"></canvas>
    <div class="field"><span>Password</span><div class="pwrow"><code class="mono" id="qrPw"></code><button class="btn" type="button" id="qrReveal">Show</button></div></div>
    <div class="sact"><button class="btn pri" type="button" id="qrClose">Close</button></div>
  </div>
</dialog>
<dialog id="devDlg" aria-labelledby="dlgTitle">
  <form id="devForm" method="dialog">
    <div><h3 id="dlgTitle"></h3><p class="hint mono" id="dlgMeta"></p></div>
    <label class="field"><span>Name</span><input class="in" id="dlgName" maxlength="32" autocomplete="off"></label>
    <label class="field"><span>Fixed IP address (empty = automatic)</span><input class="in mono" id="dlgIp" inputmode="decimal" autocomplete="off"></label>
    <div class="field"><span>Internet schedule</span>
      <label class="chk"><input type="checkbox" id="schOn"> Turn the internet off on a schedule</label>
    </div>
    <div id="schBox" hidden style="display:flex;flex-direction:column;gap:12px">
      <div class="two">
        <label class="field"><span>Off from</span><input class="in" type="time" id="schStart" value="22:00"></label>
        <label class="field"><span>Until</span><input class="in" type="time" id="schEnd" value="07:00"></label>
      </div>
      <div class="days" id="schDays">
        <label><input type="checkbox" value="1">Mon</label><label><input type="checkbox" value="2">Tue</label><label><input type="checkbox" value="3">Wed</label><label><input type="checkbox" value="4">Thu</label><label><input type="checkbox" value="5">Fri</label><label><input type="checkbox" value="6">Sat</label><label><input type="checkbox" value="7">Sun</label>
      </div>
    </div>
    <div class="field" id="dlgPause"><span>Pause internet</span>
      <div class="pause" id="pauseBtns">
        <button class="btn" type="button" data-pause="30">30 min</button><button class="btn" type="button" data-pause="60">1 hour</button><button class="btn" type="button" data-pause="180">3 hours</button><button class="btn" type="button" data-pause="720">12 hours</button>
      </div>
      <button class="btn pri" type="button" data-pause="0" id="pauseOff" hidden>Resume now</button>
      <em class="pz" id="pauseState"></em>
    </div>
    <div class="sact">
      <button class="btn pri" type="submit">Save</button>
      <button class="btn" type="button" id="dlgClose">Cancel</button>
      <button class="btn danger" type="button" id="dlgBlock">Block internet</button>
    </div>
  </form>
</dialog>
<div class="toast" id="toast" role="status"></div>

<script src="/js/jquery.js"></script>
<script src="/js/httpApi.js"></script>
<script>
/* Filled from /user/rtdash-data.htm, which rt-dashboard.sh writes on the router. */
const ROUTER_DATA = {
  model: "Router",
  firmware: "Asuswrt-Merlin",
  updatedAt: null,
  status: { online: false, wan: "", uptime: "", headline: "Reading your router." },
  system: { cpu: 0, memory: 0, pingMs: null },
  bands: [],
  devices: [],
  zapret: { running: false, scope: "", method: "", engine: "" },
  backup: { last: null, schedule: "No schedule", copies: 0, location: "USB" },
  classic: {
    url: "/index.asp",
    shortcuts: [
      { icon: "lan",    title: "Guest & networks", sub: "Guest Wi-Fi and SDN",      url: "/SDN.asp" },
      { icon: "wifi",   title: "Wireless",       sub: "SSID, security, channels", url: "/Advanced_Wireless_Content.asp" },
      { icon: "globe",  title: "WAN",            sub: "PPPoE & internet",         url: "/Advanced_WAN_Content.asp" },
      { icon: "lan",    title: "LAN & DHCP",     sub: "Addresses and leases",     url: "/Advanced_LAN_Content.asp" },
      { icon: "lock",   title: "Firewall",       sub: "Rules and filters",        url: "/Advanced_BasicFirewall_Content.asp" },
      { icon: "log",    title: "System log",     sub: "Events and diagnostics",   url: "/Main_LogStatus_Content.asp" },
      { icon: "user",   title: "Administration", sub: "Access, time, firmware",   url: "/Advanced_System_Content.asp" },
    ],
  },
};

const qs = (s, r=document) => r.querySelector(s);
const esc = s => String(s).replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const icon = n => `<svg class="i"><use href="#i-${n}"/></svg>`;
const D = ROUTER_DATA;

const BAND = {
  "2.4": { c: "var(--b24)", hex: "#ffb454", r: 295, label: "2.4 GHz" },
  "5":   { c: "var(--b5)",  hex: "#5cc8ff", r: 235, label: "5 GHz"   },
  "6":   { c: "var(--b6)",  hex: "#b497ff", r: 170, label: "6 GHz"   },
  "wired": { c: "var(--wired)", hex: "#7be0b0", r: 112, label: "Wired" },
};
// where each device sits on its ring (degrees, 0 = east, clockwise). Keeps labels from colliding.
const SLOTS = { "wired":[132,48], "6":[222], "5":[150,40], "2.4":[195,345,112], "5-2":[262,305], "5-3":[80,15] };
// "5-2" is the second 5 GHz radio of a tri-band model. It borrows the 5 GHz layout.
const baseOf = id => String(id).split('-')[0];
const EXTRA_HEX = { "5-2": "#ff7ab6", "5-3": "#4ee1d6" };
function ensureBand(id){
  if (!BAND[id]) BAND[id] = { ...BAND[baseOf(id)], hex: EXTRA_HEX[id] || '#8ea2ff', c: EXTRA_HEX[id] || '#8ea2ff' };
  return BAND[id];
}
// Bands sit on rings between 170 and 295 px, the highest frequency closest to the router.
function placeRings(){
  const rank = b => ({ '6': 0, '5-3': 1, '5-2': 2, '5': 3, '2.4': 4 })[b.id] ?? 3;
  const sorted = [...D.bands].sort((a, b) => rank(a) - rank(b));
  sorted.forEach((b, k) => { ensureBand(b.id).r = sorted.length === 1 ? 235 : Math.round(170 + k * 125 / (sorted.length - 1)); });
}

const ALL_TABS = [
  ["overview","Overview","overview"],["wifi","Wi-Fi","wifi"],["devices","Devices","devices"],["history","History","clock"],
  ["zapret","Zapret","shield"],["settings","Settings","sliders"],["classic","Classic settings","ext"],
];
let TABS = ALL_TABS;
// What this router can do, reported by the router. A missing report means everything.
const CAPS_ALL = { cake: true, zapret: true, wake: true, fullBackup: true, zapretBackup: true, usb: true, notify: true };
function applyCaps(){
  const c = D.caps;
  const tabs = c.zapret ? ALL_TABS : ALL_TABS.filter(t => t[0] !== 'zapret');
  if (tabs.length !== TABS.length){ TABS = tabs; buildNav(); go(); }
  const show = (el, on) => { if (el) el.style.display = on ? '' : 'none'; };
  show(qs('.panel-r'), c.zapret);
  show(qs('#cakeForm'), c.cake);
  show(qs('#fullBackup'), c.fullBackup);
  qs('#routerHint').textContent = c.fullBackup ? 'A full backup saves settings and files to the USB drive. A restart takes about two minutes.' : 'A restart takes about two minutes.';
  show(qs('#notifyForm'), c.notify);
  show(qs('#ntfyEvents [value=zapret]')?.closest('label'), c.zapret);
  show(qs('#ntfyEvents [value=backup]')?.closest('label'), c.zapretBackup);
  show(qs('#usageCard'), c.usb);
}

const isLight = () => document.documentElement.dataset.theme === 'light';
const inkW = () => isLight() ? '20,30,50' : '255,255,255';
const bandOf = d => BAND[d.band];
const sigInfo = dbm => dbm == null ? {n:0,t:"No signal",c:"#586272"} :
  dbm >= -50 ? {n:4,t:"Excellent",c:"#5eeaa8"} : dbm >= -60 ? {n:3,t:"Good",c:"#5eeaa8"} : dbm >= -70 ? {n:2,t:"Fair",c:"#ffb454"} : {n:1,t:"Weak",c:"#ff8a65"};
const bars = dbm => { const s = sigInfo(dbm); return `<span class="bars" style="--sc:${s.c}" aria-hidden="true">${[1,2,3,4].map(i=>`<i class="${i<=s.n?'f':''}"></i>`).join('')}</span>`; };
const fmtTime = d => d.toLocaleTimeString(RT_LOCALE,{hour:'numeric',minute:'2-digit',second:'2-digit'});
const fmtDate = iso => { if (!iso) return 'No backup yet'; const d = new Date(iso); return d.toLocaleDateString(RT_LOCALE,{month:'short',day:'numeric',year:'numeric'}) + ' ' + d.toLocaleTimeString(RT_LOCALE,{hour:'numeric',minute:'2-digit'}); };
const shortName = n => n.length > 16 ? n.slice(0,5) + '…' + n.slice(-5) : n;

/* ───────── nav / router ───────── */
function buildNav(){
  qs('#nav').innerHTML = TABS.map(([id,label,ic]) => `<a href="#/${id}" data-t="${id}" title="${label}  (${TABS.findIndex(t=>t[0]===id)+1})">${icon(ic)}<span>${label}</span></a>`).join('');
}
let cur = null;
function go(){
  const id = (location.hash.match(/^#\/(\w+)/)||[])[1];
  const t = TABS.find(t=>t[0]===id) ? id : 'overview';
  cur = t;
  document.querySelectorAll('.view').forEach(v => v.classList.toggle('on', v.id === 'v-'+t));
  document.querySelectorAll('.nav a').forEach(a => { const on = a.dataset.t===t; a.classList.toggle('on',on); on ? a.setAttribute('aria-current','page') : a.removeAttribute('aria-current'); });
  document.title = `${TABS.find(x=>x[0]===t)[1]} · ${D.model}`;
  if (t==='overview') requestAnimationFrame(()=>{sizeChart();sizePills();drawChart(performance.now())});
  const v = qs('#v-'+t); if (v) v.scrollTop = 0;
}
addEventListener('hashchange', go);
addEventListener('keydown', e => {
  if (qs('#devDlg').open) return;
  if (e.target.matches('input,textarea,select')) { if (e.key==='Escape') e.target.blur(); return; }
  if (e.metaKey||e.ctrlKey||e.altKey) return;
  const n = parseInt(e.key,10);
  if (n>=1 && n<=TABS.length) location.hash = '#/'+TABS[n-1][0];
  if (e.key==='/') { e.preventDefault(); location.hash='#/devices'; setTimeout(()=>qs('#q').focus(),30); }
});

/* ───────── header / status / vitals ───────── */
function renderHeader(){
  qs('#model').textContent = D.model; qs('#crumbSub').textContent = D.firmware;
  qs('#chipWan').textContent = D.status.wan;
  qs('#pill').classList.toggle('off', !D.status.online);
  qs('#pillTxt').textContent = D.status.online ? 'Online' : 'Offline';
  qs('#railOn').textContent = D.status.online ? 'Online' : 'Offline';
  qs('#pillWan').textContent = '· ' + D.status.wan;
  const h = D.status.headline; const m = h.match(/^(.*?)(\s+\S+\.?)$/);
  qs('#headline').innerHTML = m ? `${esc(m[1])} <em>${esc(m[2].trim())}</em>` : esc(h);
  qs('#uptime').textContent = D.status.uptime;
}
function gauge(p, c1, c2, id){
  const r=15, L=2*Math.PI*r;
  return `<svg width="38" height="38" viewBox="0 0 38 38"><defs><linearGradient id="${id}" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="${c1}"/><stop offset="1" stop-color="${c2}"/></linearGradient></defs>
  <circle cx="19" cy="19" r="${r}" fill="none" stroke="rgba(${inkW()},.08)" stroke-width="4"/>
  <circle cx="19" cy="19" r="${r}" fill="none" stroke="url(#${id})" stroke-width="4" stroke-linecap="round" stroke-dasharray="${L*p/100} ${L}" transform="rotate(-90 19 19)" style="transition:stroke-dasharray .8s cubic-bezier(.2,.8,.2,1)"/></svg>`;
}
// Temperatures, firmware and VPN tunnels, on the Settings tab.
const VPN_STATE = { up: 'On', connecting: 'Connecting', down: 'Not connected', error: 'Error' };
function renderStatus(){
  const { temp, firmware, vpn } = D.sys;
  const chips = [...(temp.cpu == null ? [] : [['CPU', temp.cpu]]), ...temp.radios.map(r => [BAND[r.id]?.label || r.id + ' GHz', r.c])];
  qs('#temps').innerHTML = chips.length
    ? chips.map(([name, c]) => `<span class="temp${c >= 90 ? ' hot' : ''}"><span>${esc(name)}</span><b class="mono">${c}°C</b></span>`).join('')
    : '<span class="hint">This router does not report temperatures.</span>';
  qs('#fwState').textContent = firmware.available ? `New firmware is available: ${firmware.latest}`
    : firmware.checks ? 'The firmware is up to date.' : 'Automatic firmware checks are turned off.';
  qs('#fwState').classList.toggle('warnt', firmware.available);
  qs('#fwCurrent').textContent = firmware.current;
  qs('#fwChip').hidden = !firmware.available;
  qs('#vpnList').innerHTML = vpn.length
    ? vpn.map(v => `<li><span class="vdot ${v.state}" aria-hidden="true"></span><b>${v.type === 'wireguard' ? 'WireGuard' : 'OpenVPN'} ${v.role === 'server' ? 'server' : 'client'} ${v.id}</b><span class="vname">${esc(v.name)}</span><span class="vstate">${VPN_STATE[v.state] || v.state}${v.peers == null ? '' : ` · ${v.peers} connected`}</span></li>`).join('')
    : '<li class="hint">No VPN is turned on.</li>';
}

function renderVitals(){
  const s = D.system, n = D.devices.length;
  qs('#vitals').innerHTML = `
   <div class="glass vit"><div class="l">CPU ${gauge(s.cpu,'#5cc8ff','#b497ff','gc')}</div><div class="v mono">${s.cpu}<small>%</small>${D.sys.temp.cpu == null ? '' : `<small class="vtemp">${D.sys.temp.cpu}°C</small>`}</div></div>
   <div class="glass vit"><div class="l">Memory ${gauge(s.memory,'#ffb454','#ff8fb8','gm')}</div><div class="v mono">${s.memory}<small>%</small></div></div>
   <div class="glass vit"><div class="l">Devices online</div><div class="v mono">${n}</div><div class="dots">${D.devices.map(d=>`<i style="color:${bandOf(d).hex};background:${bandOf(d).hex}" title="${esc(d.name)}"></i>`).join('')}</div></div>
   <div class="glass vit"><div class="l">Ping</div><div class="v mono">${s.pingMs ?? '–'}<small>ms</small></div><div class="bar"><i style="width:${Math.min(100,s.pingMs ?? 0)}%"></i></div></div>`;
}

/* ───────── topology map ───────── */
const NS = 'http://www.w3.org/2000/svg';
let nodes = [], sweepG, sweepA = 0, sel = null;
const mk = (n, a={}, p) => { const e=document.createElementNS(NS,n); for(const k in a) e.setAttribute(k,a[k]); p&&p.appendChild(e); return e; };

function buildMap(){
  const host = qs('#map'); host.innerHTML = '';
  const svg = mk('svg',{viewBox:'-340 -340 680 680',preserveAspectRatio:'xMidYMid meet',role:'img','aria-label':'Network map'}); host.appendChild(svg);
  const defs = mk('defs',{},svg);
  defs.innerHTML = `
   <radialGradient id="rg" cx="35%" cy="25%" r="90%"><stop offset="0" stop-color="#2d3b5c"/><stop offset=".6" stop-color="#121a2b"/><stop offset="1" stop-color="#0a0e17"/></radialGradient>
   <radialGradient id="glow"><stop offset="0" stop-color="#5cc8ff" stop-opacity=".30"/><stop offset=".55" stop-color="#b497ff" stop-opacity=".08"/><stop offset="1" stop-color="#5cc8ff" stop-opacity="0"/></radialGradient>
   <radialGradient id="disc"><stop offset="0" stop-color="#fff" stop-opacity=".0"/><stop offset="1" stop-color="#9fd8ff" stop-opacity=".035"/></radialGradient>
   <radialGradient id="fade"><stop offset="0" stop-color="#fff" stop-opacity=".15"/><stop offset=".45" stop-color="#fff"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></radialGradient>
   <mask id="sm" maskUnits="userSpaceOnUse" x="-340" y="-340" width="680" height="680"><circle r="332" fill="url(#fade)"/></mask>`;
  mk('circle',{r:340,fill:'url(#disc)'},svg);
  mk('circle',{r:210,fill:'url(#glow)'},svg);

  // radar sweep
  const sweepW = mk('g',{mask:'url(#sm)'},svg); sweepG = mk('g',{},sweepW);
  const N = 22, span = 62;
  for (let i=0;i<N;i++){
    const a0 = -span*(i+1)/N, a1 = -span*i/N, R=332, rad=a=>a*Math.PI/180;
    mk('path',{d:`M0 0L${R*Math.cos(rad(a0))} ${R*Math.sin(rad(a0))}A${R} ${R} 0 0 1 ${R*Math.cos(rad(a1))} ${R*Math.sin(rad(a1))}Z`,fill:'#8fd6ff','fill-opacity':(0.085*Math.pow(1-i/N,2.2)).toFixed(4)},sweepG);
  }
  mk('line',{x1:0,y1:0,x2:332,y2:0,stroke:'#8fd6ff','stroke-opacity':.28,'stroke-width':1},sweepG);

  // rings + labels
  const gl = mk('g',{},svg), ll = mk('g',{},svg), lk = mk('g',{},svg), ng = mk('g',{},svg), pk = mk('g',{},svg);
  const bandsPresent = [...D.bands].sort((a,b) => BAND[a.id].r - BAND[b.id].r);
  const hasWired = D.devices.some(d=>d.band==='wired');
  const ringList = [...(hasWired?[{id:'wired',label:'Wired',sub:'LAN'}]:[]), ...bandsPresent.map(b=>({id:b.id,label:b.label,sub:b.ssid,ch:b.channel}))];
  ringList.forEach(rg => {
    const B = BAND[rg.id];
    mk('circle',{r:B.r,class:'ringl',stroke:B.hex,'stroke-opacity':rg.id==='wired'?.28:.2,'stroke-dasharray':rg.id==='wired'?'':'1 7','stroke-linecap':'round','stroke-width':rg.id==='wired'?1:1.6},gl);
    mk('circle',{r:B.r,class:'ringl',stroke:B.hex,'stroke-opacity':.06},gl);
    const txt = rg.id==='wired' ? 'Wired' : `${rg.label}  ${rg.sub}`, ch = rg.ch ? `CH ${rg.ch}` : 'LAN';
    const g = mk('g',{class:'plbl pill-g',transform:`translate(0 ${-B.r})`},ll);
    mk('rect',{y:-12,height:24,rx:12,stroke:B.hex,'stroke-opacity':.4},g);
    mk('circle',{cy:0,r:3.2,fill:B.hex},g);
    const t = mk('text',{y:4.2},g); t.textContent = txt;
    const t2 = mk('text',{y:4,'text-anchor':'end',class:'c'},g); t2.textContent = ch;
  });
  sizePills();

  // router core
  const rc = mk('g',{},svg);
  mk('circle',{r:58,fill:'none',stroke:'#9fd8ff','stroke-opacity':.12},rc).innerHTML = '<animate attributeName="r" values="46;62;46" dur="4s" repeatCount="indefinite"/><animate attributeName="stroke-opacity" values=".35;0;.35" dur="4s" repeatCount="indefinite"/>';
  mk('circle',{r:44,fill:'url(#rg)',stroke:`rgba(${inkW()},.22)`,'stroke-width':1.2},rc);
  mk('circle',{r:44,fill:'none',stroke:'#5cc8ff','stroke-opacity':.25,'stroke-width':5,filter:'blur(4px)'},rc);
  const ri = mk('use',{href:'#i-router',x:-13,y:-24,width:26,height:26,style:'fill:none;stroke:#cfe7ff;stroke-width:1.6;stroke-linecap:round;stroke-linejoin:round'},rc);
  const rt = mk('text',{y:25,'text-anchor':'middle',style:'font:600 10.5px var(--mono);fill:#cfe0f5;letter-spacing:.04em'},rc); rt.textContent = D.model;

  // devices
  nodes = [];
  const counters = {};
  D.devices.forEach((d,idx) => {
    const B = bandOf(d); const k = counters[d.band] = (counters[d.band]||0);
    const slots = SLOTS[d.band] || SLOTS[baseOf(d.band)], total = D.devices.filter(x=>x.band===d.band).length;
    const slot = total <= slots.length ? slots[k] : -60 + 300*(k+.5)/total; counters[d.band]++;
    const link = mk('line',{class:'lnk',x1:0,y1:0,x2:0,y2:0,style:`--c:${B.hex}`},lk);
    const g = mk('g',{class:'node',tabindex:0,role:'button','aria-label':`${d.name}, ${d.network}, ${d.ip}`,style:`--c:${B.hex}`},ng);
    mk('circle',{class:'halo',r:34,'stroke-width':1.2},g);
    mk('circle',{class:'halo',r:40,'stroke-width':.8,'stroke-dasharray':'2 4'},g);
    mk('circle',{class:'bg',r:23,stroke:B.hex},g);
    mk('use',{href:'#i-'+d.kind,x:-11,y:-11,width:22,height:22,style:`fill:none;stroke:${B.hex};stroke-width:1.7;stroke-linecap:round;stroke-linejoin:round`},g);
    const side = 0;
    const nm = mk('text',{class:'nm',y:side?-1:44,x:side*33,style:'text-anchor:'+(side?(side<0?'end':'start'):'middle')},g); nm.textContent = shortName(d.name);
    const sg = mk('text',{class:'sg',y:side?14:60,x:side*33,style:'text-anchor:'+(side?(side<0?'end':'start'):'middle')},g); sg.textContent = d.signal==null ? 'wired' : d.signal+' dBm';
    mk('circle',{class:'hit',r:30},g);
    const pkt = mk('circle',{r:2.2,fill:B.hex,opacity:0},pk);
    const n = {d,g,link,pkt,B,base:slot*Math.PI/180,phase:idx*1.7,per:5+((idx*37)%5),x:0,y:0};
    g.addEventListener('click',()=>select(n===sel?null:n));
    g.addEventListener('keydown',e=>{if(e.key==='Enter'||e.key===' '){e.preventDefault();select(n===sel?null:n)}});
    g.addEventListener('mouseenter',()=>link.classList.add('hl'));
    g.addEventListener('mouseleave',()=>{ if(n!==sel) link.classList.remove('hl') });
    nodes.push(n);
  });
  svg.addEventListener('click',e=>{ if(e.target===svg) select(null) });
  layoutNodes(0);
}
/* ───────── 3D map ───────── */
// The three.js bundle is loaded only when the 3D view is first shown.
let map3 = null, mapMode = '2d', map3Script = null;
const nodeKey = d => d.ip + '|' + d.name;
const signalText = d => d.signal == null ? 'wired' : d.signal + ' dBm';
const webgl = (() => { try { return !!document.createElement('canvas').getContext('webgl2'); } catch (e) { return false; } })();
const map3Items = () => D.devices.map(d => ({ key: nodeKey(d), name: shortName(d.name), sub: signalText(d), icon: d.kind, color: BAND[d.band].hex, ring: d.band, signal: d.signal, rate: d.mac }));
function map3Data(){
  const rings = [...D.bands].sort((a,b) => BAND[a.id].r - BAND[b.id].r).map(b => ({ id: b.id, label: b.label, sub: b.ssid }));
  if (D.devices.some(d => d.band === 'wired')) rings.unshift({ id: 'wired', label: 'Wired', sub: 'LAN' });
  return { model: D.model, light: isLight(), rings: rings.map(r => ({ ...r, color: BAND[r.id].hex, radius: BAND[r.id].r })), nodes: map3Items() };
}
function loadMap3(){
  map3Script ||= new Promise((resolve, reject) => {
    const tag = document.createElement('script');
    tag.src = '/user/rtdash-map3d.js';
    tag.onload = () => window.RTMap3D ? resolve() : reject(new Error('3D bundle missing'));
    tag.onerror = () => { map3Script = null; tag.remove(); reject(new Error('3D bundle not loaded')); };
    document.head.appendChild(tag);
  });
  return map3Script;
}
function showMapMode(mode){
  qs('#map').hidden = mode === '3d';
  qs('#map3d').hidden = mode !== '3d';
  document.querySelectorAll('#mapMode button').forEach(b => b.classList.toggle('on', b.dataset.mode === mode));
}
async function setMapMode(mode){
  mapMode = mode;
  showMapMode(mode);
  if (mode !== '3d'){ map3?.dispose(); map3 = null; sizePills(); return; }
  try {
    await loadMap3();
    if (mapMode !== '3d' || map3) return;
    map3 = RTMap3D.create(qs('#map3d'), { onSelect: key => select(nodes.find(n => nodeKey(n.d) === key) || null) });
    map3.update(map3Data());
    map3.setRates(RATES);
    map3.select(sel ? nodeKey(sel.d) : null);
  } catch (error) {
    console.error(error);
    mapMode = '2d'; map3 = null; showMapMode('2d'); sizePills();
    notice('The 3D map could not start, so the flat map is shown.');
  }
}
function initMapMode(){
  if (!webgl) return;
  qs('#mapMode').hidden = false;
  qs('#mapMode').addEventListener('click', event => {
    const button = event.target.closest('button[data-mode]');
    if (!button) return;
    try { localStorage.setItem('rtdash_map', button.dataset.mode); } catch (e) {}
    setMapMode(button.dataset.mode);
  });
  let saved = null;
  try { saved = localStorage.getItem('rtdash_map'); } catch (e) {}
  // 3D by default on a desktop that has not asked for less motion.
  setMapMode(saved || (innerWidth >= 1000 && !matchMedia('(prefers-reduced-motion: reduce)').matches ? '3d' : '2d'));
  new MutationObserver(() => map3?.update(map3Data())).observe(document.documentElement, { attributes: true, attributeFilter: ['data-theme'] });
}

function sizePills(){
  document.querySelectorAll('.pill-g').forEach(g=>{
    const [rect,dot,t,t2]=g.children; let w1=0,w2=0; try{ w1=t.getBBox().width; w2=t2.getBBox().width; }catch(e){}
    if(!w1){ w1=t.textContent.length*6.6; w2=t2.textContent.length*6.2; }
    const w = 14+10+w1+14+w2+12;
    rect.setAttribute('x',-w/2); rect.setAttribute('width',w); dot.setAttribute('cx',-w/2+13);
    t.setAttribute('x',-w/2+24); t2.setAttribute('x',w/2-12);
  });
}
function layoutNodes(t){
  const k = innerWidth<1000 ? 1.6 : 1;
  nodes.forEach(n=>{
    const a = n.base + Math.sin(t*0.00035 + n.phase)*0.045, r = n.B.r;
    n.x = Math.cos(a)*r; n.y = Math.sin(a)*r;
    n.g.setAttribute('transform',`translate(${n.x.toFixed(1)} ${n.y.toFixed(1)}) scale(${k})`);
    const L=44, ux=n.x/r, uy=n.y/r, E=24*k;
    n.link.setAttribute('x1',(ux*L).toFixed(1)); n.link.setAttribute('y1',(uy*L).toFixed(1));
    n.link.setAttribute('x2',(n.x-ux*E).toFixed(1)); n.link.setAttribute('y2',(n.y-uy*E).toFixed(1));
    // data packet along the link
    const p = ((t/1000 + n.phase*0.9) % n.per) / n.per;
    if (p < 0.28){ const k=p/0.28, e=k*k*(3-2*k), out=(Math.floor((t/1000+n.phase*.9)/n.per)%2)===0;
      const f = out? e : 1-e; n.pkt.setAttribute('cx',(ux*L+(n.x-ux*E-ux*L)*f).toFixed(1)); n.pkt.setAttribute('cy',(uy*L+(n.y-uy*E-uy*L)*f).toFixed(1));
      n.pkt.setAttribute('opacity',(Math.sin(k*Math.PI)*.9).toFixed(2)); }
    else n.pkt.setAttribute('opacity',0);
  });
}
function select(n){
  sel = n;
  nodes.forEach(x=>{ x.g.classList.toggle('sel',x===n); x.link.classList.toggle('hl',x===n); });
  map3?.select(n ? nodeKey(n.d) : null);
  renderInspect();
}
function renderLegend(){
  const rows = [...D.bands].reverse().map(b=>`<span style="--c:${BAND[b.id].hex}"><i></i><b>${esc(b.label)}</b>${esc(b.ssid)}</span>`);
  if (D.devices.some(d=>d.band==='wired')) rows.push(`<span style="--c:${BAND.wired.hex}"><i></i><b>Wired</b>LAN</span>`);
  qs('#legend').innerHTML = rows.join('');
}
function renderInspect(){
  const el = qs('#inspect');
  if (!sel){ el.innerHTML = `<div class="eyebrow">Inspector</div><div class="empty">Select a node on the map to see its connection details.</div>`; return; }
  const d = sel.d, s = sigInfo(d.signal), B = sel.B;
  el.innerHTML = `<div class="eyebrow">Inspector</div>
   <div class="hd"><div class="avatar" style="color:${B.hex};border-color:${B.hex}55;background:${B.hex}16">${icon(d.kind)}</div><div style="min-width:0"><div class="n" style="overflow:hidden;text-overflow:ellipsis">${esc(d.name)}</div><div class="s">${esc(d.network)}</div></div></div>
   <dl class="kv"><dt>IP address</dt><dd class="mono">${esc(d.ip)}</dd><dt>Signal</dt><dd style="display:flex;gap:8px;justify-content:flex-end;align-items:center">${bars(d.signal)}<span class="mono">${d.signal==null?'No signal':d.signal+' dBm'}</span></dd><dt>Quality</dt><dd>${s.t}</dd><dt>Speed</dt><dd class="mono" data-rate="${esc(d.mac)}"></dd></dl><button type="button" class="btn" data-dev="${esc(d.mac)}">Manage device</button>`;
  paintRates();
}

/* ───────── throughput ───────── */
const HIST = 61, hist = {down:new Array(HIST).fill(0), up:new Array(HIST).fill(0)};
let lastSample = 0;
function pushSample(down, up){
  hist.down.push(down); hist.down.shift(); hist.up.push(up); hist.up.shift();
  const mbps = v => v < 100 ? v.toFixed(1) : String(Math.round(v));
  qs('#dl').textContent = mbps(down); qs('#ul').textContent = mbps(up);
  lastSample = performance.now();
}
let cv, cx, cw=0, ch=0;
function sizeChart(){
  cv = qs('#chart'); const r = cv.getBoundingClientRect(); const dpr = Math.min(2,devicePixelRatio||1);
  if (!r.width) return; cw = r.width; ch = r.height; cv.width = cw*dpr; cv.height = ch*dpr; cx = cv.getContext('2d'); cx.setTransform(dpr,0,0,dpr,0,0);
}
function curve(ctx, pts){
  ctx.moveTo(pts[0][0],pts[0][1]);
  for(let i=1;i<pts.length-1;i++){ const mx=(pts[i][0]+pts[i+1][0])/2, my=(pts[i][1]+pts[i+1][1])/2; ctx.quadraticCurveTo(pts[i][0],pts[i][1],mx,my); }
  const l=pts[pts.length-1]; ctx.lineTo(l[0],l[1]);
}
function drawChart(now){
  if (!cx || !cw) return;
  const frac = Math.min(1,(now-lastSample)/1000);
  const padT=26, padB=22, padL=14, padR=14, W=cw-padL-padR, H=ch-padT-padB;
  const peak = Math.max(...hist.down,...hist.up);
  const max = Math.max(10, Math.ceil(peak*1.25/10)*10);
  qs('#scale').textContent = `peak ${peak.toFixed(1)} Mbps`;
  cx.clearRect(0,0,cw,ch);
  cx.font = '10px ui-monospace,Menlo,monospace'; cx.textBaseline='middle';
  for (let i=0;i<=3;i++){
    const y = padT + H*i/3; cx.strokeStyle=`rgba(${inkW()},.06)`; cx.setLineDash(i===3?[]:[2,5]); cx.beginPath(); cx.moveTo(padL,y); cx.lineTo(cw-padR,y); cx.stroke();
    cx.setLineDash([]); cx.fillStyle='rgba(140,151,169,.55)'; cx.textAlign='left'; if(i<3) cx.fillText(Math.round(max*(1-i/3)),padL,y-8);
  }
  const step = W/(HIST-2);
  const X = i => padL + (i - frac)*step, Y = v => padT + H*(1 - v/max);
  const series = isLight() ? [[hist.up,'#d6336c','rgba(214,51,108,'],[hist.down,'#1f6feb','rgba(31,111,235,']] : [[hist.up,'#ff8fb8','rgba(255,143,184,'],[hist.down,'#e9f1ff','rgba(150,205,255,']];
  series.forEach(([arr,col,fc],si)=>{
    const pts = arr.map((v,i)=>[X(i),Y(v)]);
    cx.save(); cx.beginPath(); cx.rect(padL,0,W,ch); cx.clip();
    const grad = cx.createLinearGradient(0,padT,0,padT+H); grad.addColorStop(0,fc+(si?'.28)':'.16)')); grad.addColorStop(1,fc+'0)');
    cx.beginPath(); curve(cx,pts); cx.lineTo(pts[pts.length-1][0],padT+H); cx.lineTo(pts[0][0],padT+H); cx.closePath(); cx.fillStyle=grad; cx.fill();
    cx.beginPath(); curve(cx,pts); cx.strokeStyle=col; cx.lineWidth=si?1.9:1.5; cx.lineJoin='round'; cx.shadowColor=col; cx.shadowBlur=si?12:8; cx.stroke(); cx.restore();
    const lp = pts[pts.length-1]; const hx = Math.min(lp[0], padL+W);
    cx.beginPath(); cx.arc(hx,lp[1],3.2,0,7); cx.fillStyle=col; cx.shadowColor=col; cx.shadowBlur=14; cx.fill(); cx.shadowBlur=0;
  });
  cx.fillStyle='rgba(140,151,169,.5)'; cx.textBaseline='alphabetic'; cx.textAlign='left'; cx.fillText(rtTr('−60s'),padL,ch-6); cx.textAlign='right'; cx.fillText(rtTr('now'),cw-padR,ch-6);
}

/* ───────── Zapret + backup ───────── */
let zBusy = false, zCommand = 'restart';
const zapState = () => zBusy ? 'busy' : (D.zapret.running ? 'run' : 'stop');
function shieldHTML(){
  return `<div class="shield"><svg class="ring" viewBox="0 0 104 104"><circle cx="52" cy="52" r="49" fill="none" stroke="rgba(${inkW()},.07)"/><g class="ringa"><circle cx="52" cy="52" r="49" fill="none" stroke="${zapState()==='busy'?'#ffb454':'#5eeaa8'}" stroke-width="1.6" stroke-dasharray="60 250" stroke-linecap="round" opacity=".9"/><circle cx="52" cy="52" r="41" fill="none" stroke="${zapState()==='busy'?'#ffb454':'#5eeaa8'}" stroke-opacity=".5" stroke-dasharray="2 7" stroke-linecap="round"/></g></svg><div class="core">${icon('shield')}</div></div>`;
}
const zTitle = () => ({run:`Running · ${D.zapret.scope}`,stop:'Stopped',busy:({restart:'Restarting…',start:'Starting…',stop:'Stopping…'})[zCommand]})[zapState()];
const zSub = () => ({run:'DPI bypass is active',stop:'DPI bypass is off',busy:'Applying changes'})[zapState()];
function zButtons(){
  const s = zapState();
  return `<button class="btn" data-z="restart" ${s==='busy'?'disabled':''}>${icon('restart')}Restart</button>` +
    (s==='stop' ? `<button class="btn go" data-z="start">${icon('play')}Start</button>` : `<button class="btn danger" data-z="stop" ${s==='busy'?'disabled':''}>${icon('stop')}Stop</button>`);
}
function renderZapret(){
  const z = D.zapret, s = zapState();
  const cls = s==='stop' ? 'stopped' : s==='busy' ? 'busy' : '';
  const c = qs('#zapCard'); c.className = 'glass zap '+cls;
  c.innerHTML = `
   <div class="zap-hd"><div><div class="eyebrow">Control module</div><h3>Zapret<span>DPI bypass</span></h3></div>
   <span class="pill ${s==='stop'?'off':''}" style="${s==='busy'?'color:var(--warn);background:rgba(255,180,84,.09);border-color:rgba(255,180,84,.25)':''}"><span class="dot" style="${s==='busy'?'background:var(--warn)':''}"></span>${s==='run'?'Active':s==='busy'?'Busy':'Off'}</span></div>
   ${shieldHTML()}
   <div class="zstate"><b>${zTitle()}</b><span>${zSub()}</span></div>
   <div class="rows"><div><span>Method</span><span class="mono">${esc(z.method)}</span></div><div><span>Engine</span><span class="mono">${esc(z.engine)}</span></div></div>
   <div class="acts">${zButtons()}</div>
   <div class="zap-bk"><div class="t"><b>Last backup</b>${fmtDate(D.backup.last)}<br>${esc(D.backup.schedule)} · ${D.backup.copies} copies on ${esc(D.backup.location)}</div><button class="btn" data-b="now" ${bkBusy?'disabled':''}>${bkBusy?'Backing up…':'Back up now'}</button></div>`;
  const b = qs('#bigZ'); b.className = 'glass bigz '+cls;
  b.innerHTML = `<div class="top2">${shieldHTML()}<div><div class="eyebrow">Service status</div><h3>${zTitle()}</h3><p class="lead">${s==='stop'?'Blocked sites are no longer being routed around. Start Zapret to restore access.':'Traffic to blocked sites is being rewritten on the router so it reaches you unharmed.'}</p></div></div>
   <div class="rows"><div><span>Scope</span><span>${esc(z.scope)}</span></div><div><span>Method</span><span class="mono">${esc(z.method)}</span></div><div><span>Engine</span><span class="mono">${esc(z.engine)}</span></div></div>
   <div class="acts">${zButtons()}</div>`;
}
let bkBusy = false, bkNew = false;
function renderBackup(){
  const k = D.backup, n = Math.min(14,k.copies);
  const slots = Array.from({length:n},(_,i)=>`<i style="--h:${38+((i*47)%50)}%"></i>`).join('');
  qs('#bkCard').innerHTML = `<div class="eyebrow">Backups</div><h3>Zapret backup</h3>
   <div class="big"><div><small>Last backup</small><b>${fmtDate(k.last)}</b></div><div><small>Schedule</small><b>${esc(k.schedule)}</b></div><div><small>Stored</small><b>${k.copies}<span>copies on ${esc(k.location)}</span></b></div></div>
   <div class="slots ${bkNew?'new':''}">${slots}</div><div class="slotl"><span>Oldest</span><span>Latest</span></div>
   <button class="btn pri" data-b="now" ${bkBusy?'disabled':''}>${bkBusy?`<span class="spin">${icon('restart')}</span>Backing up…`:`${icon('save')}Back up now`}</button>
   <div class="progress ${bkBusy?'on':''}"><i id="pbar"></i></div>`;
  if (bkBusy) requestAnimationFrame(()=>requestAnimationFrame(()=>{ const p=qs('#pbar'); if(p) p.style.width='100%'; }));
}
function toast(msg, ms = 2600){ const t=qs('#toast'); t.textContent=msg; t.classList.add('on'); clearTimeout(toast.t); toast.t=setTimeout(()=>t.classList.remove('on'),ms); }

/* Actions go through the router's service events (see rt-dashboard.sh). */
const sleep = ms => new Promise(r => setTimeout(r, ms));
function runService(name){ httpApi.nvramSet({ action_mode: 'apply', rc_service: 'restart_' + name }); }
// Re-reads the router state until `done` is true or the time runs out.
async function waitFor(done, seconds){
  const end = Date.now() + seconds*1000;
  while (Date.now() < end){
    await sleep(3000);
    const data = await loadData();
    if (data && done(data)) return true;
  }
  return false;
}
const Actions = {
  async zapret(cmd){
    const since = lastGenerated;
    runService({ restart:'zapretrestart', start:'zapreton', stop:'zapretoff' }[cmd]);
    return waitFor(d => d.generated > since + 5 && d.zapret.running === (cmd !== 'stop'), 45);
  },
  async backup(){
    const before = D.backup.last;
    runService('rtdashbackup');
    return waitFor(d => d.backup.latest && new Date(d.backup.latest*1000).toISOString() !== before, 45);
  },
};
document.addEventListener('click', async e => {
  const z = e.target.closest('[data-z]'), b = e.target.closest('[data-b]');
  if (z && !zBusy){
    const cmd = z.dataset.z;
    if (cmd==='stop' && !confirm('Stop Zapret? Blocked sites will stop opening.')) return;
    if (cmd==='restart' && !confirm('Restart Zapret?')) return;
    zCommand = cmd; zBusy = true; renderZapret();
    const ok = await Actions.zapret(cmd); zBusy = false; renderZapret();
    toast(!ok ? 'The router did not confirm the change' : cmd==='stop' ? 'Zapret stopped' : cmd==='start' ? 'Zapret started' : 'Zapret restarted');
  }
  if (b && !bkBusy){
    bkBusy = true; bkNew=false; renderBackup(); renderZapret();
    const ok = await Actions.backup(); bkBusy = false; bkNew = ok; renderBackup(); renderZapret(); bkNew = false;
    toast(ok ? 'Backup saved to '+D.backup.location : 'Backup was not confirmed. Check that the USB drive is connected.');
  }
});

/* ───────── Wi-Fi view ───────── */
const SPEC = {
  "2.4": { chans: Array.from({length:13},(_,i)=>i+1), every:1, span: (ch)=>[ch,ch] },
  "5":   { chans: [36,40,44,48,52,56,60,64,100,104,108,112,116,120,124,128,132,136,140,144,149,153,157,161,165], every:4,
           span:(ch,w)=>{ const arr=[[36,48],[52,64],[100,112],[116,128],[132,144],[149,161]]; if(w>=160) return ch<=64?[36,64]:ch<=128?[100,128]:[ch,ch]; if(w>=80){const g=arr.find(([a,b])=>ch>=a&&ch<=b); return g||[ch,ch];} return [ch,ch]; } },
  "6":   { chans: Array.from({length:24},(_,i)=>1+i*4), every:4, span:(ch,w)=>{ const n = Math.max(1,(w||20)/20); const start = 1+Math.floor((ch-1)/(4*n))*4*n; return [start, start+4*(n-1)]; } },
};
function renderWifi(){
  const total = D.devices.length;
  qs('#wifiSub').textContent = `${D.bands.length} band${D.bands.length===1?'':'s'} broadcasting, ${D.devices.filter(d=>d.band!=='wired').length} wireless client${D.devices.filter(d=>d.band!=='wired').length===1?'':'s'} connected.`;
  qs('#bands').innerHTML = [...D.bands].reverse().map(b => {
    const B = BAND[b.id], sp = SPEC[baseOf(b.id)], list = D.devices.filter(d=>d.band===b.id);
    const [s0,s1] = sp.span(b.channel,b.width);
    // 6 GHz has more channels than fit, so show the block of 24 that holds the active one.
    const chans = baseOf(b.id)==='6' ? sp.chans.map(c=>c+Math.floor((s0-1)/96)*96) : sp.chans, n = chans.length, pos = i => (i+.5)/n*100;
    const i0 = Math.max(0,chans.indexOf(s0)), i1 = Math.max(i0,chans.indexOf(s1));
    const left = (i0+0)/n*100, right = (i1+1)/n*100;
    const ticks = chans.map((c,i)=>`<i class="tk ${i%sp.every===0?'m':''}" style="left:${pos(i)}%"></i>`).join('');
    const labels = chans.map((c,i)=> (b.id==='2.4' || i%(baseOf(b.id)==='6'?3:2)===0) ? `<span class="tl" style="left:${pos(i)}%">${c}</span>`:'').join('');
    const wLabel = b.width ? `${b.width} MHz` : `CH ${b.channel}`;
    return `<article class="glass band" style="--c:${B.hex}">
     <div class="id"><div class="f">${b.label.replace(' GHz','')}<small>GHz</small></div><div class="ss">${esc(b.ssid)}</div><div class="sub">Network name (SSID)</div><button type="button" class="btn" data-qr="${b.id.replace('.', '')}">Wi-Fi QR</button></div>
     <div><div class="facts"><div><small>Channel</small><b class="mono">${b.channel}</b></div><div><small>Width</small><b class="mono">${b.width?b.width+'<span>MHz</span>':'—'}</b></div><div><small>Clients</small><b class="mono">${list.length}</b></div></div>
      <div class="spec" aria-label="Channel ${b.channel}">${ticks}${labels}<div class="blk" style="left:calc(${left}% + 2px);width:calc(${right-left}% - 4px)"></div><span class="lbl" style="left:${(left+right)/2}%;top:15px">${wLabel}</span></div>
      <div class="cl">${list.length? list.map(d=>`<span class="tag">${icon(d.kind)}${esc(d.name)}<em>${d.signal==null?'–':d.signal+' dBm'}</em></span>`).join('') : '<span class="none">No devices connected</span>'}</div></div>
    </article>`; }).join('');
}

/* ───────── Devices view ───────── */
let q = '', filt = 'all', sort = {k:'name',dir:1};
function renderSeg(){
  const opts = [{id:'all',label:'All',n:D.devices.length}, ...D.bands.map(b=>({id:b.id,label:b.label,c:BAND[b.id].hex,n:D.devices.filter(d=>d.band===b.id).length})), {id:'wired',label:'Wired',c:BAND.wired.hex,n:D.devices.filter(d=>d.band==='wired').length}];
  qs('#seg').innerHTML = opts.map(o=>`<button data-f="${o.id}" class="${filt===o.id?'on':''}">${o.c?`<i style="--c:${o.c}"></i>`:''}${o.label}<span style="color:var(--dim)">${o.n}</span></button>`).join('');
}
function renderDevices(){
  qs('#devTitle').textContent = `${D.devices.length} device${D.devices.length===1?'':'s'} online.`;
  const term = q.trim().toLowerCase();
  let rows = D.devices.filter(d => (filt==='all'||d.band===filt) && (!term || [d.name,d.ip,d.network].some(x=>x.toLowerCase().includes(term))));
  const key = {name:d=>d.name.toLowerCase(), network:d=>d.network.toLowerCase(), ip:d=>d.ip.split('.').map(n=>n.padStart(3,'0')).join('.'), signal:d=>d.signal==null?-999:d.signal};
  rows.sort((a,b)=> (key[sort.k](a)>key[sort.k](b)?1:-1)*sort.dir);
  const th = (k,l) => `<button data-s="${k}" class="${sort.k===k?'on':''}">${l}${sort.k===k?(sort.dir>0?' ↑':' ↓'):''}</button>`;
  qs('#tbl').innerHTML = `<div class="tr h"><div>${th('name','Device')}</div><div>${th('network','Network')}</div><div>${th('ip','IP address')}</div><div>${th('signal','Signal')}</div></div>` +
   (rows.length ? rows.map(d=>{ const B=bandOf(d), s=sigInfo(d.signal); return `<div class="tr" style="--c:${B.hex}">
     <button type="button" class="dn" data-dev="${esc(d.mac)}" title="Manage device"><span class="avatar">${icon(d.kind)}</span><span style="min-width:0"><b>${esc(d.name)}</b><small>${d.band==='wired'?'Ethernet':B.label}${d.reserved?' · fixed IP':''}${d.blocked?'<span class="badge">Blocked</span>':d.fresh?'<span class="badge">New</span>':d.schedule?`<span class="badge ${d.schedule.active?'':'sch'}">${d.schedule.active?'Off by schedule':'Scheduled'}</span>`:''}</small>${d.paused?`<em class="pz">Paused until ${clock(d.paused)}</em>`:''}</span></button>
     <div class="net"><i></i><span>${esc(d.network)}</span></div>
     <button class="ipc mono" data-copy="${esc(d.ip)}" title="Copy IP">${esc(d.ip)}${icon('copy')}</button>
     <div class="sig">${d.signal==null?'<span class="none">No signal</span>':`${bars(d.signal)}<span class="mono">${d.signal} dBm</span>`}<span class="rate mono" data-rate="${esc(d.mac)}"></span></div></div>`; }).join('')
    : `<div class="nores">No devices match “${esc(q)}”.</div>`);
  qs('#devCount').textContent = `Showing ${rows.length} of ${D.devices.length}`;
  const table = qs('#tbl'); table.setAttribute('role', 'table'); table.setAttribute('aria-label', 'Devices');
  table.querySelectorAll('.tr').forEach(row => {
    row.setAttribute('role', 'row');
    [...row.children].forEach(cell => cell.setAttribute('role', row.classList.contains('h') ? 'columnheader' : 'cell'));
  });
}
qs('#q').addEventListener('input', e => { q = e.target.value; renderDevices(); });
document.addEventListener('click', e => {
  const f = e.target.closest('[data-f]'); if (f){ filt = f.dataset.f; renderSeg(); renderDevices(); }
  const s = e.target.closest('[data-s]'); if (s){ const k = s.dataset.s; sort = {k, dir: sort.k===k ? -sort.dir : 1}; renderDevices(); }
  const c = e.target.closest('[data-copy]'); if (c){ navigator.clipboard ? navigator.clipboard.writeText(c.dataset.copy).then(()=>toast('Copied '+c.dataset.copy)).catch(()=>toast('Could not copy')) : toast('Copying needs HTTPS'); }
});

/* ───────── settings ───────── */
// A request is "id|verb|args", hex encoded so it survives the rc_service name.
let busy = false;
async function send(args, { seconds = 45, wait = 'Saving…' } = {}){
  if (busy){ toast('Still working on the last change'); return false; }
  busy = true; document.body.setAttribute('aria-busy', 'true');
  const id = Math.random().toString(16).slice(2, 8).padEnd(6, '0');
  const hex = [...new TextEncoder().encode([id, ...args].join('|'))].map(b => b.toString(16).padStart(2, '0')).join('');
  toast(wait, seconds*1000);
  runService('rtdc' + hex);
  const end = Date.now() + seconds*1000;
  let result = null;
  while (!result && Date.now() < end){
    await sleep(2000);
    try {
      const r = await (await fetch('/user/rtdash-result.htm', { cache: 'no-store', signal: AbortSignal.timeout(5000) })).json();
      if (r.id === id) result = r;
    } catch (error) { /* The connection drops while Wi-Fi or WAN restarts. */ }
  }
  if (result){
    toast(result.message, 5000);
    // The data file is rewritten right after the result.
    await sleep(4000);
    await loadData();
  } else toast('No answer from the router. Reload the page to check.', 6000);
  busy = false; document.body.removeAttribute('aria-busy');
  return !!(result && result.ok);
}

// Fields are only refilled when the router value changes, so typing is not overwritten.
const shown = {};
function changed(key, value){
  const text = JSON.stringify(value);
  if (shown[key] === text) return false;
  shown[key] = text; return true;
}
function renderSettings(){
  const S = D.settings;
  renderZlists();
  if (S.notify && changed('notify', S.notify)){
    qs('#ntfyUrl').value = S.notify.url;
    qs('#ntfyEvents').querySelectorAll('input').forEach(i => { i.checked = S.notify.events.split(',').includes(i.value); });
    qs('#ntfyOff').hidden = !S.notify.on; qs('#ntfyTest').hidden = !S.notify.on;
  }
  if (changed('dns', S.dns)){
    const preset = qs('#dnsPreset'), pair = `${S.dns.first},${S.dns.second}`;
    preset.value = S.dns.auto ? 'auto' : [...preset.options].some(o => o.value === pair) ? pair : 'custom';
    qs('#dns1').value = S.dns.first; qs('#dns2').value = S.dns.second;
    qs('#dnsDot').checked = !!S.dns.dot;
    dotState();
    qs('#dnsCustom').hidden = preset.value !== 'custom';
  }
  renderForwards();
  if (changed('zmode', S.zapretMode)) qs('#zMode').value = S.zapretMode;
  if (changed('cake', S.cake)) qs('#cake').value = S.cake.enabled ? S.cake.rate : 0;
  qs('#upnpState').textContent = S.upnp ? 'UPnP is on.' : 'UPnP is off.';
  qs('#upnpBtn').textContent = S.upnp ? 'Turn off' : 'Turn on';
  const box = qs('#blocked');
  box.hidden = !S.blocked.length;
  box.innerHTML = '<div class="eyebrow">Blocked from the internet</div>' + S.blocked.map(b =>
    `<div><span>${esc(b.name)}</span><button type="button" class="btn" data-unblock="${esc(b.mac)}">Unblock</button></div>`).join('');
}
function channelLabel(spec){
  if (spec === '0') return 'Automatic';
  const { channel, width } = parseChanspec(spec);
  return width ? `Channel ${channel} · ${width} MHz` : `Channel ${channel}`;
}
// Adds a channel picker to every band card; renderWifi rebuilds the cards.
function renderChannels(){
  const cards = qs('#bands').children;
  [...D.bands].reverse().forEach((band, i) => {
    const radio = D.settings.radios.find(r => r.radio === band.unit);
    if (!radio || !cards[i]) return;
    const current = channelDraft[radio.radio] ?? radio.selected;
    const options = [...new Set(['0', radio.selected, ...radio.options])];
    const form = document.createElement('form');
    form.className = 'chan frow';
    form.dataset.radio = radio.radio;
    form.innerHTML = `<label class="field"><span>Change channel</span><select class="in">${options.map(o =>
      `<option value="${esc(o)}" ${o === current ? 'selected' : ''}>${channelLabel(o)}</option>`).join('')}</select></label>
      <button class="btn" type="submit">Apply</button>`;
    cards[i].lastElementChild.appendChild(form);
  });
}
const channelDraft = {};
document.addEventListener('change', e => {
  const form = e.target.closest('form.chan');
  if (form) channelDraft[form.dataset.radio] = e.target.value;
  if (e.target.id === 'dnsPreset'){ qs('#dnsCustom').hidden = e.target.value !== 'custom'; dotState(); }
});
document.addEventListener('submit', async e => {
  const form = e.target;
  if (form.matches('form.chan')){
    e.preventDefault();
    const value = form.querySelector('select').value;
    if (!confirm(`Switch to ${channelLabel(value)}? All Wi-Fi devices disconnect for up to two minutes.`)) return;
    await send(['wifi', form.dataset.radio, value], { seconds: 180, wait: 'Restarting Wi-Fi…' });
    delete channelDraft[form.dataset.radio];
  }
  if (form.id === 'dnsForm'){
    e.preventDefault();
    const preset = qs('#dnsPreset').value;
    const pair = preset === 'auto' ? ['auto', ''] : preset === 'custom' ? [qs('#dns1').value.trim(), qs('#dns2').value.trim()] : preset.split(',');
    if (!confirm('Save DNS? The internet connection restarts for a few seconds.')) return;
    await send(['dns', ...pair, qs('#dnsDot').checked && !qs('#dnsDot').disabled ? '1' : '0'], { seconds: 90, wait: 'Restarting the internet connection…' });
  }
  if (form.id === 'zScope'){
    e.preventDefault();
    if (qs('#zMode').value === D.settings.zapretMode) return;
    if (!confirm('Change the scope? Zapret restarts for a few seconds.')) return;
    await send(['zmode', qs('#zMode').value], { seconds: 60, wait: 'Restarting Zapret…' });
  }
  if (form.id === 'notifyForm'){
    e.preventDefault();
    const events = [...qs('#ntfyEvents').querySelectorAll('input:checked')].map(i => i.value).join(',');
    await send(['notify', qs('#ntfyUrl').value.trim(), events || 'none', RT_LANG]);
  }
  if (form.id === 'cakeForm'){
    e.preventDefault();
    await send(['cake', String(Math.round(Number(qs('#cake').value)))]);
  }
  if (form.id === 'devForm'){
    e.preventDefault();
    const d = editing, name = qs('#dlgName').value.trim(), ip = qs('#dlgIp').value.trim();
    if (/[<>"\\|]/.test(name)){ alert('The name cannot contain < > " \\ or |'); return; }
    const days = [...qs('#schDays').querySelectorAll('input:checked')].map(c => c.value).join('');
    if (qs('#schOn').checked && (!days || !qs('#schStart').value || !qs('#schEnd').value)){ alert('Pick the times and at least one day'); return; }
    const schedule = qs('#schOn').checked ? { start: hhmm(qs('#schStart').value), end: hhmm(qs('#schEnd').value), days } : null;
    const was = d.schedule, wanted = was ? JSON.stringify({ start: was.start, end: was.end, days: was.days }) : null;
    const next = schedule ? JSON.stringify(schedule) : null;
    qs('#devDlg').close();
    let ok = true;
    if (name !== d.name) ok = await send(['name', d.mac.replaceAll(':', ''), name]);
    if (ok && ip !== d.reserved) ok = await send(['ip', d.mac.replaceAll(':', ''), ip]);
    if (ok && next !== wanted) ok = schedule
      ? await send(['sched', d.mac.replaceAll(':', ''), schedule.start, schedule.end, schedule.days])
      : await send(['unsched', d.mac.replaceAll(':', '')]);
  }
});

let editing = null;
const hhmm = value => value.replace(':', '');
const colon = value => value.slice(0, 2) + ':' + value.slice(2);
qs('#schOn').addEventListener('change', e => { qs('#schBox').hidden = !e.target.checked; });
function openDevice(mac){
  const d = D.devices.find(x => x.mac === mac);
  if (!d) return;
  editing = d;
  qs('#dlgTitle').textContent = d.name;
  qs('#dlgMeta').textContent = `${d.mac} · ${d.ip}`;
  qs('#dlgName').value = d.name;
  qs('#dlgIp').value = d.reserved;
  qs('#dlgIp').placeholder = D.settings.subnet + '…';
  qs('#dlgBlock').textContent = d.blocked ? 'Unblock internet' : 'Block internet';
  const sch = d.schedule;
  qs('#schOn').checked = !!sch; qs('#schBox').hidden = !sch;
  qs('#schStart').value = sch ? colon(sch.start) : '22:00';
  qs('#schEnd').value = sch ? colon(sch.end) : '07:00';
  qs('#schDays').querySelectorAll('input').forEach(c => { c.checked = sch ? sch.days.includes(c.value) : true; });
  qs('#dlgPause').hidden = d.blocked;
  qs('#pauseBtns').hidden = !!d.paused; qs('#pauseOff').hidden = !d.paused;
  qs('#pauseState').textContent = d.paused ? `Paused until ${clock(d.paused)}` : '';
  qs('#devDlg').showModal();
}
async function setBlock(mac, block){ await send(['block', mac.replaceAll(':', ''), block ? '1' : '0']); }
document.addEventListener('click', async e => {
  const dev = e.target.closest('[data-dev]'); if (dev) openDevice(dev.dataset.dev);
  const unblock = e.target.closest('[data-unblock]'); if (unblock) await setBlock(unblock.dataset.unblock, false);
});
qs('#dlgClose').addEventListener('click', () => qs('#devDlg').close());
qs('#dlgBlock').addEventListener('click', async () => {
  const d = editing;
  if (!d.blocked && !confirm(`Block internet for ${d.name}? If this is the device you are using now, it loses internet too (this page keeps working).`)) return;
  qs('#devDlg').close();
  await setBlock(d.mac, !d.blocked);
});
qs('#ntfyMake').addEventListener('click', () => {
  const bytes = crypto.getRandomValues(new Uint8Array(16));
  qs('#ntfyUrl').value = 'https://ntfy.sh/rt-' + [...bytes].map(b => b.toString(16).padStart(2, '0')).join('');
});
qs('#ntfyTest').addEventListener('click', () => send(['notifytest'], { seconds: 40, wait: 'Sending a test…' }));
qs('#ntfyOff').addEventListener('click', () => send(['notify', 'off']));
qs('#upnpBtn').addEventListener('click', () => send(['upnp', D.settings.upnp ? '0' : '1']));
qs('#fullBackup').addEventListener('click', () => send(['backup'], { seconds: 300, wait: 'Backing up, this can take a few minutes…' }));
qs('#reboot').addEventListener('click', async () => {
  if (!confirm('Restart the router? Internet and Wi-Fi are down for about two minutes.')) return;
  await send(['reboot'], { wait: 'Asking the router to restart…' });
});
qs('#logBtn').addEventListener('click', async () => {
  if (!await send(['log'], { wait: 'Reading the log…' })) return;
  const view = qs('#logView');
  view.textContent = await (await fetch('/user/rtdash-log.htm', { cache: 'no-store' })).text();
  view.hidden = false; view.scrollTop = view.scrollHeight;
});

/* ───────── pause, outages, guests, updates, problem report ───────── */
const clock = seconds => new Date(seconds * 1000).toLocaleTimeString(RT_LOCALE, { hour: '2-digit', minute: '2-digit' });
const span = seconds => {
  const m = Math.max(1, Math.round(seconds / 60));
  return m < 60 ? `${m} min` : `${Math.floor(m / 60)} h ${m % 60} min`;
};
qs('#devDlg').addEventListener('click', async e => {
  const b = e.target.closest('[data-pause]'); if (!b) return;
  const mac = editing.mac.replaceAll(':', '');
  qs('#devDlg').close();
  await send(['pause', mac, b.dataset.pause]);
});
const Z_EVENTS = {
  process: 'Zapret had stopped and was started again',
  rules: 'Firewall rules were missing and were put back',
  restarted: 'The test sites did not open, Zapret was restarted',
  failing: 'The test sites still do not open',
  recovered: 'The test sites open again',
};
function renderZapretHealth(){
  const health = D.zapret.health;
  qs('#zHealth').hidden = qs('#zStrat').hidden = !health;
  if (!health || !changed('zhealth', [health, D.zapret.method])) return;
  const last = health.last;
  qs('#zState').textContent = !last ? 'Not tested yet.'
    : ({ ok: 'The test sites open.', failing: 'The test sites do not open.', offline: 'The internet is unreachable.' }[last.state] || 'Not tested yet.');
  qs('#zSites').innerHTML = health.sites.map(name => {
    const r = last && last.sites.find(x => x.d === name);
    return `<div class="zsite"><span class="mono">${esc(name)}</span><span class="sact">${r ? `<span class="${r.ok ? 'ok' : 'bad'}">${r.ok ? `${r.ms} ms` : 'No answer'}</span>` : ''}<button type="button" class="btn" data-zsite="${esc(name)}">Remove</button></span></div>`;
  }).join('');
  qs('#zEvents').innerHTML = [...health.events].reverse().map(e => {
    const label = e.what.startsWith('strategy-') ? 'The strategy was changed' : Z_EVENTS[e.what] || e.what;
    return `<li><span>${esc(label)}</span><span class="mono">${fmtDate(new Date(e.t * 1000).toISOString())}</span></li>`;
  }).join('');
  if ([...qs('#zStratSel').options].some(o => o.value === D.zapret.method)) qs('#zStratSel').value = D.zapret.method;
}
qs('#zTest').addEventListener('click', () => send(['ztest'], { seconds: 90, wait: 'Testing the sites…' }));
qs('#zSiteForm').addEventListener('submit', async e => {
  e.preventDefault();
  const value = qs('#zSite').value.trim().toLowerCase().replace(/^https?:\/\//, '').replace(/\/.*$/, '');
  if (value && await send(['zsite', 'add', value])) qs('#zSite').value = '';
});
document.addEventListener('click', async e => {
  const b = e.target.closest('[data-zsite]'); if (b) await send(['zsite', 'del', b.dataset.zsite]);
});
qs('#zStrat').addEventListener('submit', async e => {
  e.preventDefault();
  if (!confirm('Try this strategy? Zapret restarts. If the test sites do not open, the old strategy comes back.')) return;
  await send(['zstrat', qs('#zStratSel').value], { seconds: 150, wait: 'Trying the strategy…' });
});
// Encryption needs a resolver with a known TLS name.
function dotState(){
  const preset = qs('#dnsPreset').value, box = qs('#dnsDot');
  qs('#dnsDotRow').hidden = D.settings.dns.canDot === false;
  box.disabled = preset === 'auto' || preset === 'custom';
  if (box.disabled) box.checked = false;
}
function renderExtras(){
  renderZapretHealth();
  const outages = D.settings.outages || [], now = Date.now() / 1000;
  const recent = outages.filter(o => now - o.s < 30 * 86400);
  if (changed('outages', [outages, Math.floor(now / 60)])){
    qs('#outSum').textContent = recent.length
      ? `${recent.length} outage${recent.length === 1 ? '' : 's'} in 30 days`
      : 'No outage has been recorded.';
    qs('#outList').innerHTML = [...outages].reverse().map(o =>
      `<li><span>${fmtDate(new Date(o.s * 1000).toISOString())}</span><span class="dur mono">${o.e ? span(o.e - o.s) : 'ongoing'}</span></li>`).join('');
  }
  const guests = D.settings.guests;
  qs('#guestCard').hidden = !guests;
  if (guests && changed('guests', guests)){
    qs('#guestList').innerHTML = guests.list.length
      ? guests.list.map(g => `<div class="guest"><span><b>${esc(g.ssid)}</b> <span class="hint">${g.on ? 'On' : 'Off'}</span></span><span class="sact">${g.on ? `<button type="button" class="btn" data-gqr="${esc(g.id)}">QR code</button>` : ''}<button type="button" class="btn" data-guest="${esc(g.id)}">${g.on ? 'Turn off' : 'Turn on'}</button></span></div>`).join('')
      : `<p class="hint">No guest network yet. Create one in the router's own settings, then turn it on and off here.</p><div class="sact"><a class="btn" href="/${esc(guests.page)}" target="_top">Create a guest network</a></div>`;
  }
  const app = D.app;
  qs('#updState').textContent = app.update ? `Version ${app.latest} is available` : `Version ${app.version}`;
  qs('#updRun').hidden = qs('#updChip').hidden = !app.update;
  qs('#updAuto').checked = app.auto;
}
document.addEventListener('click', async e => {
  const b = e.target.closest('[data-guest]'); if (!b) return;
  const g = D.settings.guests.list.find(x => x.id === b.dataset.guest);
  if (!g || !confirm(`Turn the guest network “${g.ssid}” ${g.on ? 'off' : 'on'}? Wi-Fi restarts, so wireless devices drop for a moment.`)) return;
  await send(['guest', g.id, g.on ? '0' : '1'], { seconds: 90, wait: 'Changing the guest network…' });
});
qs('#updCheck').addEventListener('click', () => send(['updatecheck'], { seconds: 40, wait: 'Checking…' }));
qs('#updAuto').addEventListener('change', e => send(['updateauto', e.target.checked ? '1' : '0']));
qs('#updRun').addEventListener('click', async () => {
  if (!confirm(`Update the dashboard to ${D.app.latest}? It takes about a minute.`)) return;
  if (await send(['update'], { seconds: 180, wait: 'Updating the dashboard…' })) location.reload();
});
qs('#diagBtn').addEventListener('click', async () => {
  if (!await send(['diag'], { wait: 'Collecting…' })) return;
  try { qs('#diagView').textContent = await (await fetch('/user/rtdash-diag.htm', { cache: 'no-store', signal: AbortSignal.timeout(5000) })).text(); }
  catch (error) { toast('The report could not be read. Try again.'); return; }
  qs('#diagBox').hidden = false;
});
qs('#diagCopy').addEventListener('click', async () => {
  const view = qs('#diagView');
  // The clipboard API needs HTTPS, so fall back to selecting the text.
  try { await navigator.clipboard.writeText('```\n' + view.textContent + '```'); toast('Report copied'); }
  catch (error) { getSelection().selectAllChildren(view); toast('Press Ctrl+C or Cmd+C to copy'); }
});

/* ───────── new device alert ───────── */
function renderAlert(){
  const fresh = D.devices.filter(d => d.fresh && !d.blocked), bar = qs('#newBar');
  bar.hidden = !fresh.length;
  if (!fresh.length) return;
  const d = fresh[0], where = d.band === 'wired' ? 'Ethernet' : bandOf(d).label;
  bar.innerHTML = `<span><b>New device</b> · ${esc(d.name)} · ${esc(d.ip)} · ${esc(where)}${fresh.length > 1 ? ` (+${fresh.length - 1} more)` : ''}</span>
    <span class="sact"><button type="button" class="btn" data-trust="${esc(d.mac)}">It's mine</button><button type="button" class="btn danger" data-newblock="${esc(d.mac)}">Block it</button></span>`;
}
document.addEventListener('click', async e => {
  const trust = e.target.closest('[data-trust]'); if (trust) await send(['trust', trust.dataset.trust.replaceAll(':', '')]);
  const block = e.target.closest('[data-newblock]');
  if (block && confirm('Block this device from the internet?')) await setBlock(block.dataset.newblock, true);
});

/* ───────── Zapret site lists ───────── */
function renderZlists(){
  const lists = D.settings.zlists || { user: [], exclude: [] };
  if (!changed('zlists', lists)) return;
  const paint = (id, kind) => {
    const names = lists[kind];
    qs(id).innerHTML = names.length ? names.map(n => `<span class="tag">${esc(n)}<button type="button" data-zldel="${kind}|${esc(n)}" aria-label="Remove ${esc(n)}">×</button></span>`).join('') : '<span class="none">The list is empty.</span>';
  };
  paint('#zlUser', 'user'); paint('#zlExclude', 'exclude');
}
document.addEventListener('submit', async e => {
  const form = e.target.closest('form[data-zl]'); if (!form) return;
  e.preventDefault();
  const input = form.querySelector('input'), value = input.value.trim().toLowerCase().replace(/^https?:\/\//, '').replace(/\/.*$/, '');
  if (!value) return;
  if (await send(['zlist', form.dataset.zl, 'add', value], { seconds: 60, wait: 'Updating the list…' })) input.value = '';
});
document.addEventListener('click', async e => {
  const del = e.target.closest('[data-zldel]'); if (!del) return;
  const [kind, name] = del.dataset.zldel.split('|');
  if (confirm(`Remove ${name} from the list?`)) await send(['zlist', kind, 'del', name], { seconds: 60, wait: 'Updating the list…' });
});

/* ───────── Wi-Fi QR code ───────── */
let qrPassword = '';
function clearQr(){
  qrPassword = ''; qs('#qrPw').textContent = ''; qs('#qrReveal').textContent = 'Show';
  const c = qs('#qrCanvas'); c.width = c.height = 1;
}
document.addEventListener('click', async e => {
  const b = e.target.closest('[data-qr],[data-gqr]'); if (!b) return;
  const request = b.dataset.gqr ? ['guestqr', b.dataset.gqr] : ['wifiqr', b.dataset.qr];
  if (!await send(request, { seconds: 40, wait: 'Reading Wi-Fi details…' })) return;
  let info;
  try { info = await (await fetch('/user/rtdash-wifi.htm', { cache: 'no-store', signal: AbortSignal.timeout(5000) })).json(); }
  catch (error) { toast('The details expired. Try again.'); return; }
  qrcode.stringToBytes = qrcode.stringToBytesFuncs['UTF-8'];
  const code = qrcode(0, 'M'); code.addData(info.qr); code.make();
  const n = code.getModuleCount(), cell = 8, pad = 4 * cell, canvas = qs('#qrCanvas');
  canvas.width = canvas.height = n * cell + 2 * pad;
  const c = canvas.getContext('2d'); c.fillStyle = '#fff'; c.fillRect(0, 0, canvas.width, canvas.height); c.fillStyle = '#000';
  for (let y = 0; y < n; y++) for (let x = 0; x < n; x++) if (code.isDark(y, x)) c.fillRect(pad + x * cell, pad + y * cell, cell, cell);
  qs('#qrSsid').textContent = info.ssid;
  qrPassword = info.password; qs('#qrPw').textContent = '••••••••••';
  qs('#qrDlg').showModal();
});
qs('#qrReveal').addEventListener('click', () => {
  const hidden = qs('#qrReveal').textContent === 'Show';
  qs('#qrPw').textContent = hidden ? (qrPassword || 'No password') : '••••••••••';
  qs('#qrReveal').textContent = hidden ? 'Hide' : 'Show';
});
qs('#qrClose').addEventListener('click', () => qs('#qrDlg').close());
qs('#qrDlg').addEventListener('close', clearQr);

/* ───────── devices that are not connected ───────── */
const ago = seconds => {
  const m = Math.floor(seconds / 60);
  return m < 2 ? 'just now' : m < 60 ? `${m} min ago` : m < 1440 ? `${Math.floor(m / 60)} h ago` : `${Math.floor(m / 1440)} d ago`;
};
function renderOffline(){
  const list = D.settings.offline, box = qs('#offline');
  box.hidden = !list.length;
  box.innerHTML = '<div class="eyebrow">Not connected</div>' + list.map(o =>
    `<div class="offrow"><span><b>${esc(o.name)}</b><small>Last seen ${esc(ago(Date.now() / 1000 - o.last))} · ${esc(o.network)} · ${esc(o.ip)}</small></span>
     <span class="sact">${D.caps.wake ? `<button type="button" class="btn" data-wake="${esc(o.mac)}">Wake up</button>` : ''}<button type="button" class="btn" data-forget="${esc(o.mac)}">Forget</button></span></div>`).join('');
}
document.addEventListener('click', async e => {
  const wake = e.target.closest('[data-wake]'); if (wake) await send(['wake', wake.dataset.wake.replaceAll(':', '')]);
  const forget = e.target.closest('[data-forget]');
  if (forget && confirm('Remove this device from the list?')) await send(['forget', forget.dataset.forget.replaceAll(':', '')]);
});

/* ───────── data usage ───────── */
let USAGE = null, usageRange = 'day';
const bytes = n => n >= 1e9 ? (n / 1e9).toFixed(1) + ' GB' : n >= 1e6 ? Math.round(n / 1e6) + ' MB' : Math.round(n / 1e3) + ' kB';
function renderUsage(){
  const list = qs('#usageList');
  if (!USAGE){ list.innerHTML = '<div class="nodata">No data yet. The router counts usage once a minute.</div>'; return; }
  const nameOf = mac => (D.devices.find(d => d.mac === mac) || D.settings.offline.find(d => d.mac === mac) || { name: mac }).name;
  const rows = USAGE.rows.map(r => ({ mac: r.mac, down: r[usageRange][0], up: r[usageRange][1] })).filter(r => r.down + r.up > 0).sort((a, b) => (b.down + b.up) - (a.down + a.up));
  const top = Math.max(1, ...rows.map(r => r.down + r.up));
  list.innerHTML = rows.length ? rows.map(r => `<div class="urow"><span>${esc(nameOf(r.mac))}</span>
    <span class="bar2"><i style="width:${100 * r.down / top}%;background:var(--b5)"></i><i style="width:${100 * r.up / top}%;background:#ff7ab6"></i></span>
    <span class="tot mono">↓ ${bytes(r.down)} · ↑ ${bytes(r.up)}</span></div>`).join('') : '<div class="nodata">Nothing recorded for this period yet.</div>';
}
document.addEventListener('click', e => {
  const u = e.target.closest('[data-u]'); if (!u) return;
  usageRange = u.dataset.u;
  qs('#usageRange').querySelectorAll('button').forEach(b => b.classList.toggle('on', b === u));
  renderUsage();
});

/* ───────── history charts ───────── */
let LONG = null, histRange = 'day', histAt = 0;
const SERIES = {
  hTraffic: { unit: 'Mbps', lines: [['down', '#5cc8ff'], ['up', '#ff7ab6']] },
  hPing:    { unit: 'ms',   lines: [['ping', '#7be0b0']] },
  hLoad:    { unit: '%',    lines: [['cpu', '#ffb454'], ['mem', '#b497ff']], max: 100 },
};
const niceMax = v => { if (v <= 0) return 1; const p = 10 ** Math.floor(Math.log10(v)), f = v / p; return (f <= 1 ? 1 : f <= 2 ? 2 : f <= 5 ? 5 : 10) * p; };
function plot(canvas, hover){
  const cfg = SERIES[canvas.id], range = LONG && LONG[histRange];
  const ratio = devicePixelRatio || 1, w = canvas.clientWidth, h = canvas.clientHeight;
  if (!w || !h) return;
  canvas.width = w * ratio; canvas.height = h * ratio;
  const c = canvas.getContext('2d'); c.scale(ratio, ratio); c.clearRect(0, 0, w, h);
  const tip = canvas.nextElementSibling;
  if (!range){ tip.hidden = true; return; }
  const n = range.down.length, left = 38, bottom = 18, top = 8, pw = w - left - 6, ph = h - top - bottom;
  const all = cfg.lines.flatMap(([k]) => range[k]).filter(v => v != null);
  const max = cfg.max || niceMax(Math.max(0, ...all));
  c.font = '10px ui-monospace, Menlo, monospace'; c.textBaseline = 'middle';
  [0, .5, 1].forEach(f => {
    const y = top + ph * (1 - f);
    c.strokeStyle = `rgba(${inkW()},.07)`; c.beginPath(); c.moveTo(left, y); c.lineTo(w - 6, y); c.stroke();
    c.fillStyle = '#586272'; c.textAlign = 'right'; c.fillText(`${+(max * f).toFixed(1)}`, left - 6, y);
  });
  c.textAlign = 'left'; c.fillText(rtTr(histRange === 'day' ? '-24 h' : '-7 d'), left, h - 6);
  c.textAlign = 'right'; c.fillText(rtTr('now'), w - 6, h - 6);
  const x = i => left + pw * (i + .5) / n, y = v => top + ph * (1 - Math.min(v, max) / max);
  cfg.lines.forEach(([key, color]) => {
    const data = range[key];
    c.strokeStyle = lineColor(color); c.lineWidth = 1.6; c.lineJoin = 'round'; c.beginPath();
    let pen = false;
    data.forEach((v, i) => { if (v == null){ pen = false; return; } pen ? c.lineTo(x(i), y(v)) : c.moveTo(x(i), y(v)); pen = true; });
    c.stroke();
  });
  if (hover == null){ tip.hidden = true; return; }
  const i = Math.max(0, Math.min(n - 1, hover));
  c.strokeStyle = `rgba(${inkW()},.3)`; c.beginPath(); c.moveTo(x(i), top); c.lineTo(x(i), top + ph); c.stroke();
  const when = new Date((LONG.t - range.step * (n - i - .5)) * 1000);
  const label = histRange === 'day' ? when.toLocaleTimeString(RT_LOCALE, { hour: '2-digit', minute: '2-digit' }) : when.toLocaleString(RT_LOCALE, { weekday: 'short', hour: '2-digit', minute: '2-digit' });
  tip.innerHTML = `${label}<br>` + cfg.lines.map(([k, col]) => `<span style="color:${lineColor(col)}">${range[k][i] == null ? '–' : range[k][i]} ${cfg.unit}</span>`).join(' · ');
  tip.hidden = false; tip.style.left = Math.min(w - tip.offsetWidth - 4, Math.max(4, x(i) - tip.offsetWidth / 2)) + 'px';
}
const plots = () => Object.keys(SERIES).forEach(id => plot(qs('#' + id)));
const LINE_LIGHT = { '#5cc8ff': '#0b78b8', '#ff7ab6': '#d6336c', '#7be0b0': '#12875a', '#ffb454': '#c46a00', '#b497ff': '#6a45e0' };
const lineColor = color => isLight() ? LINE_LIGHT[color] || color : color;
Object.keys(SERIES).forEach(id => {
  const canvas = qs('#' + id);
  canvas.addEventListener('pointermove', e => {
    const r = canvas.getBoundingClientRect(), n = LONG ? LONG[histRange].down.length : 1;
    plot(canvas, Math.round(((e.clientX - r.left - 38) / (r.width - 44)) * n - .5));
  });
  canvas.addEventListener('pointerleave', () => plot(canvas));
});
addEventListener('resize', () => { if (cur === 'history') plots(); });
document.addEventListener('click', e => {
  const r = e.target.closest('[data-r]'); if (!r) return;
  histRange = r.dataset.r;
  qs('#histRange').querySelectorAll('button').forEach(b => b.classList.toggle('on', b === r));
  plots();
});
async function loadHistory(){
  if (cur !== 'history' || document.hidden || Date.now() - histAt < 55000) return;
  histAt = Date.now();
  try {
    const text = await (await fetch('/user/rtdash-history.htm', { cache: 'no-store', signal: AbortSignal.timeout(6000) })).text();
    if (!text.includes('Main_Login.asp')) LONG = JSON.parse(text);
  } catch (error) { LONG = null; }
  try {
    const text = await (await fetch('/user/rtdash-usage.htm', { cache: 'no-store', signal: AbortSignal.timeout(6000) })).text();
    USAGE = text.includes('Main_Login.asp') ? null : JSON.parse(text);
  } catch (error) { USAGE = null; }
  renderUsage();
  qs('#histSub').textContent = LONG ? 'Traffic, ping and load, sampled every minute.' : 'No history yet. The router records one sample a minute, so check back in a few minutes.';
  plots();
}
addEventListener('hashchange', () => { histAt = 0; setTimeout(() => { loadHistory(); }, 60); });
setInterval(loadHistory, 60000);

/* ───────── speed test (runs in this browser) ───────── */
const CF = 'https://speed.cloudflare.com';
async function measurePing(){
  let best = Infinity;
  for (let i = 0; i < 6; i++){
    const t = performance.now();
    await fetch(`${CF}/__down?bytes=0&r=${Math.random()}`, { cache: 'no-store' });
    best = Math.min(best, performance.now() - t);
  }
  return best;
}
async function measureDown(ms){
  const stop = new AbortController(), begin = performance.now(), warm = 1000;
  let counted = 0, from = null;
  const worker = async () => {
    try {
      while (performance.now() - begin < ms){
        const reader = (await fetch(`${CF}/__down?bytes=25000000&r=${Math.random()}`, { cache: 'no-store', signal: stop.signal })).body.getReader();
        for (;;){
          const { done, value } = await reader.read();
          if (done) break;
          const now = performance.now();
          if (now - begin >= warm){ from ??= now; counted += value.length; }
          if (now - begin >= ms){ stop.abort(); return; }
        }
      }
    } catch (error) { if (error.name !== 'AbortError') throw error; }
  };
  await Promise.all([1, 2, 3, 4].map(worker));
  return from ? counted * 8 / ((performance.now() - from) / 1000) / 1e6 : 0;
}
function measureUp(ms){
  const blob = new Blob([new Uint8Array(4000000)]), begin = performance.now(), warm = 1000;
  let counted = 0, from = null;
  const worker = () => new Promise(resolve => {
    const next = () => {
      if (performance.now() - begin >= ms) return resolve();
      const x = new XMLHttpRequest(); let last = 0;
      x.open('POST', `${CF}/__up`);
      x.upload.onprogress = e => {
        const now = performance.now();
        if (now - begin >= warm){ from ??= now; counted += e.loaded - last; }
        last = e.loaded;
        if (now - begin >= ms) x.abort();
      };
      x.onloadend = next;
      x.send(blob);
    };
    next();
  });
  return Promise.all([1, 2, 3]).then(list => Promise.all(list.map(worker))).then(() => from ? counted * 8 / ((performance.now() - from) / 1000) / 1e6 : 0);
}
let testing = false;
qs('#speedRun').addEventListener('click', async () => {
  if (testing || busy) return;
  testing = true; qs('#speedRun').disabled = true;
  const show = (down, up, ping) => { qs('#speedNow').innerHTML =
    `<div><small>Download</small><b class="mono">${down ?? '–'}<span>Mbps</span></b></div><div><small>Upload</small><b class="mono">${up ?? '–'}<span>Mbps</span></b></div><div><small>Ping</small><b class="mono">${ping ?? '–'}<span>ms</span></b></div>`; };
  const hint = qs('#speedHint'), original = hint.textContent;
  try {
    hint.textContent = 'Measuring ping…'; show();
    const ping = Math.round(await measurePing()); show(null, null, ping);
    hint.textContent = 'Measuring download…';
    const down = (await measureDown(8000)).toFixed(1); show(down, null, ping);
    hint.textContent = 'Measuring upload…';
    const up = (await measureUp(6000)).toFixed(1); show(down, up, ping);
    hint.textContent = original;
    await send(['speed', down, up, String(ping)]);
  } catch (error) {
    hint.textContent = 'The test could not reach the speed test servers. Check your connection and try again.';
  }
  testing = false; qs('#speedRun').disabled = false;
});
function renderSpeed(){
  const list = D.settings.speedtests;
  qs('#speedHist').innerHTML = [...list].reverse().map(t => `<div><span>${new Date(t.t * 1000).toLocaleString(RT_LOCALE, { month: 'short', day: 'numeric', hour: '2-digit', minute: '2-digit' })}</span><span class="mono">↓ ${t.down} · ↑ ${t.up} Mbps · ${t.ping} ms</span></div>`).join('');
  if (!testing && !qs('#speedNow').children.length && list.length){
    const t = list[list.length - 1];
    qs('#speedNow').innerHTML = `<div><small>Download</small><b class="mono">${t.down}<span>Mbps</span></b></div><div><small>Upload</small><b class="mono">${t.up}<span>Mbps</span></b></div><div><small>Ping</small><b class="mono">${t.ping}<span>ms</span></b></div>`;
  }
}

/* ───────── port forwarding ───────── */
function renderForwards(){
  const S = D.settings;
  qs('#fwList').innerHTML = S.forwards.length ? S.forwards.map((f, i) => {
    const who = D.devices.find(d => d.ip === f.ip);
    return `<div class="fwrow"><span><b>${esc(f.name)}</b> · ${esc(f.proto === 'BOTH' ? 'TCP+UDP' : f.proto)} ${esc(f.ext)} → ${esc(who ? who.name : f.ip)} <span class="mono">${esc(f.ip)}:${esc(f.port)}</span></span><button type="button" class="btn danger" data-fwdel="${i + 1}">Remove</button></div>`;
  }).join('') : '<p class="hint">No ports are forwarded.</p>';
  if (changed('fwdev', D.devices.map(d => d.ip + d.name))) qs('#fwIp').innerHTML = [...D.devices].filter(d => d.ip).sort((a, b) => a.name.localeCompare(b.name)).map(d => `<option value="${esc(d.ip)}">${esc(d.name)} · ${esc(d.ip)}</option>`).join('');
}
document.addEventListener('click', async e => {
  const del = e.target.closest('[data-fwdel]');
  if (del && confirm('Remove this port forwarding rule?')) await send(['fwdel', del.dataset.fwdel], { seconds: 60, wait: 'Updating the firewall…' });
});
document.addEventListener('submit', async e => {
  if (e.target.id !== 'fwForm') return;
  e.preventDefault();
  const ext = qs('#fwExt').value.trim(), port = qs('#fwPort').value.trim() || ext, ip = qs('#fwIp').value;
  if (!confirm(`Open port ${ext} to the whole internet and send it to ${ip}?`)) return;
  const ok = await send(['fwadd', qs('#fwName').value.trim(), ext, ip, port, qs('#fwProto').value], { seconds: 60, wait: 'Updating the firewall…' });
  if (ok) e.target.reset();
});

/* ───────── per-device speed (Wi-Fi clients) ───────── */
let RATES = {}, ratesTime = null, ratesStale = 0;
const speed = kbps => kbps >= 1000 ? (kbps/1000).toFixed(1) + ' M' : Math.round(kbps) + ' k';
function paintRates(){
  map3?.setRates(RATES);
  document.querySelectorAll('[data-rate]').forEach(el => {
    const r = RATES[el.dataset.rate];
    el.textContent = r ? `↓${speed(r[0])}  ↑${speed(r[1])}` : el.tagName === 'DD' ? '–' : '';
  });
}
const watching = () => !document.hidden && (cur === 'overview' || cur === 'devices');
async function pollRates(){
  if (watching()){
    try {
      const text = await (await fetch('/user/rtdash-rates.htm', { cache: 'no-store', signal: AbortSignal.timeout(4000) })).text();
      if (!text.includes('Main_Login.asp')){
        const data = JSON.parse(text);
        ratesStale = data.t === ratesTime ? ratesStale + 1 : 0;
        ratesTime = data.t;
        RATES = ratesStale > 5 ? {} : data.kbps;
        paintRates();
      }
    } catch (error) { /* The next poll tries again. */ }
  }
  setTimeout(pollRates, 2000);
}
// The router samples only while it keeps receiving this heartbeat.
function heartbeat(){ if (watching() && !busy && !zBusy && !bkBusy) runService('rtdashrates'); }
setInterval(heartbeat, 15000);
setTimeout(heartbeat, 3000);
pollRates();

/* ───────── theme ───────── */
function paintTheme(){
  qs('#themeBtn').innerHTML = icon(isLight() ? 'sun' : 'moon');
  mapKey = ''; if (D.updatedAt) render(); plots();
}
qs('#themeBtn').addEventListener('click', () => {
  const next = isLight() ? 'dark' : 'light';
  document.documentElement.dataset.theme = next;
  try { localStorage.setItem('rtdash_theme', next); } catch (error) { /* private mode */ }
  paintTheme();
});
qs('#themeBtn').innerHTML = icon(isLight() ? 'sun' : 'moon');

/* ───────── toggle groups report which button is on ───────── */
const syncPressed = root => root.querySelectorAll('.seg button').forEach(b => b.setAttribute('aria-pressed', b.classList.contains('on')));
syncPressed(document);
new MutationObserver(() => syncPressed(document)).observe(document.querySelector('main'), { subtree: true, childList: true, attributes: true, attributeFilter: ['class'] });
[['chart', 'Live download and upload speed, last 60 seconds'], ['hTraffic', 'Internet traffic history'], ['hPing', 'Ping history'], ['hLoad', 'CPU and memory history']]
  .forEach(([id, label]) => { const c = document.getElementById(id); if (c){ c.setAttribute('role', 'img'); c.setAttribute('aria-label', label); } });

/* ───────── Classic view ───────── */
function renderClassic(){
  qs('#classicBtn').href = D.classic.url;
  qs('#shortcuts').innerHTML = D.classic.shortcuts.map(s=>`<a class="sc" href="${esc(s.url)}" target="_blank" rel="noopener">${icon(s.icon)}<b>${esc(s.title)}${icon('ext')}</b><small>${esc(s.sub)}</small></a>`).join('');
}

/* ───────── loop ───────── */
let lastClock = 0;
const reduce = matchMedia('(prefers-reduced-motion: reduce)').matches;
function frame(t){
  if (cur==='overview' && !document.hidden){
    if (!reduce && sweepG){ sweepA = (t*0.022)%360; sweepG.setAttribute('transform',`rotate(${sweepA.toFixed(1)})`); layoutNodes(t); }
    drawChart(t);
  }
  if (t-lastClock>500){ lastClock=t; qs('#upd').textContent = D.updatedAt ? fmtTime(new Date(D.updatedAt)) : '–'; }
  requestAnimationFrame(frame);
}

buildNav();
go(); sizeChart();
new ResizeObserver(()=>{sizeChart();}).observe(qs('.thru'));
addEventListener('resize', ()=>{sizeChart();sizePills();});
requestAnimationFrame(frame);

let lastGenerated = 0, mapKey = '';

function kindOf(name){
  const n = name.toLowerCase();
  if (/iphone|android|phone|galaxy|pixel/.test(n)) return 'phone';
  if (/mac|laptop|book|desktop|\bpc\b/.test(n)) return 'laptop';
  if (/dreame|roborock|vacuum|robot/.test(n)) return 'robot';
  if (/l5\d\d|bulb|light|lamp/.test(n)) return 'bulb';
  if (/p1\d\d|plug/.test(n)) return 'plug';
  if (/tv|qled|oled|chromecast/.test(n)) return 'tv';
  return 'chip';
}
function uptimeText(seconds){
  const d = Math.floor(seconds/86400), h = Math.floor(seconds%86400/3600), m = Math.floor(seconds%3600/60);
  return d ? `${d}d ${h}h` : `${h}h ${m}m`;
}
// chanspec examples: "6", "6l", "48/80", "6g5/160"
function parseChanspec(spec){
  const [channel, width] = String(spec).replace(/^6g/, '').split('/');
  return { channel: parseInt(channel, 10) || 0, width: parseInt(width, 10) || null };
}
function apply(data){
  const bandIds = data.wifi.map(w => ({ ...w, id: w.id || w.band.replace(' GHz', '') }));
  D.caps = { ...CAPS_ALL, ...(data.caps || {}) };
  D.sys = data.system || { temp: { cpu: null, radios: [] }, firmware: { available: false, latest: '', current: '', checks: false }, vpn: [] };
  D.model = data.model;
  D.updatedAt = data.generated * 1000;
  D.status = {
    online: data.online,
    wan: data.wan === 'pppoe' ? 'PPPoE' : data.wan.toUpperCase(),
    uptime: uptimeText(data.uptime),
    headline: data.online ? 'Your network is running.' : 'Your internet is down.',
  };
  D.system = { cpu: data.cpu, memory: data.memory, pingMs: data.ping };
  D.bands = bandIds.map(w => ({ id: w.id, unit: w.unit, label: w.band, ssid: w.ssid, ...parseChanspec(w.chanspec) }));
  placeRings();
  D.devices = data.devices.map(d => ({
    mac: d.mac, reserved: d.reserved, blocked: d.blocked, fresh: d.new, schedule: d.schedule, paused: d.paused, name: d.name, network: d.network, ip: d.ip, signal: d.rssi, kind: kindOf(d.name),
    band: d.band || (d.rssi === null && d.network === 'Wired / other' ? 'wired'
      : (bandIds.find(w => w.ssid === d.network) || { id: 'wired' }).id),
  })).sort((a, b) => a.name.localeCompare(b.name));
  D.zapret = {
    running: data.zapret.running,
    health: data.zapret.health,
    scope: { none: 'all sites', hostlist: 'listed sites', autohostlist: 'learned sites' }[data.settings.zapretMode] || data.zapret.mode,
    method: data.zapret.strategy || '–',
    engine: data.zapret.version ? 'nfqws ' + data.zapret.version : '–',
  };
  D.backup.last = data.backup.latest ? new Date(data.backup.latest * 1000).toISOString() : null;
  D.backup.copies = data.backup.count;
  D.backup.schedule = data.backup.at ? 'Daily at ' + data.backup.at : 'No schedule';
  D.backup.location = D.caps.usb ? 'USB' : 'router';
  D.settings = data.settings;
  D.app = data.app || { version: '', latest: '', update: false, auto: true };
  applyCaps();
}
// The map is rebuilt only when devices or networks change, so it does not jump on every refresh.
function render(){
  renderHeader(); renderStatus(); renderVitals(); renderZapret(); renderBackup(); renderWifi(); renderSeg(); renderDevices(); renderLegend(); renderSettings(); renderChannels(); renderAlert(); renderSpeed(); renderOffline(); renderExtras(); paintRates();
  const key = JSON.stringify([D.model, D.bands, D.devices.map(d => [d.name, d.ip, d.band])]);
  if (key !== mapKey){
    mapKey = key;
    const selected = sel && sel.d.ip;
    buildMap();
    map3?.update(map3Data());
    sel = null;
    select(nodes.find(n => n.d.ip === selected) || null);
  } else {
    nodes.forEach(n => {
      n.d = D.devices.find(d => d.ip === n.d.ip && d.name === n.d.name) || n.d;
      n.g.querySelector('.sg').textContent = signalText(n.d);
    });
    map3?.refresh(map3Items());
    renderInspect();
  }
}
function notice(message){ const el = qs('#notice'); el.textContent = message; el.hidden = !message; }
async function loadData(){
  try {
    const response = await fetch('/user/rtdash-data.htm', { cache: 'no-store', signal: AbortSignal.timeout(8000) });
    const text = await response.text();
    // An expired session returns the login page instead of JSON.
    if (text.includes('Main_Login.asp')) { notice('Your session has ended. Reload the page and sign in again.'); return null; }
    var data = JSON.parse(text);
  } catch (error) {
    notice('Cannot read data from the router. Retrying.');
    return null;
  }
  try {
    apply(data);
    lastGenerated = data.generated;
    const first = document.body.classList.contains('loading');
    document.body.classList.remove('loading');
    render();
    if (first){ renderClassic(); go(); initMapMode(); }
    // The router refreshes every five minutes at the latest.
    notice(Date.now() / 1000 - data.generated > 600 ? 'The router has not updated its data for a while.' : '');
    return data;
  } catch (error) {
    console.error(error);
    notice('The page could not draw this router\'s data. Reload, and report this if it continues.');
    return null;
  }
}
// The router rewrites the data file a few seconds after it gets the request.
async function refresh(){
  runService('rtdashrefresh');
  await sleep(5000);
  await loadData();
}

// Same request as the stock traffic monitor: the response is a script that
// assigns a global `netdev` with byte counters per interface.
function readCounters(){
  return new Promise((resolve, reject) => {
    window.netdev = undefined;
    jQuery.ajax({ url: '/update.cgi', data: { output: 'netdev' }, dataType: 'script', timeout: 8000 })
      .done(() => {
        const dev = window.netdev;
        if (!dev) return reject(new Error('No traffic data'));
        const links = dev.INTERNET ? [dev.INTERNET] : Object.keys(dev).filter(k => /^(WIRED|WIRELESS)/.test(k)).map(k => dev[k]);
        resolve({ rx: links.reduce((n, l) => n + Number(l.rx), 0), tx: links.reduce((n, l) => n + Number(l.tx), 0) });
      })
      .fail(() => reject(new Error('Traffic request failed')));
  });
}
let counters = null;
async function pollTraffic(){
  const started = performance.now();
  if (!document.hidden){
    try {
      const now = { ...await readCounters(), t: performance.now() };
      if (counters && now.rx >= counters.rx && now.tx >= counters.tx){
        const seconds = (now.t - counters.t) / 1000;
        if (seconds > 0) pushSample((now.rx - counters.rx)*8/seconds/1e6, (now.tx - counters.tx)*8/seconds/1e6);
      }
      counters = now;
    } catch (error) {
      counters = null;
      qs('#dl').textContent = qs('#ul').textContent = '–';
    }
  } else counters = null;
  setTimeout(pollTraffic, Math.max(200, 1000 - (performance.now() - started)));
}

loadData().then(refresh);
setInterval(() => { if (!document.hidden && !zBusy && !bkBusy && !busy) refresh(); }, 30000);
pollTraffic();
</script>

<script>
/* qrcode-generator 2.0.4, MIT licence, (c) Kazuhiko Arase */
var qrcode=function(){var t=function(t,r){var e=t,n=g[r],o=null,i=0,a=null,u=[],f={},c=function(t,r){o=function(t){for(var r=new Array(t),e=0;e<t;e+=1){r[e]=new Array(t);for(var n=0;n<t;n+=1)r[e][n]=null}return r}(i=4*e+17),l(0,0),l(i-7,0),l(0,i-7),s(),h(),d(t,r),e>=7&&v(t),null==a&&(a=p(e,n,u)),w(a,r)},l=function(t,r){for(var e=-1;e<=7;e+=1)if(!(t+e<=-1||i<=t+e))for(var n=-1;n<=7;n+=1)r+n<=-1||i<=r+n||(o[t+e][r+n]=0<=e&&e<=6&&(0==n||6==n)||0<=n&&n<=6&&(0==e||6==e)||2<=e&&e<=4&&2<=n&&n<=4)},h=function(){for(var t=8;t<i-8;t+=1)null==o[t][6]&&(o[t][6]=t%2==0);for(var r=8;r<i-8;r+=1)null==o[6][r]&&(o[6][r]=r%2==0)},s=function(){for(var t=B.getPatternPosition(e),r=0;r<t.length;r+=1)for(var n=0;n<t.length;n+=1){var i=t[r],a=t[n];if(null==o[i][a])for(var u=-2;u<=2;u+=1)for(var f=-2;f<=2;f+=1)o[i+u][a+f]=-2==u||2==u||-2==f||2==f||0==u&&0==f}},v=function(t){for(var r=B.getBCHTypeNumber(e),n=0;n<18;n+=1){var a=!t&&1==(r>>n&1);o[Math.floor(n/3)][n%3+i-8-3]=a}for(n=0;n<18;n+=1){a=!t&&1==(r>>n&1);o[n%3+i-8-3][Math.floor(n/3)]=a}},d=function(t,r){for(var e=n<<3|r,a=B.getBCHTypeInfo(e),u=0;u<15;u+=1){var f=!t&&1==(a>>u&1);u<6?o[u][8]=f:u<8?o[u+1][8]=f:o[i-15+u][8]=f}for(u=0;u<15;u+=1){f=!t&&1==(a>>u&1);u<8?o[8][i-u-1]=f:u<9?o[8][15-u-1+1]=f:o[8][15-u-1]=f}o[i-8][8]=!t},w=function(t,r){for(var e=-1,n=i-1,a=7,u=0,f=B.getMaskFunction(r),c=i-1;c>0;c-=2)for(6==c&&(c-=1);;){for(var g=0;g<2;g+=1)if(null==o[n][c-g]){var l=!1;u<t.length&&(l=1==(t[u]>>>a&1)),f(n,c-g)&&(l=!l),o[n][c-g]=l,-1==(a-=1)&&(u+=1,a=7)}if((n+=e)<0||i<=n){n-=e,e=-e;break}}},p=function(t,r,e){for(var n=A.getRSBlocks(t,r),o=b(),i=0;i<e.length;i+=1){var a=e[i];o.put(a.getMode(),4),o.put(a.getLength(),B.getLengthInBits(a.getMode(),t)),a.write(o)}var u=0;for(i=0;i<n.length;i+=1)u+=n[i].dataCount;if(o.getLengthInBits()>8*u)throw"code length overflow. ("+o.getLengthInBits()+">"+8*u+")";for(o.getLengthInBits()+4<=8*u&&o.put(0,4);o.getLengthInBits()%8!=0;)o.putBit(!1);for(;!(o.getLengthInBits()>=8*u||(o.put(236,8),o.getLengthInBits()>=8*u));)o.put(17,8);return function(t,r){for(var e=0,n=0,o=0,i=new Array(r.length),a=new Array(r.length),u=0;u<r.length;u+=1){var f=r[u].dataCount,c=r[u].totalCount-f;n=Math.max(n,f),o=Math.max(o,c),i[u]=new Array(f);for(var g=0;g<i[u].length;g+=1)i[u][g]=255&t.getBuffer()[g+e];e+=f;var l=B.getErrorCorrectPolynomial(c),h=k(i[u],l.getLength()-1).mod(l);for(a[u]=new Array(l.getLength()-1),g=0;g<a[u].length;g+=1){var s=g+h.getLength()-a[u].length;a[u][g]=s>=0?h.getAt(s):0}}var v=0;for(g=0;g<r.length;g+=1)v+=r[g].totalCount;var d=new Array(v),w=0;for(g=0;g<n;g+=1)for(u=0;u<r.length;u+=1)g<i[u].length&&(d[w]=i[u][g],w+=1);for(g=0;g<o;g+=1)for(u=0;u<r.length;u+=1)g<a[u].length&&(d[w]=a[u][g],w+=1);return d}(o,n)};f.addData=function(t,r){var e=null;switch(r=r||"Byte"){case"Numeric":e=M(t);break;case"Alphanumeric":e=x(t);break;case"Byte":e=m(t);break;case"Kanji":e=L(t);break;default:throw"mode:"+r}u.push(e),a=null},f.isDark=function(t,r){if(t<0||i<=t||r<0||i<=r)throw t+","+r;return o[t][r]},f.getModuleCount=function(){return i},f.make=function(){if(e<1){for(var t=1;t<40;t++){for(var r=A.getRSBlocks(t,n),o=b(),i=0;i<u.length;i++){var a=u[i];o.put(a.getMode(),4),o.put(a.getLength(),B.getLengthInBits(a.getMode(),t)),a.write(o)}var g=0;for(i=0;i<r.length;i++)g+=r[i].dataCount;if(o.getLengthInBits()<=8*g)break}e=t}c(!1,function(){for(var t=0,r=0,e=0;e<8;e+=1){c(!0,e);var n=B.getLostPoint(f);(0==e||t>n)&&(t=n,r=e)}return r}())},f.createTableTag=function(t,r){t=t||2;var e="";e+='<table style="',e+=" border-width: 0px; border-style: none;",e+=" border-collapse: collapse;",e+=" padding: 0px; margin: "+(r=void 0===r?4*t:r)+"px;",e+='">',e+="<tbody>";for(var n=0;n<f.getModuleCount();n+=1){e+="<tr>";for(var o=0;o<f.getModuleCount();o+=1)e+='<td style="',e+=" border-width: 0px; border-style: none;",e+=" border-collapse: collapse;",e+=" padding: 0px; margin: 0px;",e+=" width: "+t+"px;",e+=" height: "+t+"px;",e+=" background-color: ",e+=f.isDark(n,o)?"#000000":"#ffffff",e+=";",e+='"/>';e+="</tr>"}return e+="</tbody>",e+="</table>"},f.createSvgTag=function(t,r,e,n){var o={};"object"==typeof arguments[0]&&(t=(o=arguments[0]).cellSize,r=o.margin,e=o.alt,n=o.title),t=t||2,r=void 0===r?4*t:r,(e="string"==typeof e?{text:e}:e||{}).text=e.text||null,e.id=e.text?e.id||"qrcode-description":null,(n="string"==typeof n?{text:n}:n||{}).text=n.text||null,n.id=n.text?n.id||"qrcode-title":null;var i,a,u,c,g=f.getModuleCount()*t+2*r,l="";for(c="l"+t+",0 0,"+t+" -"+t+",0 0,-"+t+"z ",l+='<svg version="1.1" xmlns="http://www.w3.org/2000/svg"',l+=o.scalable?"":' width="'+g+'px" height="'+g+'px"',l+=' viewBox="0 0 '+g+" "+g+'" ',l+=' preserveAspectRatio="xMinYMin meet"',l+=n.text||e.text?' role="img" aria-labelledby="'+y([n.id,e.id].join(" ").trim())+'"':"",l+=">",l+=n.text?'<title id="'+y(n.id)+'">'+y(n.text)+"</title>":"",l+=e.text?'<description id="'+y(e.id)+'">'+y(e.text)+"</description>":"",l+='<rect width="100%" height="100%" fill="white" cx="0" cy="0"/>',l+='<path d="',a=0;a<f.getModuleCount();a+=1)for(u=a*t+r,i=0;i<f.getModuleCount();i+=1)f.isDark(a,i)&&(l+="M"+(i*t+r)+","+u+c);return l+='" stroke="transparent" fill="black"/>',l+="</svg>"},f.createDataURL=function(t,r){t=t||2,r=void 0===r?4*t:r;var e=f.getModuleCount()*t+2*r,n=r,o=e-r;return I(e,e,function(r,e){if(n<=r&&r<o&&n<=e&&e<o){var i=Math.floor((r-n)/t),a=Math.floor((e-n)/t);return f.isDark(a,i)?0:1}return 1})},f.createImgTag=function(t,r,e){t=t||2,r=void 0===r?4*t:r;var n=f.getModuleCount()*t+2*r,o="";return o+="<img",o+=' src="',o+=f.createDataURL(t,r),o+='"',o+=' width="',o+=n,o+='"',o+=' height="',o+=n,o+='"',e&&(o+=' alt="',o+=y(e),o+='"'),o+="/>"};var y=function(t){for(var r="",e=0;e<t.length;e+=1){var n=t.charAt(e);switch(n){case"<":r+="&lt;";break;case">":r+="&gt;";break;case"&":r+="&amp;";break;case'"':r+="&quot;";break;default:r+=n}}return r};return f.createASCII=function(t,r){if((t=t||1)<2)return function(t){t=void 0===t?2:t;var r,e,n,o,i,a=1*f.getModuleCount()+2*t,u=t,c=a-t,g={"██":"█","█ ":"▀"," █":"▄","  ":" "},l={"██":"▀","█ ":"▀"," █":" ","  ":" "},h="";for(r=0;r<a;r+=2){for(n=Math.floor((r-u)/1),o=Math.floor((r+1-u)/1),e=0;e<a;e+=1)i="█",u<=e&&e<c&&u<=r&&r<c&&f.isDark(n,Math.floor((e-u)/1))&&(i=" "),u<=e&&e<c&&u<=r+1&&r+1<c&&f.isDark(o,Math.floor((e-u)/1))?i+=" ":i+="█",h+=t<1&&r+1>=c?l[i]:g[i];h+="\n"}return a%2&&t>0?h.substring(0,h.length-a-1)+Array(a+1).join("▀"):h.substring(0,h.length-1)}(r);t-=1,r=void 0===r?2*t:r;var e,n,o,i,a=f.getModuleCount()*t+2*r,u=r,c=a-r,g=Array(t+1).join("██"),l=Array(t+1).join("  "),h="",s="";for(e=0;e<a;e+=1){for(o=Math.floor((e-u)/t),s="",n=0;n<a;n+=1)i=1,u<=n&&n<c&&u<=e&&e<c&&f.isDark(o,Math.floor((n-u)/t))&&(i=0),s+=i?g:l;for(o=0;o<t;o+=1)h+=s+"\n"}return h.substring(0,h.length-1)},f.renderTo2dContext=function(t,r){r=r||2;for(var e=f.getModuleCount(),n=0;n<e;n++)for(var o=0;o<e;o++)t.fillStyle=f.isDark(n,o)?"black":"white",t.fillRect(o*r,n*r,r,r)},f};t.stringToBytes=(t.stringToBytesFuncs={default:function(t){for(var r=[],e=0;e<t.length;e+=1){var n=t.charCodeAt(e);r.push(255&n)}return r}}).default,t.createStringToBytes=function(t,r){var e=function(){for(var e=S(t),n=function(){var t=e.read();if(-1==t)throw"eof";return t},o=0,i={};;){var a=e.read();if(-1==a)break;var u=n(),f=n()<<8|n();i[String.fromCharCode(a<<8|u)]=f,o+=1}if(o!=r)throw o+" != "+r;return i}(),n="?".charCodeAt(0);return function(t){for(var r=[],o=0;o<t.length;o+=1){var i=t.charCodeAt(o);if(i<128)r.push(i);else{var a=e[t.charAt(o)];"number"==typeof a?(255&a)==a?r.push(a):(r.push(a>>>8),r.push(255&a)):r.push(n)}}return r}};var r,e,n,o,i,a=1,u=2,f=4,c=8,g={L:1,M:0,Q:3,H:2},l=0,h=1,s=2,v=3,d=4,w=5,p=6,y=7,B=(r=[[],[6,18],[6,22],[6,26],[6,30],[6,34],[6,22,38],[6,24,42],[6,26,46],[6,28,50],[6,30,54],[6,32,58],[6,34,62],[6,26,46,66],[6,26,48,70],[6,26,50,74],[6,30,54,78],[6,30,56,82],[6,30,58,86],[6,34,62,90],[6,28,50,72,94],[6,26,50,74,98],[6,30,54,78,102],[6,28,54,80,106],[6,32,58,84,110],[6,30,58,86,114],[6,34,62,90,118],[6,26,50,74,98,122],[6,30,54,78,102,126],[6,26,52,78,104,130],[6,30,56,82,108,134],[6,34,60,86,112,138],[6,30,58,86,114,142],[6,34,62,90,118,146],[6,30,54,78,102,126,150],[6,24,50,76,102,128,154],[6,28,54,80,106,132,158],[6,32,58,84,110,136,162],[6,26,54,82,110,138,166],[6,30,58,86,114,142,170]],e=1335,n=7973,i=function(t){for(var r=0;0!=t;)r+=1,t>>>=1;return r},(o={}).getBCHTypeInfo=function(t){for(var r=t<<10;i(r)-i(e)>=0;)r^=e<<i(r)-i(e);return 21522^(t<<10|r)},o.getBCHTypeNumber=function(t){for(var r=t<<12;i(r)-i(n)>=0;)r^=n<<i(r)-i(n);return t<<12|r},o.getPatternPosition=function(t){return r[t-1]},o.getMaskFunction=function(t){switch(t){case l:return function(t,r){return(t+r)%2==0};case h:return function(t,r){return t%2==0};case s:return function(t,r){return r%3==0};case v:return function(t,r){return(t+r)%3==0};case d:return function(t,r){return(Math.floor(t/2)+Math.floor(r/3))%2==0};case w:return function(t,r){return t*r%2+t*r%3==0};case p:return function(t,r){return(t*r%2+t*r%3)%2==0};case y:return function(t,r){return(t*r%3+(t+r)%2)%2==0};default:throw"bad maskPattern:"+t}},o.getErrorCorrectPolynomial=function(t){for(var r=k([1],0),e=0;e<t;e+=1)r=r.multiply(k([1,C.gexp(e)],0));return r},o.getLengthInBits=function(t,r){if(1<=r&&r<10)switch(t){case a:return 10;case u:return 9;case f:case c:return 8;default:throw"mode:"+t}else if(r<27)switch(t){case a:return 12;case u:return 11;case f:return 16;case c:return 10;default:throw"mode:"+t}else{if(!(r<41))throw"type:"+r;switch(t){case a:return 14;case u:return 13;case f:return 16;case c:return 12;default:throw"mode:"+t}}},o.getLostPoint=function(t){for(var r=t.getModuleCount(),e=0,n=0;n<r;n+=1)for(var o=0;o<r;o+=1){for(var i=0,a=t.isDark(n,o),u=-1;u<=1;u+=1)if(!(n+u<0||r<=n+u))for(var f=-1;f<=1;f+=1)o+f<0||r<=o+f||0==u&&0==f||a==t.isDark(n+u,o+f)&&(i+=1);i>5&&(e+=3+i-5)}for(n=0;n<r-1;n+=1)for(o=0;o<r-1;o+=1){var c=0;t.isDark(n,o)&&(c+=1),t.isDark(n+1,o)&&(c+=1),t.isDark(n,o+1)&&(c+=1),t.isDark(n+1,o+1)&&(c+=1),0!=c&&4!=c||(e+=3)}for(n=0;n<r;n+=1)for(o=0;o<r-6;o+=1)t.isDark(n,o)&&!t.isDark(n,o+1)&&t.isDark(n,o+2)&&t.isDark(n,o+3)&&t.isDark(n,o+4)&&!t.isDark(n,o+5)&&t.isDark(n,o+6)&&(e+=40);for(o=0;o<r;o+=1)for(n=0;n<r-6;n+=1)t.isDark(n,o)&&!t.isDark(n+1,o)&&t.isDark(n+2,o)&&t.isDark(n+3,o)&&t.isDark(n+4,o)&&!t.isDark(n+5,o)&&t.isDark(n+6,o)&&(e+=40);var g=0;for(o=0;o<r;o+=1)for(n=0;n<r;n+=1)t.isDark(n,o)&&(g+=1);return e+=Math.abs(100*g/r/r-50)/5*10},o),C=function(){for(var t=new Array(256),r=new Array(256),e=0;e<8;e+=1)t[e]=1<<e;for(e=8;e<256;e+=1)t[e]=t[e-4]^t[e-5]^t[e-6]^t[e-8];for(e=0;e<255;e+=1)r[t[e]]=e;var n={glog:function(t){if(t<1)throw"glog("+t+")";return r[t]},gexp:function(r){for(;r<0;)r+=255;for(;r>=256;)r-=255;return t[r]}};return n}();function k(t,r){if(void 0===t.length)throw t.length+"/"+r;var e=function(){for(var e=0;e<t.length&&0==t[e];)e+=1;for(var n=new Array(t.length-e+r),o=0;o<t.length-e;o+=1)n[o]=t[o+e];return n}(),n={getAt:function(t){return e[t]},getLength:function(){return e.length},multiply:function(t){for(var r=new Array(n.getLength()+t.getLength()-1),e=0;e<n.getLength();e+=1)for(var o=0;o<t.getLength();o+=1)r[e+o]^=C.gexp(C.glog(n.getAt(e))+C.glog(t.getAt(o)));return k(r,0)},mod:function(t){if(n.getLength()-t.getLength()<0)return n;for(var r=C.glog(n.getAt(0))-C.glog(t.getAt(0)),e=new Array(n.getLength()),o=0;o<n.getLength();o+=1)e[o]=n.getAt(o);for(o=0;o<t.getLength();o+=1)e[o]^=C.gexp(C.glog(t.getAt(o))+r);return k(e,0).mod(t)}};return n}var A=function(){var t=[[1,26,19],[1,26,16],[1,26,13],[1,26,9],[1,44,34],[1,44,28],[1,44,22],[1,44,16],[1,70,55],[1,70,44],[2,35,17],[2,35,13],[1,100,80],[2,50,32],[2,50,24],[4,25,9],[1,134,108],[2,67,43],[2,33,15,2,34,16],[2,33,11,2,34,12],[2,86,68],[4,43,27],[4,43,19],[4,43,15],[2,98,78],[4,49,31],[2,32,14,4,33,15],[4,39,13,1,40,14],[2,121,97],[2,60,38,2,61,39],[4,40,18,2,41,19],[4,40,14,2,41,15],[2,146,116],[3,58,36,2,59,37],[4,36,16,4,37,17],[4,36,12,4,37,13],[2,86,68,2,87,69],[4,69,43,1,70,44],[6,43,19,2,44,20],[6,43,15,2,44,16],[4,101,81],[1,80,50,4,81,51],[4,50,22,4,51,23],[3,36,12,8,37,13],[2,116,92,2,117,93],[6,58,36,2,59,37],[4,46,20,6,47,21],[7,42,14,4,43,15],[4,133,107],[8,59,37,1,60,38],[8,44,20,4,45,21],[12,33,11,4,34,12],[3,145,115,1,146,116],[4,64,40,5,65,41],[11,36,16,5,37,17],[11,36,12,5,37,13],[5,109,87,1,110,88],[5,65,41,5,66,42],[5,54,24,7,55,25],[11,36,12,7,37,13],[5,122,98,1,123,99],[7,73,45,3,74,46],[15,43,19,2,44,20],[3,45,15,13,46,16],[1,135,107,5,136,108],[10,74,46,1,75,47],[1,50,22,15,51,23],[2,42,14,17,43,15],[5,150,120,1,151,121],[9,69,43,4,70,44],[17,50,22,1,51,23],[2,42,14,19,43,15],[3,141,113,4,142,114],[3,70,44,11,71,45],[17,47,21,4,48,22],[9,39,13,16,40,14],[3,135,107,5,136,108],[3,67,41,13,68,42],[15,54,24,5,55,25],[15,43,15,10,44,16],[4,144,116,4,145,117],[17,68,42],[17,50,22,6,51,23],[19,46,16,6,47,17],[2,139,111,7,140,112],[17,74,46],[7,54,24,16,55,25],[34,37,13],[4,151,121,5,152,122],[4,75,47,14,76,48],[11,54,24,14,55,25],[16,45,15,14,46,16],[6,147,117,4,148,118],[6,73,45,14,74,46],[11,54,24,16,55,25],[30,46,16,2,47,17],[8,132,106,4,133,107],[8,75,47,13,76,48],[7,54,24,22,55,25],[22,45,15,13,46,16],[10,142,114,2,143,115],[19,74,46,4,75,47],[28,50,22,6,51,23],[33,46,16,4,47,17],[8,152,122,4,153,123],[22,73,45,3,74,46],[8,53,23,26,54,24],[12,45,15,28,46,16],[3,147,117,10,148,118],[3,73,45,23,74,46],[4,54,24,31,55,25],[11,45,15,31,46,16],[7,146,116,7,147,117],[21,73,45,7,74,46],[1,53,23,37,54,24],[19,45,15,26,46,16],[5,145,115,10,146,116],[19,75,47,10,76,48],[15,54,24,25,55,25],[23,45,15,25,46,16],[13,145,115,3,146,116],[2,74,46,29,75,47],[42,54,24,1,55,25],[23,45,15,28,46,16],[17,145,115],[10,74,46,23,75,47],[10,54,24,35,55,25],[19,45,15,35,46,16],[17,145,115,1,146,116],[14,74,46,21,75,47],[29,54,24,19,55,25],[11,45,15,46,46,16],[13,145,115,6,146,116],[14,74,46,23,75,47],[44,54,24,7,55,25],[59,46,16,1,47,17],[12,151,121,7,152,122],[12,75,47,26,76,48],[39,54,24,14,55,25],[22,45,15,41,46,16],[6,151,121,14,152,122],[6,75,47,34,76,48],[46,54,24,10,55,25],[2,45,15,64,46,16],[17,152,122,4,153,123],[29,74,46,14,75,47],[49,54,24,10,55,25],[24,45,15,46,46,16],[4,152,122,18,153,123],[13,74,46,32,75,47],[48,54,24,14,55,25],[42,45,15,32,46,16],[20,147,117,4,148,118],[40,75,47,7,76,48],[43,54,24,22,55,25],[10,45,15,67,46,16],[19,148,118,6,149,119],[18,75,47,31,76,48],[34,54,24,34,55,25],[20,45,15,61,46,16]],r=function(t,r){var e={};return e.totalCount=t,e.dataCount=r,e},e={};return e.getRSBlocks=function(e,n){var o=function(r,e){switch(e){case g.L:return t[4*(r-1)+0];case g.M:return t[4*(r-1)+1];case g.Q:return t[4*(r-1)+2];case g.H:return t[4*(r-1)+3];default:return}}(e,n);if(void 0===o)throw"bad rs block @ typeNumber:"+e+"/errorCorrectionLevel:"+n;for(var i=o.length/3,a=[],u=0;u<i;u+=1)for(var f=o[3*u+0],c=o[3*u+1],l=o[3*u+2],h=0;h<f;h+=1)a.push(r(c,l));return a},e}(),b=function(){var t=[],r=0,e={getBuffer:function(){return t},getAt:function(r){var e=Math.floor(r/8);return 1==(t[e]>>>7-r%8&1)},put:function(t,r){for(var n=0;n<r;n+=1)e.putBit(1==(t>>>r-n-1&1))},getLengthInBits:function(){return r},putBit:function(e){var n=Math.floor(r/8);t.length<=n&&t.push(0),e&&(t[n]|=128>>>r%8),r+=1}};return e},M=function(t){var r=a,e=t,n={getMode:function(){return r},getLength:function(t){return e.length},write:function(t){for(var r=e,n=0;n+2<r.length;)t.put(o(r.substring(n,n+3)),10),n+=3;n<r.length&&(r.length-n==1?t.put(o(r.substring(n,n+1)),4):r.length-n==2&&t.put(o(r.substring(n,n+2)),7))}},o=function(t){for(var r=0,e=0;e<t.length;e+=1)r=10*r+i(t.charAt(e));return r},i=function(t){if("0"<=t&&t<="9")return t.charCodeAt(0)-"0".charCodeAt(0);throw"illegal char :"+t};return n},x=function(t){var r=u,e=t,n={getMode:function(){return r},getLength:function(t){return e.length},write:function(t){for(var r=e,n=0;n+1<r.length;)t.put(45*o(r.charAt(n))+o(r.charAt(n+1)),11),n+=2;n<r.length&&t.put(o(r.charAt(n)),6)}},o=function(t){if("0"<=t&&t<="9")return t.charCodeAt(0)-"0".charCodeAt(0);if("A"<=t&&t<="Z")return t.charCodeAt(0)-"A".charCodeAt(0)+10;switch(t){case" ":return 36;case"$":return 37;case"%":return 38;case"*":return 39;case"+":return 40;case"-":return 41;case".":return 42;case"/":return 43;case":":return 44;default:throw"illegal char :"+t}};return n},m=function(r){var e=f,n=t.stringToBytes(r),o={getMode:function(){return e},getLength:function(t){return n.length},write:function(t){for(var r=0;r<n.length;r+=1)t.put(n[r],8)}};return o},L=function(r){var e=c,n=t.stringToBytesFuncs.SJIS;if(!n)throw"sjis not supported.";!function(){var t=n("友");if(2!=t.length||38726!=(t[0]<<8|t[1]))throw"sjis not supported."}();var o=n(r),i={getMode:function(){return e},getLength:function(t){return~~(o.length/2)},write:function(t){for(var r=o,e=0;e+1<r.length;){var n=(255&r[e])<<8|255&r[e+1];if(33088<=n&&n<=40956)n-=33088;else{if(!(57408<=n&&n<=60351))throw"illegal char at "+(e+1)+"/"+n;n-=49472}n=192*(n>>>8&255)+(255&n),t.put(n,13),e+=2}if(e<r.length)throw"illegal char at "+(e+1)}};return i},D=function(){var t=[],r={writeByte:function(r){t.push(255&r)},writeShort:function(t){r.writeByte(t),r.writeByte(t>>>8)},writeBytes:function(t,e,n){e=e||0,n=n||t.length;for(var o=0;o<n;o+=1)r.writeByte(t[o+e])},writeString:function(t){for(var e=0;e<t.length;e+=1)r.writeByte(t.charCodeAt(e))},toByteArray:function(){return t},toString:function(){var r="";r+="[";for(var e=0;e<t.length;e+=1)e>0&&(r+=","),r+=t[e];return r+="]"}};return r},S=function(t){var r=t,e=0,n=0,o=0,i={read:function(){for(;o<8;){if(e>=r.length){if(0==o)return-1;throw"unexpected end of file./"+o}var t=r.charAt(e);if(e+=1,"="==t)return o=0,-1;t.match(/^\s$/)||(n=n<<6|a(t.charCodeAt(0)),o+=6)}var i=n>>>o-8&255;return o-=8,i}},a=function(t){if(65<=t&&t<=90)return t-65;if(97<=t&&t<=122)return t-97+26;if(48<=t&&t<=57)return t-48+52;if(43==t)return 62;if(47==t)return 63;throw"c:"+t};return i},I=function(t,r,e){for(var n=function(t,r){var e=t,n=r,o=new Array(t*r),i={setPixel:function(t,r,n){o[r*e+t]=n},write:function(t){t.writeString("GIF87a"),t.writeShort(e),t.writeShort(n),t.writeByte(128),t.writeByte(0),t.writeByte(0),t.writeByte(0),t.writeByte(0),t.writeByte(0),t.writeByte(255),t.writeByte(255),t.writeByte(255),t.writeString(","),t.writeShort(0),t.writeShort(0),t.writeShort(e),t.writeShort(n),t.writeByte(0);var r=a(2);t.writeByte(2);for(var o=0;r.length-o>255;)t.writeByte(255),t.writeBytes(r,o,255),o+=255;t.writeByte(r.length-o),t.writeBytes(r,o,r.length-o),t.writeByte(0),t.writeString(";")}},a=function(t){for(var r=1<<t,e=1+(1<<t),n=t+1,i=u(),a=0;a<r;a+=1)i.add(String.fromCharCode(a));i.add(String.fromCharCode(r)),i.add(String.fromCharCode(e));var f,c,g,l=D(),h=(f=l,c=0,g=0,{write:function(t,r){if(t>>>r!=0)throw"length over";for(;c+r>=8;)f.writeByte(255&(t<<c|g)),r-=8-c,t>>>=8-c,g=0,c=0;g|=t<<c,c+=r},flush:function(){c>0&&f.writeByte(g)}});h.write(r,n);var s=0,v=String.fromCharCode(o[s]);for(s+=1;s<o.length;){var d=String.fromCharCode(o[s]);s+=1,i.contains(v+d)?v+=d:(h.write(i.indexOf(v),n),i.size()<4095&&(i.size()==1<<n&&(n+=1),i.add(v+d)),v=d)}return h.write(i.indexOf(v),n),h.write(e,n),h.flush(),l.toByteArray()},u=function(){var t={},r=0,e={add:function(n){if(e.contains(n))throw"dup key:"+n;t[n]=r,r+=1},size:function(){return r},indexOf:function(r){return t[r]},contains:function(r){return void 0!==t[r]}};return e};return i}(t,r),o=0;o<r;o+=1)for(var i=0;i<t;i+=1)n.setPixel(i,o,e(i,o));var a=D();n.write(a);for(var u=function(){var t=0,r=0,e=0,n="",o={},i=function(t){n+=String.fromCharCode(a(63&t))},a=function(t){if(t<0);else{if(t<26)return 65+t;if(t<52)return t-26+97;if(t<62)return t-52+48;if(62==t)return 43;if(63==t)return 47}throw"n:"+t};return o.writeByte=function(n){for(t=t<<8|255&n,r+=8,e+=1;r>=6;)i(t>>>r-6),r-=6},o.flush=function(){if(r>0&&(i(t<<6-r),t=0,r=0),e%3!=0)for(var o=3-e%3,a=0;a<o;a+=1)n+="="},o.toString=function(){return n},o}(),f=a.toByteArray(),c=0;c<f.length;c+=1)u.writeByte(f[c]);return u.flush(),"data:image/gif;base64,"+u};return t}();qrcode.stringToBytesFuncs["UTF-8"]=function(t){return function(t){for(var r=[],e=0;e<t.length;e++){var n=t.charCodeAt(e);n<128?r.push(n):n<2048?r.push(192|n>>6,128|63&n):n<55296||n>=57344?r.push(224|n>>12,128|n>>6&63,128|63&n):(e++,n=65536+((1023&n)<<10|1023&t.charCodeAt(e)),r.push(240|n>>18,128|n>>12&63,128|n>>6&63,128|63&n))}return r}(t)},function(t){"function"==typeof define&&define.amd?define([],t):"object"==typeof exports&&(module.exports=t())}(function(){return qrcode});
</script>
<script>
/* ───────── Turkish ───────── */
(function(){
  const setLang = lang => { try { localStorage.setItem('rtdash_lang', lang); } catch (error) { /* private mode */ } location.reload(); };
  const btn = document.getElementById('langBtn');
  btn.textContent = RT_LANG === 'tr' ? 'TR' : 'EN';
  btn.addEventListener('click', () => setLang(RT_LANG === 'tr' ? 'en' : 'tr'));
  if (RT_LANG !== 'tr') return;

  const DICT = {"Overview": "Genel bakış", "Wi-Fi": "Wi-Fi", "Devices": "Cihazlar", "History": "Geçmiş", "Zapret": "Zapret", "Settings": "Ayarlar", "Classic settings": "Klasik ayarlar", "Online": "Çevrimiçi", "Offline": "Çevrimdışı", "Updated": "Güncellendi", "New device": "Yeni cihaz", "It's mine": "Benim", "Block it": "Engelle", "Wired": "Kablolu", "LAN": "LAN", "wired": "kablolu", "Your network is": "Ağınız", "running.": "çalışıyor.", "Your network is running.": "Ağınız çalışıyor.", "Your internet is down.": "İnternetiniz kesik.", "Reading your router.": "Router okunuyor.", "Uptime": "Çalışma süresi", "CPU": "İşlemci", "Memory": "Bellek", "Devices online": "Çevrimiçi cihaz", "Ping": "Ping", "Inspector": "Denetçi", "Select a node on the map to see its connection details.": "Bağlantı ayrıntılarını görmek için haritada bir cihaz seçin.", "Control module": "Kontrol modülü", "DPI bypass": "DPI aşma", "Active": "Etkin", "Running · all sites": "Çalışıyor · tüm siteler", "Running · listed sites": "Çalışıyor · listedeki siteler", "Running · learned sites": "Çalışıyor · öğrenilen siteler", "Stopped": "Durdu", "Restarting…": "Yeniden başlatılıyor…", "Starting…": "Başlatılıyor…", "Stopping…": "Durduruluyor…", "DPI bypass is active": "DPI aşma etkin", "DPI bypass is off": "DPI aşma kapalı", "Applying changes": "Değişiklikler uygulanıyor", "Method": "Yöntem", "Engine": "Motor", "Restart": "Yeniden başlat", "Stop": "Durdur", "Start": "Başlat", "Last backup": "Son yedek", "Back up now": "Şimdi yedekle", "Backing up…": "Yedekleniyor…", "No backup yet": "Henüz yedek yok", "Live throughput": "Anlık hız", "Download": "İndirme", "Upload": "Yükleme", "now": "şimdi", "Three bands, one sky.": "Üç bant, tek gökyüzü.", "Network name (SSID)": "Ağ adı (SSID)", "Channel": "Kanal", "Width": "Genişlik", "Clients": "İstemci", "Change channel": "Kanalı değiştir", "Automatic": "Otomatik", "Apply": "Uygula", "Everything currently connected to your router.": "Router'a şu anda bağlı olan her şey.", "All": "Tümü", "Network": "Ağ", "IP address": "IP adresi", "Signal": "Sinyal", "Ethernet": "Ethernet", "Wired / other": "Kablolu / diğer", "No signal": "Sinyal yok", "New": "Yeni", "Blocked from the internet": "İnternetten engellenenler", "Not connected": "Bağlı değil", "Wake up": "Uyandır", "Forget": "Unut", "No devices connected": "Bağlı cihaz yok", "What your network did.": "Ağınız neler yaptı.", "Traffic, ping and load, sampled every minute.": "Trafik, ping ve yük, dakikada bir örneklenir.", "24 hours": "24 saat", "7 days": "7 gün", "30 days": "30 gün", "Today": "Bugün", "Internet traffic": "İnternet trafiği", "Ping to the internet": "İnternete ping", "Router load": "Router yükü", "Data used by device": "Cihaz başına veri kullanımı", "Wi-Fi devices only": "Yalnızca Wi-Fi cihazları", "Speed test": "Hız testi", "Run speed test": "Hız testini başlat", "Measured from this device through your router, using Cloudflare's servers. It takes about 20 seconds and uses your connection fully while it runs.": "Bu cihazdan, router üzerinden ve Cloudflare sunucularıyla ölçülür. Yaklaşık 20 saniye sürer ve bu sırada bağlantınızı tamamen kullanır.", "No data yet. The router counts usage once a minute.": "Henüz veri yok. Router kullanımı dakikada bir sayar.", "Nothing recorded for this period yet.": "Bu dönem için henüz kayıt yok.", "No history yet. The router records one sample a minute, so check back in a few minutes.": "Henüz geçmiş yok. Router dakikada bir örnek kaydeder, birkaç dakika sonra tekrar bakın.", "No traffic data": "Trafik verisi yok", "DPI bypass, under control.": "DPI aşma, kontrol altında.", "Start, stop and back up the Zapret service running on your router.": "Router'daki Zapret hizmetini başlatın, durdurun ve yedekleyin.", "Service status": "Hizmet durumu", "Scope": "Kapsam", "all sites": "tüm siteler", "listed sites": "listedeki siteler", "learned sites": "öğrenilen siteler", "Backups": "Yedekler", "Zapret backup": "Zapret yedeği", "Schedule": "Zamanlama", "Stored": "Saklanan", "Oldest": "En eski", "Latest": "En yeni", "Which sites get the bypass?": "Hangi sitelere aşma uygulansın?", "All sites": "Tüm siteler", "Only the sites on my list": "Yalnızca listemdeki siteler", "Learn blocked sites automatically": "Engelli siteleri otomatik öğren", "Open Zapret settings": "Zapret ayarlarını aç", "Traffic to blocked sites is being rewritten on the router so it reaches you unharmed.": "Engelli sitelere giden trafik router'da yeniden yazılır, böylece size sorunsuz ulaşır.", "Blocked sites are no longer being routed around. Start Zapret to restore access.": "Engelli siteler artık atlatılmıyor. Erişimi geri getirmek için Zapret'i başlatın.", "Site lists and the bypass strategy are edited on the Zapret page of the stock interface. Changing the scope restarts Zapret for a few seconds.": "Site listeleri ve aşma stratejisi, standart arayüzdeki Zapret sayfasından düzenlenir. Kapsamı değiştirmek Zapret'i birkaç saniye yeniden başlatır.", "Change it from here.": "Buradan değiştirin.", "Internet, network and system controls. Changes are saved on the router.": "İnternet, ağ ve sistem denetimleri. Değişiklikler router'a kaydedilir.", "DNS server": "DNS sunucusu", "Provider": "Sağlayıcı", "Automatic (from your ISP)": "Otomatik (servis sağlayıcıdan)", "Custom": "Özel", "Primary": "Birincil", "Secondary": "İkincil", "Saving restarts the internet connection for a few seconds.": "Kaydetmek internet bağlantısını birkaç saniye yeniden başlatır.", "Save DNS": "DNS'i kaydet", "Upload speed limit": "Yükleme hızı sınırı", "Mbps (0 turns it off)": "Mbps (0 kapatır)", "Save limit": "Sınırı kaydet", "UPnP": "UPnP", "UPnP is off.": "UPnP kapalı.", "UPnP is on.": "UPnP açık.", "Turn on": "Aç", "Turn off": "Kapat", "UPnP lets devices open ports to the internet by themselves. Keep it off unless a game or app needs it.": "UPnP, cihazların internete kendi kendine port açmasına izin verir. Bir oyun veya uygulama gerektirmedikçe kapalı tutun.", "Router": "Router", "A full backup saves settings and files to the USB drive. A restart takes about two minutes.": "Tam yedek, ayarları ve dosyaları USB belleğe kaydeder. Yeniden başlatma yaklaşık iki dakika sürer.", "Full backup": "Tam yedek", "A restart takes about two minutes.": "Yeniden başlatma yaklaşık iki dakika sürer.", "Restart router": "Router'ı yeniden başlat", "Port forwarding": "Port yönlendirme", "Opens a port on your internet connection and sends it to one device. Anyone on the internet can reach that port, so only forward what you need.": "İnternet bağlantınızda bir port açar ve tek bir cihaza yönlendirir. İnternetteki herkes bu porta ulaşabilir, bu yüzden yalnızca gerekeni yönlendirin.", "No ports are forwarded.": "Yönlendirilen port yok.", "Name": "Ad", "Port": "Port", "Send to": "Hedef", "Device port": "Cihaz portu", "Protocol": "Protokol", "Both": "İkisi", "Add": "Ekle", "System log": "Sistem günlüğü", "Show latest entries": "Son kayıtları göster", "The full control room.": "Tam kontrol odası.", "Detailed settings stay in the stock Merlin interface.": "Ayrıntılı ayarlar standart Merlin arayüzünde kalır.", "Firewall rules, VPN, DHCP, system logs and every advanced option live in the classic Asuswrt-Merlin UI. This dashboard is the quick, live view of your network.": "Güvenlik duvarı kuralları, VPN, DHCP, sistem günlükleri ve tüm gelişmiş seçenekler klasik Asuswrt-Merlin arayüzünde. Bu pano, ağınızın hızlı ve canlı görünümüdür.", "Open classic settings": "Klasik ayarları aç", "Guest & networks": "Misafir ve ağlar", "Guest Wi-Fi and SDN": "Misafir Wi-Fi ve SDN", "Wireless": "Kablosuz", "SSID, security, channels": "SSID, güvenlik, kanallar", "WAN": "WAN", "PPPoE & internet": "PPPoE ve internet", "LAN & DHCP": "LAN ve DHCP", "Addresses and leases": "Adresler ve kiralamalar", "Firewall": "Güvenlik duvarı", "Rules and filters": "Kurallar ve filtreler", "Events and diagnostics": "Olaylar ve tanılama", "Administration": "Yönetim", "Access, time, firmware": "Erişim, saat, yazılım", "Live data from your router. Detailed settings stay in": "Router'ınızdan canlı veri. Ayrıntılı ayarlar şurada kalır:", "Fixed IP address (empty = automatic)": "Sabit IP adresi (boş = otomatik)", "Internet schedule": "İnternet zamanlaması", "Turn the internet off on a schedule": "İnterneti zamanlamaya göre kapat", "Off from": "Kapanış", "Until": "Açılış", "Mon": "Pzt", "Tue": "Sal", "Wed": "Çar", "Thu": "Per", "Fri": "Cum", "Sat": "Cmt", "Sun": "Paz", "Save": "Kaydet", "Cancel": "İptal", "Block internet": "İnterneti engelle", "Unblock internet": "Engeli kaldır", "Manage device": "Cihazı yönet", "Copy IP": "IP'yi kopyala", "Quality": "Kalite", "Speed": "Hız", "Excellent": "Mükemmel", "Good": "İyi", "Fair": "Orta", "Weak": "Zayıf", "Language": "Dil", "Switch theme": "Temayı değiştir", "Network map": "Ağ haritası", "Search name, IP or network": "Ad, IP veya ağ ara", "Google": "Google", "Cloudflare": "Cloudflare", "Quad9": "Quad9", "TCP": "TCP", "UDP": "UDP", "Show": "Göster", "Reading the log…": "Günlük okunuyor…", "Updating the firewall…": "Güvenlik duvarı güncelleniyor…", "Asking the router to restart…": "Router yeniden başlatılıyor…", "Backing up, this can take a few minutes…": "Yedekleniyor, birkaç dakika sürebilir…", "Cannot read data from the router. Retrying.": "Router'dan veri okunamıyor. Yeniden deneniyor.", "Your session has ended. Reload the page and sign in again.": "Oturumunuz sona erdi. Sayfayı yenileyip tekrar giriş yapın.", "The router did not confirm the change": "Router değişikliği onaylamadı", "Zapret stopped": "Zapret durduruldu", "Zapret started": "Zapret başlatıldı", "Zapret restarted": "Zapret yeniden başlatıldı", "Backup was not confirmed. Check that the USB drive is connected.": "Yedek doğrulanamadı. USB belleğin takılı olduğunu kontrol edin.", "Could not copy": "Kopyalanamadı", "Copying needs HTTPS": "Kopyalamak için HTTPS gerekir", "Still working on the last change": "Son değişiklik hâlâ uygulanıyor", "No answer from the router. Reload the page to check.": "Router yanıt vermedi. Kontrol etmek için sayfayı yenileyin.", "Stop Zapret? Blocked sites will stop opening.": "Zapret durdurulsun mu? Engelli siteler açılmaz.", "Restart Zapret?": "Zapret yeniden başlatılsın mı?", "Save DNS? The internet connection restarts for a few seconds.": "DNS kaydedilsin mi? İnternet bağlantısı birkaç saniye yeniden başlar.", "Change the scope? Zapret restarts for a few seconds.": "Kapsam değiştirilsin mi? Zapret birkaç saniye yeniden başlar.", "The name cannot contain < > \" \\ or |": "Ad şu karakterleri içeremez: < > \" \\ veya |", "Pick the times and at least one day": "Saatleri ve en az bir günü seçin", "Block this device from the internet?": "Bu cihaz internetten engellensin mi?", "Remove this port forwarding rule?": "Bu port yönlendirme kuralı silinsin mi?", "Remove this device from the list?": "Bu cihaz listeden kaldırılsın mı?", "Restart the router? Internet and Wi-Fi are down for about two minutes.": "Router yeniden başlatılsın mı? İnternet ve Wi-Fi yaklaşık iki dakika kesilir.", "The test could not reach the speed test servers. Check your connection and try again.": "Test, hız testi sunucularına ulaşamadı. Bağlantınızı kontrol edip tekrar deneyin.", "Traffic request failed": "Trafik isteği başarısız", "The router has not updated its data for a while.": "Router uzun süredir verisini güncellemedi.", "The page could not draw this router's data. Reload, and report this if it continues.": "Sayfa bu router'ın verisini çizemedi. Yenileyin; sürerse bildirin.", "Live download and upload speed, last 60 seconds": "Anlık indirme ve yükleme hızı, son 60 saniye", "Internet traffic history": "İnternet trafiği geçmişi", "Map view": "Harita görünümü", "Router status": "Router durumu", "This router does not report temperatures.": "Bu router sıcaklık bildirmiyor.", "The firmware is up to date.": "Firmware güncel.", "Automatic firmware checks are turned off.": "Otomatik firmware denetimi kapalı.", "Firmware page": "Firmware sayfası", "Firmware update": "Firmware güncellemesi", "No VPN is turned on.": "Açık VPN yok.", "On": "Açık", "Connected": "Bağlı", "Connecting": "Bağlanıyor", "Error": "Hata", "New router firmware is available": "Router için yeni firmware çıktığında", "The 3D map could not start, so the flat map is shown.": "3D harita açılamadı, düz harita gösteriliyor.", "3D network map. Arrow keys rotate it.": "3D ağ haritası. Ok tuşlarıyla döndürülür.", "Ping history": "Ping geçmişi", "CPU and memory history": "İşlemci ve bellek geçmişi", "Phone notifications": "Telefon bildirimleri", "ntfy address": "ntfy adresi", "A new device joins the network": "Ağa yeni bir cihaz katıldığında", "The internet comes back after an outage": "İnternet kesintiden sonra geri geldiğinde", "Zapret stops running (also when you stop it yourself)": "Zapret çalışmayı bıraktığında (siz durdurunca da)", "No Zapret backup for 26 hours": "26 saattir Zapret yedeği alınmadığında", "Install the ntfy app on your phone and subscribe to the same topic. Messages travel through the ntfy service and name the device, so use a long random topic and keep it secret. Use \"Make a secret address\" for one.": "Telefonunuza ntfy uygulamasını kurup aynı konuya abone olun. Mesajlar ntfy servisinden geçer ve cihazın adını içerir; bu yüzden uzun, rastgele bir konu kullanın ve gizli tutun. Bunun için \"Gizli adres üret\" düğmesini kullanabilirsiniz.", "Make a secret address": "Gizli adres üret", "Send a test": "Test gönder", "Sending a test…": "Test gönderiliyor…", "Test notification sent": "Test bildirimi gönderildi", "Notification settings saved": "Bildirim ayarları kaydedildi", "Notifications are off": "Bildirimler kapalı", "Save an address first": "Önce bir adres kaydedin", "The notification service did not accept the message": "Bildirim servisi mesajı kabul etmedi", "Enter an address like https://ntfy.sh/your-secret-topic": "https://ntfy.sh/gizli-konunuz gibi bir adres girin", "Wi-Fi QR": "Wi-Fi QR kodu", "Point a phone camera at the code to join this network.": "Bu ağa bağlanmak için telefon kamerasını koda tutun.", "Password": "Şifre", "Hide": "Gizle", "Close": "Kapat", "No password": "Şifre yok", "Reading Wi-Fi details…": "Wi-Fi bilgileri okunuyor…", "Wi-Fi details ready": "Wi-Fi bilgileri hazır", "The details expired. Try again.": "Bilgilerin süresi doldu. Tekrar deneyin.", "Site lists": "Site listeleri", "Bypass these sites": "Bu sitelere aşma uygula", "Never bypass": "Asla aşma uygulama", "The list is empty.": "Liste boş.", "Updating the list…": "Liste güncelleniyor…", "List updated": "Liste güncellendi", "The first list is used when the scope is \"Only the sites on my list\". Sites on the second list never get the bypass. Every change restarts Zapret for a few seconds.": "İlk liste, kapsam \"Yalnızca listemdeki siteler\" iken kullanılır. İkinci listedeki siteler hiçbir kapsamda aşma almaz. Her değişiklik Zapret'i birkaç saniye yeniden başlatır.", "The bypass strategy is edited on the Zapret page of the stock interface. Changing the scope restarts Zapret for a few seconds.": "Aşma stratejisi, standart arayüzdeki Zapret sayfasından düzenlenir. Kapsamı değiştirmek Zapret'i birkaç saniye yeniden başlatır.", "Enter a domain such as example.com": "example.com gibi bir alan adı girin", "Zapret did not start with that change, so the old list was restored": "Zapret bu değişiklikle başlamadı, eski liste geri yüklendi", "Unknown band": "Bilinmeyen bant", "That network is not set up": "Bu ağ kurulu değil", "That network has no password": "Bu ağın şifresi yok", "just now": "az önce", "Pause internet": "İnterneti duraklat", "30 min": "30 dk", "1 hour": "1 saat", "3 hours": "3 saat", "12 hours": "12 saat", "Resume now": "Şimdi aç", "Internet paused for this device": "Bu cihazın interneti duraklatıldı", "Internet outages": "İnternet kesintileri", "Times the router could not reach the internet for at least two minutes.": "Router'ın en az iki dakika internete ulaşamadığı zamanlar.", "No outage has been recorded.": "Kayıtlı kesinti yok.", "ongoing": "sürüyor", "Guest Wi-Fi": "Misafir Wi-Fi", "QR code": "QR kodu", "Create a guest network": "Misafir ağı oluştur", "No guest network yet. Create one in the router's own settings, then turn it on and off here.": "Henüz misafir ağı yok. Router'ın kendi ayarlarından bir tane oluşturun; sonra buradan açıp kapatabilirsiniz.", "Changing the guest network…": "Misafir ağı değiştiriliyor…", "Guest network is on": "Misafir ağı açık", "Guest network is off": "Misafir ağı kapalı", "Unknown guest network": "Misafir ağı bulunamadı", "The guest network could not be changed": "Misafir ağı değiştirilemedi", "Update available": "Güncelleme var", "Dashboard updates": "Pano güncellemeleri", "Check once a day": "Günde bir kez denetle", "The check asks GitHub for the version number. Nothing about your router is sent.": "Denetim, GitHub'dan yalnızca sürüm numarasını ister. Router'ınızla ilgili hiçbir bilgi gönderilmez.", "Update": "Güncelle", "Check now": "Şimdi denetle", "Checking…": "Denetleniyor…", "Updating the dashboard…": "Pano güncelleniyor…", "Updated. Reload the page.": "Güncellendi. Sayfayı yenileyin.", "A new version is available": "Yeni bir sürüm var", "You have the latest version": "En güncel sürümü kullanıyorsunuz", "GitHub could not be reached": "GitHub'a ulaşılamadı", "Update checks are on": "Güncelleme denetimi açık", "Update checks are off": "Güncelleme denetimi kapalı", "The installer could not be downloaded": "Kurulum betiği indirilemedi", "The update failed. See /tmp/rtdash-update.log on the router.": "Güncelleme başarısız. Router'daki /tmp/rtdash-update.log dosyasına bakın.", "Problem report": "Sorun raporu", "Collects the model, firmware, Wi-Fi radios and missing tools for a bug report. It holds no network names, addresses, device names or passwords.": "Hata bildirimi için modeli, firmware'i, Wi-Fi radyolarını ve eksik araçları toplar. Ağ adı, adres, cihaz adı veya şifre içermez.", "Create report": "Rapor oluştur", "Collecting…": "Toplanıyor…", "Report ready": "Rapor hazır", "Copy": "Kopyala", "Open a GitHub issue": "GitHub'da sorun bildir", "Report copied": "Rapor kopyalandı", "Press Ctrl+C or Cmd+C to copy": "Kopyalamak için Ctrl+C veya Cmd+C'ye basın", "The report could not be read. Try again.": "Rapor okunamadı. Tekrar deneyin.", "Off": "Kapalı", "Does the bypass work?": "Atlatma çalışıyor mu?", "Not tested yet.": "Henüz denenmedi.", "The test sites open.": "Test siteleri açılıyor.", "The test sites do not open.": "Test siteleri açılmıyor.", "The internet is unreachable.": "İnternete ulaşılamıyor.", "No answer": "Yanıt yok", "Remove": "Kaldır", "Add test site": "Test sitesi ekle", "Test now": "Şimdi test et", "Testing the sites…": "Siteler deneniyor…", "Test site": "Test sitesi", "The router opens these sites every five minutes. If none opens, Zapret is restarted once, then you get a phone notification. A stopped process or missing firewall rules are put back within a minute.": "Router bu siteleri beş dakikada bir açmayı dener. Hiçbiri açılmazsa Zapret bir kez yeniden başlatılır, sonra telefonunuza bildirim gelir. Durmuş program veya silinmiş güvenlik duvarı kuralları bir dakika içinde geri getirilir.", "Strategy": "Strateji", "Fake with MD5 signature (Superonline)": "MD5 imzalı sahte paket (Superonline)", "Fake packet, short TTL": "Sahte paket, kısa TTL", "Fake split, short TTL": "Sahte bölme, kısa TTL", "Multi split": "Çoklu bölme", "The new method is tried on the test sites. If they do not open, the old one comes back by itself. Connections can stall for a few seconds.": "Yeni yöntem test sitelerinde denenir. Açılmazlarsa eskisi kendiliğinden geri gelir. Bağlantılar birkaç saniye takılabilir.", "Try and apply": "Dene ve uygula", "Trying the strategy…": "Strateji deneniyor…", "Try this strategy? Zapret restarts. If the test sites do not open, the old strategy comes back.": "Bu strateji denensin mi? Zapret yeniden başlar. Test siteleri açılmazsa eski strateji geri gelir.", "Zapret had stopped and was started again": "Zapret durmuştu, yeniden başlatıldı", "Firewall rules were missing and were put back": "Güvenlik duvarı kuralları silinmişti, geri eklendi", "The test sites did not open, Zapret was restarted": "Test siteleri açılmadı, Zapret yeniden başlatıldı", "The test sites still do not open": "Test siteleri hâlâ açılmıyor", "The test sites open again": "Test siteleri yeniden açılıyor", "The strategy was changed": "Strateji değiştirildi", "Test finished: the sites open": "Test bitti: siteler açılıyor", "Test finished: the sites do not open": "Test bitti: siteler açılmıyor", "Test finished: the internet is unreachable": "Test bitti: internete ulaşılamıyor", "Test sites saved": "Test siteleri kaydedildi", "Five test sites are enough": "Beş test sitesi yeterli", "Keep at least one test site": "En az bir test sitesi kalmalı", "Strategy changed and the test sites open": "Strateji değişti, test siteleri açılıyor", "The test sites did not open, so the old strategy was restored": "Test siteleri açılmadı, eski strateji geri yüklendi", "Start Zapret first": "Önce Zapret'i başlatın", "Wait for blockcheck to finish": "Blockcheck'in bitmesini bekleyin", "Zapret is busy, try again": "Zapret meşgul, tekrar deneyin", "Zapret stops running or stops working (also when you stop it yourself)": "Zapret durursa veya işe yaramazsa (kendiniz durdurduğunuzda da)", "Custom strategies and blockcheck are on the Zapret page of the stock interface. Changing the scope restarts Zapret for a few seconds.": "Özel stratejiler ve blockcheck, klasik arayüzün Zapret sayfasındadır. Kapsam değişince Zapret birkaç saniyeliğine yeniden başlar.", "Encrypt queries (DNS over TLS)": "Sorguları şifrele (DNS over TLS)", "Encrypted queries cannot be read or changed by your provider. Works with Google, Cloudflare and Quad9.": "Şifreli sorguları sağlayıcınız okuyamaz ve değiştiremez. Google, Cloudflare ve Quad9 ile çalışır.", "This firmware cannot encrypt DNS": "Bu firmware DNS şifreleyemiyor", "Encrypted DNS works with Google, Cloudflare or Quad9": "Şifreli DNS Google, Cloudflare veya Quad9 ile çalışır", "Encrypted DNS did not answer, so it was turned off again": "Şifreli DNS yanıt vermedi, tekrar kapatıldı", "CAKE can keep ping low during uploads, but traffic handled by hardware acceleration skips it. On many routers this limit then has little or no effect.": "CAKE yükleme sırasında pingi düşük tutabilir, ancak donanım hızlandırmadan geçen trafik CAKE'e uğramaz. Birçok router'da bu sınırın etkisi çok azdır veya hiç yoktur."};
  const RULES = [["^Paused until (.+)$", "$1 saatine kadar duraklatıldı"], ["^(\\d+) outages? in 30 days$", "30 günde $1 kesinti"], ["^(\\d+) min$", "$1 dk"], ["^(\\d+) h (\\d+) min$", "$1 sa $2 dk"], ["^Turn the guest network “(.+)” off\\? Wi-Fi restarts, so wireless devices drop for a moment\\.$", "“$1” misafir ağı kapatılsın mı? Wi-Fi yeniden başlar, kablosuz cihazların bağlantısı kısa süre kopar."], ["^Turn the guest network “(.+)” on\\? Wi-Fi restarts, so wireless devices drop for a moment\\.$", "“$1” misafir ağı açılsın mı? Wi-Fi yeniden başlar, kablosuz cihazların bağlantısı kısa süre kopar."], ["^Update the dashboard to (\\S+)\\? It takes about a minute\\.$", "Pano $1 sürümüne güncellensin mi? Yaklaşık bir dakika sürer."], ["^Version (\\S+) is available$", "$1 sürümü hazır"], ["^Version (\\S+)$", "Sürüm $1"], ["^Daily at (\\d\\d:\\d\\d) · (\\d+) copies on (.+)$", "Her gün $1 · $3 üzerinde $2 kopya"], ["^No schedule · (\\d+) copies on (.+)$", "Zamanlama yok · $2 üzerinde $1 kopya"], ["^New firmware is available: (.+)$", "Yeni firmware var: $1"], ["^(On|Connected|Connecting|Not connected|Error) · (\\d+) connected$", "@@$1@@ · $2 bağlı"], ["^(OpenVPN|WireGuard) client (\\d)$", "$1 istemci $2"], ["^(OpenVPN|WireGuard) server (\\d)$", "$1 sunucu $2"], ["^(.+?)  \\((\\d)\\)$", "@@$1@@ ($2)"], ["^Device ([↑↓])$", "Cihaz $1"], ["^-(\\d+) h$", "-$1 sa"], ["^-(\\d+) d$", "-$1 gün"], ["^(Overview|Wi-Fi|Devices|History|Zapret|Settings|Classic settings) · (.+)$", "@@$1@@ · $2"], ["^(\\d+) devices? online\\.$", "$1 cihaz çevrimiçi."], ["^(\\d+) bands? broadcasting, (\\d+) wireless clients? connected\\.$", "$1 bant yayında, $2 kablosuz istemci bağlı."], ["^Showing (\\d+) of (\\d+)$", "$2 cihazdan $1 tanesi gösteriliyor"], ["^Last seen (.+?) · (.+)$", "Son görülme: @@$1@@ · $2"], ["^(\\d+) min ago$", "$1 dk önce"], ["^(\\d+) h ago$", "$1 sa önce"], ["^(\\d+) d ago$", "$1 gün önce"], ["^Daily at (\\d\\d:\\d\\d) · (\\d+) copies on (.+)$", "Her gün $1 · $3 üzerinde $2 kopya"], ["^Daily at (\\d\\d:\\d\\d)$", "Her gün $1"], ["^copies on (.+)$", "kopya · $1"], ["^peak (.+)$", "tepe $1"], ["^last (\\d+) s$", "son $1 sn"], ["^−(\\d+) ?s$", "−$1 sn"], ["^−(\\d+) ?h$", "−$1 sa"], ["^−(\\d+) ?d$", "−$1 gün"], ["^Channel (\\d+) · (\\d+) MHz$", "Kanal $1 · $2 MHz"], ["^Channel (\\d+)$", "Kanal $1"], ["^Backup saved to (.+)$", "Yedek $1 üzerine kaydedildi"], ["^Copied (.+)$", "Kopyalandı: $1"], ["^No devices match “(.*)”\\.$", "“$1” ile eşleşen cihaz yok."], ["^(\\d+) wireless$", "$1 kablosuz"], ["^Switch to (.+)\\? All Wi-Fi devices disconnect for up to two minutes\\.$", "$1 kanalına geçilsin mi? Tüm Wi-Fi cihazlarının bağlantısı en fazla iki dakika kesilir."], ["^Block internet for (.+)\\? If this is the device you are using now, it loses internet too \\(this page keeps working\\)\\.$", "$1 için internet engellensin mi? Şu an kullandığınız cihaz bu cihazsa onun interneti de kesilir (bu sayfa çalışmaya devam eder)."], ["^Open port (\\d+) to the whole internet and send it to (.+)\\?$", "$1 portu tüm internete açılıp $2 cihazına yönlendirilsin mi?"], ["^Unblock (.+)$", "$1 engelini kaldır"], ["^Remove (.+) from the list\\?$", "$1 listeden kaldırılsın mı?"], ["^(.+) is already in the list$", "$1 zaten listede"], ["^(.+) is not in the list$", "$1 listede yok"], ["^Remove (.+)$", "$1 öğesini kaldır"], ["^↓ (.+) · ↑ (.+) Mbps · (.+) ms$", "↓ $1 · ↑ $2 Mbps · $3 ms"], ["^Switch to (.+)$", "$1 seçeneğine geç"]].map(([re, to]) => [new RegExp(re), to]);
  const tr = text => {
    const core = text.trim();
    if (!core) return text;
    let out = DICT[core];
    if (out === undefined) for (const [re, to] of RULES) if (re.test(core)) { out = core.replace(re, to).replace(/@@(.+?)@@/, (m, inner) => tr(inner)); break; }
    return out === undefined ? text : text.replace(core, () => out);
  };
  window.rtTr = tr;
  window.confirm = (orig => msg => orig.call(window, tr(String(msg))))(window.confirm);
  window.alert = (orig => msg => orig.call(window, tr(String(msg))))(window.alert);

  const ATTRS = ['title', 'aria-label', 'placeholder'];
  const fixNode = node => {
    if (node.nodeType === 3) {
      if (node.parentElement && node.parentElement.closest('script,style,textarea,.logv')) return;
      const next = tr(node.nodeValue);
      if (next !== node.nodeValue) node.nodeValue = next;
    } else if (node.nodeType === 1) {
      if (node.closest('.logv')) return;
      ATTRS.forEach(a => { const v = node.getAttribute(a); if (v) { const next = tr(v); if (next !== v) node.setAttribute(a, next); } });
      node.childNodes.forEach(fixNode);
    }
  };
  const observer = new MutationObserver(list => {
    observer.disconnect();
    list.forEach(m => {
      if (m.type === 'characterData') fixNode(m.target);
      else if (m.type === 'attributes') fixNode(m.target);
      else m.addedNodes.forEach(fixNode);
    });
    observer.observe(document.body, config);
  });
  const config = { childList: true, subtree: true, characterData: true, attributes: true, attributeFilter: ATTRS };
  fixNode(document.body);
  document.title = tr(document.title);
  new MutationObserver(() => { const next = tr(document.title); if (next !== document.title) document.title = next; }).observe(document.querySelector('title'), { childList: true });
  observer.observe(document.body, config);
})();
</script>
</body>
</html>
