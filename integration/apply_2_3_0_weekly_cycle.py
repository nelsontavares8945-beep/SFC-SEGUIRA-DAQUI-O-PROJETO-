from __future__ import annotations

import re
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / '.scratch-decode' / 'v2.2.4-qa12'
OUT = ROOT / '.scratch-decode' / 'v2.3.0-weekly-candidate'

CSS = r'''
/* SFC26 2.3.0 — encaixe landscape para 1512x720 e telas menores */
.sfc-week-card,.sfc-week-card *{box-sizing:border-box}
.sfc-week-card{max-width:1360px;margin:0 auto 12px;padding:14px 16px;color:#f3f0e3;border:1px solid rgba(231,193,111,.55);border-radius:14px;background:radial-gradient(800px 280px at 90% 0%,rgba(191,157,88,.12),transparent 65%),linear-gradient(135deg,#0b211f,#13362f 62%,#1b3029);box-shadow:0 12px 30px rgba(0,0,0,.28)}
.sfc-week-top{display:flex;align-items:flex-start;justify-content:space-between;gap:12px;flex-wrap:wrap}.sfc-week-eyebrow{color:#e8c779;font-size:10px;font-weight:900;letter-spacing:.16em}.sfc-week-title{margin:3px 0 2px;font-size:clamp(17px,2vw,23px);line-height:1.15;color:#fff7e5}.sfc-week-caption{margin:0;color:#c8d4ca;font-size:12px;line-height:1.4}.sfc-week-count{align-self:center;white-space:nowrap;padding:7px 10px;border:1px solid rgba(231,193,111,.42);border-radius:999px;background:#081c19;color:#f2d58f;font-size:11px;font-weight:800}
.sfc-week-track{display:grid;grid-template-columns:repeat(7,minmax(0,1fr));gap:6px;margin:13px 0 10px}.sfc-week-day{min-width:0;padding:7px 5px;text-align:center;border:1px solid rgba(220,229,207,.14);border-radius:9px;background:rgba(5,18,17,.45);color:#bdc9bf}.sfc-week-day b{display:block;color:#e8eee4;font-size:12px}.sfc-week-day span{display:block;margin-top:2px;font-size:10px;text-transform:capitalize}.sfc-week-day.is-done{background:#164434;border-color:#3a9b67;color:#d5f3d9}.sfc-week-day.is-done b{color:#e1ffe5}.sfc-week-day.is-today{border-color:#e6c46f;background:linear-gradient(145deg,#4d4324,#273421);box-shadow:0 0 0 1px rgba(230,196,111,.18)}.sfc-week-day.is-today b{color:#ffdf8e}.sfc-week-day.is-match{border-color:#dcbb6c;background:linear-gradient(145deg,#453819,#322f20)}.sfc-week-day.is-match b{color:#ffe19a}.sfc-week-meta{display:flex;align-items:center;justify-content:space-between;gap:8px;flex-wrap:wrap;margin:8px 0;color:#d7dfd5;font-size:11px}.sfc-week-meter{height:6px;flex:1 1 150px;max-width:280px;overflow:hidden;border-radius:999px;background:#091714}.sfc-week-meter i{display:block;height:100%;border-radius:inherit;background:linear-gradient(90deg,#58c78a,#dfc36e)}.sfc-week-actions{display:flex;gap:8px;flex-wrap:wrap;margin-top:10px}.sfc-week-card button{min-height:38px;padding:8px 12px;border:1px solid #c9a95f;border-radius:9px;background:linear-gradient(135deg,#e3c779,#c5a357);color:#18231d;font-weight:850;line-height:1.2;cursor:pointer}.sfc-week-card button.secondary{border-color:rgba(221,231,211,.32);background:#1b3028;color:#edf1e5}.sfc-week-card button:disabled{opacity:.5;cursor:not-allowed}.sfc-week-note{margin:8px 0 0;color:#c7d4cb;font-size:11px;line-height:1.45}.sfc-week-badge{display:inline-flex;align-items:center;gap:5px;padding:4px 8px;border-radius:999px;background:rgba(8,18,16,.62);color:#e6d29c;font-size:10px;font-weight:800}
@media (orientation:landscape) and (max-height:820px){
 html:not([data-screen="match"]) #app>main.wrap{padding:8px clamp(10px,1.4vw,22px) 14px!important}
 .hero{min-height:0!important;padding-block:clamp(12px,2.6dvh,26px)!important}
 .hero h1{font-size:clamp(24px,4.5dvh,38px)!important;line-height:1.06!important}
 .field{min-height:clamp(235px,49dvh,360px)!important;padding:clamp(8px,1.3vw,14px)!important;gap:6px!important}
 .pitch{min-height:clamp(185px,35dvh,250px)!important}
 .career-shell{min-height:0!important;padding:6px!important}
 .career-head{min-height:42px!important;padding-block:4px!important}
 .hn-home{min-height:100dvh!important}
 .hn-content{min-height:0!important;padding-top:clamp(8px,1.5dvh,14px)!important;padding-bottom:calc(20px + env(safe-area-inset-bottom))!important}
 .hn-action{min-height:clamp(44px,8dvh,66px)!important;padding-block:6px!important}
 .hn-panel{top:3%!important;bottom:max(12%,env(safe-area-inset-bottom))!important;min-height:0!important}
 body:has(.sl-board) .sl-board{height:100dvh!important;min-height:0!important;overflow:hidden!important;grid-template-rows:minmax(48px,12dvh) minmax(0,1fr) minmax(72px,18dvh)!important}
 .sl-board .sl-field,.sl-board .sl-summary,.sl-board .sl-timing,.sl-board .sl-actions,.sl-board .sl-stats,.sl-board .sl-feed{min-height:0!important}
 .sl-board .sl-feed{max-height:none!important;overflow:auto!important}
 .sl-board .sl-actions .sl-controls button{min-height:clamp(32px,6.5dvh,46px)!important}
 .sl-board .sl-drawer{max-height:calc(100dvh - 100px)!important;overflow:auto!important}
}
@media (orientation:landscape) and (max-width:860px) and (max-height:820px){
 body:has(.sl-board) .sl-board{grid-template-rows: minmax(42px,11dvh) minmax(0,1fr) minmax(56px,14dvh) minmax(62px,16dvh)!important;gap:5px!important;padding:5px!important}
 .sfc-week-card{padding:10px 11px}.sfc-week-track{gap:4px}.sfc-week-day{padding:6px 3px}
}
@media (max-width:560px){.sfc-week-card{padding:10px}.sfc-week-track{overflow-x:auto;grid-template-columns:repeat(7,minmax(48px,1fr));padding-bottom:2px}.sfc-week-actions button{flex:1 1 145px}}
@media (prefers-reduced-motion:reduce){.sfc-week-card *{scroll-behavior:auto!important;transition:none!important;animation:none!important}}
'''

JS = r'''/* SFC26 2.3.0 — calendário diário, semana de preparação e treino com custo real */
(()=>{
 'use strict';
 if(window.SFC26WeekCycle?.version===1)return;
 const DAY=86400000,MAX_SESSIONS=3,PREP_DAYS=6;
 const validDate=x=>typeof x==='string'&&/^\d{4}-\d{2}-\d{2}$/.test(x)&&!Number.isNaN(Date.parse(x+'T00:00:00Z'))&&new Date(x+'T00:00:00Z').toISOString().slice(0,10)===x;
 const addDays=(x,n)=>validDate(x)?new Date(Date.parse(x+'T00:00:00Z')+n*DAY).toISOString().slice(0,10):'2026-01-05';
 const escapeHtml=x=>String(x??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
 const fmtDate=x=>validDate(x)?new Intl.DateTimeFormat('pt-BR',{timeZone:'UTC',day:'2-digit',month:'short'}).format(new Date(x+'T12:00:00Z')):'—';
 const fmtWeekday=x=>validDate(x)?new Intl.DateTimeFormat('pt-BR',{timeZone:'UTC',weekday:'short'}).format(new Date(x+'T12:00:00Z')).replace('.',''):'—';
 const baseCalendarEnsure=window.SFC26CalendarDates?.ensure?.bind(window.SFC26CalendarDates);
 const matchDateFor=round=>{
   const api=window.SFC26CalendarDates;
   if(api?.dateFor){const d=api.dateFor(round);if(validDate(d))return d}
   const f=S?.fixtures?.[round];if(validDate(f?.calendarDate))return f.calendarDate;
   return addDays(S?.calendar?.anchorDate||'2026-01-05',round*7);
 };
 function ensureWeek(){
   if(!S||!Array.isArray(S.fixtures)||!Number.isInteger(S.round)||S.round<0||S.round>=S.fixtures.length)return null;
   if(baseCalendarEnsure)baseCalendarEnsure();
   let w=S.sfcWeek,valid=w&&w.version===1&&w.year===S.year&&w.round===S.round&&w.calendarOffset===6;
   if(!valid){
     const shifted=!!(w&&w.calendarOffset===6);
     if(!shifted){
       if(!S.calendar&&baseCalendarEnsure)baseCalendarEnsure();
       if(S.calendar&&validDate(S.calendar.anchorDate))S.calendar.anchorDate=addDays(S.calendar.anchorDate,6);
       if(baseCalendarEnsure)baseCalendarEnsure();
     }
     const matchDate=matchDateFor(S.round);
     const oldWeek=w&&w.version===1&&w.calendarOffset===6?w:null;
     const sessions=oldWeek&&Number.isInteger(oldWeek.sessions)?Math.max(0,Math.min(MAX_SESSIONS,oldWeek.sessions)):(S.trained===S.round?1:0);
     w=S.sfcWeek={version:1,year:S.year,round:S.round,calendarOffset:6,currentDate:addDays(matchDate,-PREP_DAYS),matchDate,sessions,trainedDates:[],restDates:[]};
   }
   const scheduled=matchDateFor(S.round);
   if(w.matchDate!==scheduled)w.matchDate=scheduled;
   if(!validDate(w.currentDate))w.currentDate=addDays(w.matchDate,-PREP_DAYS);
   const earliest=addDays(w.matchDate,-PREP_DAYS);
   if(w.currentDate<earliest)w.currentDate=earliest;
   if(w.currentDate>w.matchDate)w.currentDate=w.matchDate;
   if(!Array.isArray(w.trainedDates))w.trainedDates=[];
   if(!Array.isArray(w.restDates))w.restDates=[];
   w.sessions=Math.max(0,Math.min(MAX_SESSIONS,Number.isInteger(w.sessions)?w.sessions:0));
   if(S.calendar)S.calendar.currentDate=w.currentDate;
   return w;
 }
 function syncCurrentDate(){const w=ensureWeek();if(w&&S.calendar)S.calendar.currentDate=w.currentDate;return w}
 function dayDelta(a,b){return Math.max(0,Math.round((Date.parse(b+'T00:00:00Z')-Date.parse(a+'T00:00:00Z'))/DAY))}
 function advanceOneDay(){
   const w=ensureWeek();if(!w||S.match||w.currentDate>=w.matchDate)return false;
   w.currentDate=addDays(w.currentDate,1);if(S.calendar)S.calendar.currentDate=w.currentDate;return true;
 }
 function restToday(){
   const w=ensureWeek();if(!w||S.match)return;
   if(w.currentDate>=w.matchDate)return msg('Hoje é dia de jogo. A partida encerra a semana de preparação.');
   const date=w.currentDate;
   for(const p of S.roster||[]){if(!Number.isFinite(p.fitness))continue;p.fitness=Math.min(100,p.fitness+6)}
   w.restDates.push(date);advanceOneDay();
   notice='Recuperação concluída em '+fmtDate(date)+': o elenco ganhou até 6 pontos de condição. Próximo dia: '+fmtDate(w.currentDate)+'.';render();
 }
 function trainToday(){
   const w=ensureWeek();if(!w||S.match)return;
   if(w.currentDate>=w.matchDate)return msg('Hoje é dia de jogo. Não há treino antes da partida.');
   if(w.sessions>=MAX_SESSIONS)return msg('O limite de 3 sessões desta semana foi atingido. Use o dia para recuperação.');
   const api=window.SFCTreinoIndividual;
   if(!api||typeof api.applySession!=='function')return msg('O sistema de treinamento está indisponível.');
   const previous=S.trained;
   S.trained=S.round-1;
   let result;
   try{result=api.applySession()}catch(err){S.trained=previous;return msg('Não foi possível concluir o treino: '+(err?.message||'erro no sistema de treino.'))}
   if(!result?.success){S.trained=previous;return}
   const date=w.currentDate;w.sessions=Math.min(MAX_SESSIONS,w.sessions+1);w.trainedDates.push(date);
   S.trained=w.sessions>=MAX_SESSIONS?S.round:S.round-1;
   advanceOneDay();
   notice='Treino de '+fmtDate(date)+' concluído: '+result.trained+' atleta(s) participaram, '+result.grown+' evoluíram no OVR. Sessões na semana: '+w.sessions+'/'+MAX_SESSIONS+'. Próximo dia: '+fmtDate(w.currentDate)+'.';render();
 }
 function weekPanel(){
   if(!S||!Array.isArray(S.fixtures)||S.round>=S.fixtures.length)return '';
   const w=ensureWeek();if(!w)return '';
   const f=S.fixtures[S.round],g=fixture(),days=Array.from({length:7},(_,i)=>addDays(w.matchDate,i-PREP_DAYS)),done=dayDelta(days[0],w.currentDate),remaining=dayDelta(w.currentDate,w.matchDate),today=w.currentDate===w.matchDate;
   const opponent=g?(g[0]===S.club?g[1]:g[0]):'Folga da rodada';
   const matchLabel=g?(g[0]===S.club?'Em casa':'Fora de casa'):'Sem partida do clube';
   const items=days.map((d,i)=>{const state=d<w.currentDate?'is-done':d===w.currentDate?'is-today':'';const match=i===6?' is-match':'';return '<div class="sfc-week-day '+state+match+'"><b>'+(i===6?'JOGO':fmtDate(d))+'</b><span>'+(i===6?'dia marcado':fmtWeekday(d))+'</span></div>'}).join('');
   const intensity=window.SFCGestao?.state?.()?.intensidade||'Normal';
   const restButton='<button type="button" class="secondary" data-sfc-week-action="rest" '+(today?'disabled':'')+'>Recuperar e avançar um dia</button>';
   const trainButton='<button type="button" data-sfc-week-action="train" '+(today||w.sessions>=MAX_SESSIONS?'disabled':'')+'>Treinar hoje · '+w.sessions+'/'+MAX_SESSIONS+'</button>';
   const actions=today?'<span class="sfc-week-badge">DIA DO JOGO · '+escapeHtml(fmtDate(w.matchDate))+'</span>':restButton+trainButton+'<button type="button" class="secondary" data-go="tactics">Ajustar plano de treino</button>';
   return '<section class="sfc-week-card" aria-label="Semana de preparação para a partida"><div class="sfc-week-top"><div><div class="sfc-week-eyebrow">SEMANA DE JOGO · '+escapeHtml('RODADA '+(S.round+1))+'</div><h2 class="sfc-week-title">'+escapeHtml(opponent)+'</h2><p class="sfc-week-caption">'+escapeHtml(matchLabel)+' · partida marcada para '+escapeHtml(fmtDate(w.matchDate))+' · '+(today?'hoje':remaining+' dia(s) até o jogo')+'</p></div><span class="sfc-week-count">Treinos '+w.sessions+'/'+MAX_SESSIONS+'</span></div><div class="sfc-week-track" aria-label="Semana de preparação">'+items+'</div><div class="sfc-week-meta"><span>Dia '+Math.min(7,done+1)+' de 7</span><span class="sfc-week-meter" aria-hidden="true"><i style="width:'+Math.round(Math.min(7,done+1)/7*100)+'%"></i></span><span>Plano: '+escapeHtml(S.training||'Equilibrado')+' · '+escapeHtml(intensity)+'</span></div><div class="sfc-week-actions">'+actions+'</div><p class="sfc-week-note">Cada treino desenvolve o elenco, mas consome condição; recuperação devolve até 6 pontos. Escolha até 3 sessões entre o plano de treino e a partida.</p></section>';
 }
 const previousNextAction=typeof nextAction==='function'?nextAction:null;
 if(previousNextAction)nextAction=function(g){
   if(!S||S.match||S.round>=S.fixtures.length)return previousNextAction(g);
   const w=ensureWeek();if(!w)return previousNextAction(g);
   if(w.currentDate<w.matchDate)return '<span class="sfc-week-badge">PREPARAÇÃO · DIA '+(dayDelta(addDays(w.matchDate,-PREP_DAYS),w.currentDate)+1)+'/7</span>';
   return previousNextAction(g);
 };
 const previousDashboard=typeof dashboard==='function'?dashboard:null;
 if(previousDashboard)dashboard=function(){const html=previousDashboard.apply(this,arguments);return weekPanel()+html};
 const previousStart=typeof startMatch==='function'?startMatch:null;
 if(previousStart)startMatch=function(...args){
   if(S&&!S.match&&S.round<S.fixtures.length){const w=ensureWeek();if(w&&w.currentDate<w.matchDate)return msg('A partida está marcada para '+fmtDate(w.matchDate)+'. Avance os dias de preparação antes de jogar.');if(w){w.currentDate=w.matchDate;if(S.calendar)S.calendar.currentDate=w.currentDate}}
   return previousStart.apply(this,args);
 };
 const previousAdvance=typeof advance==='function'?advance:null;
 if(previousAdvance)advance=function(...args){const before=S?.round,result=previousAdvance.apply(this,args);if(S&&S.round!==before){ensureWeek()}return result};
 const previousSeason=typeof nextSeason==='function'?nextSeason:null;
 if(previousSeason)nextSeason=function(...args){const before=S?.year,result=previousSeason.apply(this,args);if(S&&S.year!==before)ensureWeek();return result};
 const previousCreate=typeof create==='function'?create:null;
 if(previousCreate)create=function(...args){const before=S,result=previousCreate.apply(this,args);if(S&&S!==before)ensureWeek();return result};
 const previousLoad=typeof load==='function'?load:null;
 if(previousLoad)load=function(...args){const before=S,result=previousLoad.apply(this,args);if(S&&S!==before){ensureWeek();render()}return result};
 const api=window.SFC26CalendarDates;
 if(api&&baseCalendarEnsure){api.ensure=function(...args){const changed=baseCalendarEnsure(...args);const w=ensureWeek();if(w&&S.calendar)S.calendar.currentDate=w.currentDate;return changed}};
 const weekAction=ev=>{
   const target=ev.target?.closest?.('[data-sfc-week-action]');if(!target)return;
   ev.preventDefault();ev.stopPropagation();ev.stopImmediatePropagation();
   if(target.disabled)return;
   if(target.dataset.sfcWeekAction==='rest')restToday();else if(target.dataset.sfcWeekAction==='train')trainToday();
 };
 window.addEventListener('click',weekAction,true);
	 window.addEventListener('click',ev=>{
	   const b=ev.target?.closest?.('button[data-act]');if(!b||!S)return;
	   if(b.dataset.act==='train'){ev.preventDefault();ev.stopPropagation();ev.stopImmediatePropagation();trainToday();return}
	   if(b.dataset.act==='bye'&&!S.match&&S.round<S.fixtures.length){
	     const w=ensureWeek();if(w&&w.currentDate<w.matchDate){ev.preventDefault();ev.stopPropagation();ev.stopImmediatePropagation();restToday()}
	   }
	 },true);
	 window.SFC26WeekCycle={version:1,maxSessions:MAX_SESSIONS,ensure:ensureWeek,status:()=>{const w=ensureWeek();return w?{year:w.year,round:w.round,currentDate:w.currentDate,matchDate:w.matchDate,trainingSessions:w.sessions,daysRemaining:dayDelta(w.currentDate,w.matchDate)}:null},trainToday,restToday};
 if(S)ensureWeek();
})();
'''


def main() -> None:
    if not BASE.is_dir():
        raise SystemExit(f'Base não encontrada: {BASE}')
    if OUT.exists():
        raise SystemExit(f'O destino já existe; não será sobrescrito: {OUT}')
    shutil.copytree(BASE, OUT)
    html_path = OUT / 'assets' / 'index.html'
    html = html_path.read_text(encoding='utf-8')
    marker = 'SFC26_WEEK_CYCLE_230'
    if marker in html:
        raise SystemExit('O patch semanal já está presente.')
    old_snapshots = "function snapshots(m){let own=profile(m.lineup.map(get),S.tactic,S.instructions),opp=cpuProfile(m.home===S.club?m.away:m.home);return m.home===S.club?{home:own,away:opp}:{home:opp,away:own}}"
    new_snapshots = """function snapshots(m){
 let own=profile(m.lineup.map(get),S.tactic,S.instructions),name=m.home===S.club?m.away:m.home,base=cpuProfile(name),tactic=base.tactic,instructions={...base.instructions};
 // A IA contraplana usando apenas tática/instruções; atributos e ratings dos elencos não recebem bônus ocultos.
 if(own.tactic==='Ofensiva'){tactic='Defensiva';instructions={pressao:'Baixa',ritmo:'Rápido',estilo:'Direto'}}
 else if(own.tactic==='Defensiva'){tactic='Ofensiva';instructions={pressao:'Alta',ritmo:'Rápido',estilo:'Direto'}}
 else {tactic=tactic==='Equilibrada'?'Ofensiva':'Equilibrada';instructions={pressao:own.instructions.pressao==='Alta'?'Baixa':'Alta',ritmo:'Rápido',estilo:own.instructions.estilo==='Posse'?'Direto':'Posse'}}
 let opp=profile(base.players,tactic,instructions);return m.home===S.club?{home:own,away:opp}:{home:opp,away:own}}
"""
    if old_snapshots not in html:
        raise SystemExit('Não foi possível encontrar a função de snapshots V2 esperada; base mantida intacta.')
    html = html.replace(old_snapshots, new_snapshots, 1)
    html = html.rstrip() + '\n<style id="sfc26-week-cycle-230">\n' + CSS + '\n</style>\n<script id="SFC26_WEEK_CYCLE_230">\n' + JS + '\n</script>\n'
    html_path.write_text(html, encoding='utf-8')

    yml = OUT / 'apktool.yml'
    config = yml.read_text(encoding='utf-8')
    config = re.sub(r"versionCode: '[^']+'", "versionCode: '21'", config)
    config = re.sub(r'versionName: .*', 'versionName: 2.3.0', config)
    yml.write_text(config, encoding='utf-8')

    print(f'Fonte candidata: {OUT}')
    print(f'HTML atualizado: {html_path} ({html_path.stat().st_size:,} bytes)')
    print('Versão configurada: 2.3.0 (versionCode 21)')


if __name__ == '__main__':
    main()
