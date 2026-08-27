<%@ Page Language="C#" %>
<%-- 탄력근로 신청 시스템 · SharePoint 문서 라이브러리 업로드용 --%>
<%-- .html 로 올리면 미리보기 창에 갇히므로 .aspx 로 업로드해 주세요 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>탄력적 근로시간제 신청 시스템</title>
<style>
/* ============================================================
   탄력적 근로시간제 신청 시스템 — 단일 파일 / 외부 의존성 0
   ============================================================ */
:root{
  --bg:#FAF7F2; --card:#FFFFFF; --ink:#2B2118; --ink2:#6B5B4B; --ink3:#9A8B7A;
  --line:#EFE6D8; --line2:#E4D8C4;
  --gold:#F2A900; --gold-d:#D18F00; --gold-soft:#FFF9EC; --gold-line:#F3D79A;
  --brown:#463628; --brown2:#5C4938;
  --green:#0EA371; --green-bg:#ECFDF5; --green-line:#8EE0BF;
  --red:#DC2743; --red-bg:#FEF3F4; --red-line:#F5C2C9;
  --pink-bg:#FDF1F5;
  --r:14px; --sh:0 1px 2px rgba(70,54,40,.05), 0 8px 24px -16px rgba(70,54,40,.18);
  --fs:14px;
}
*{box-sizing:border-box}
html,body{margin:0;padding:0}
body{
  background:var(--bg); color:var(--ink); font-size:var(--fs); line-height:1.55;
  font-family:"Malgun Gothic","맑은 고딕","Apple SD Gothic Neo","Noto Sans KR",
              "Segoe UI",system-ui,-apple-system,sans-serif;
  -webkit-font-smoothing:antialiased;
}
button,input,select{font:inherit;color:inherit}
button{cursor:pointer}
a{color:inherit}
.hide{display:none !important}

/* ---------- 상단 네비 ---------- */
.nav{
  position:sticky;top:0;z-index:40;background:rgba(255,255,255,.92);
  backdrop-filter:blur(8px);border-bottom:1px solid var(--line);
}
.nav-in{max-width:1240px;margin:0 auto;padding:10px 20px;display:flex;align-items:center;gap:14px}
.brand{display:flex;align-items:center;gap:10px;min-width:0}
.brand-mark{
  width:34px;height:34px;border-radius:9px;flex:none;
  background:linear-gradient(150deg,#FFD873,#F2A900);
  display:grid;place-items:center;font-size:17px;
}
.brand-txt strong{display:block;font-size:14px;letter-spacing:-.2px}
.brand-txt span{display:block;font-size:11px;color:var(--ink3);margin-top:-2px}
.tabs{display:flex;gap:4px;margin-left:18px}
.tab{
  border:0;background:transparent;padding:8px 14px;border-radius:9px;font-size:13.5px;
  color:var(--ink2);display:flex;align-items:center;gap:6px;border-bottom:2px solid transparent;
}
.tab:hover{background:var(--gold-soft)}
.tab.on{color:var(--ink);font-weight:700;border-bottom-color:var(--gold);background:var(--gold-soft)}
.nav-sp{flex:1}
.btn{
  border:1px solid var(--line2);background:#fff;border-radius:9px;padding:8px 13px;
  font-size:13px;display:inline-flex;align-items:center;gap:6px;white-space:nowrap;
}
.btn:hover{background:var(--gold-soft);border-color:var(--gold-line)}
.btn.gold{background:var(--gold);border-color:var(--gold);color:#3A2A12;font-weight:700}
.btn.gold:hover{background:var(--gold-d);border-color:var(--gold-d)}
.btn.dark{background:var(--brown);border-color:var(--brown);color:#fff;font-weight:700}
.btn.dark:hover{background:#2F2418}
.btn:disabled{opacity:.5;cursor:not-allowed}
.btn.ghost{border-color:var(--line);color:var(--ink2)}

/* ---------- 레이아웃 ---------- */
.wrap{max-width:1240px;margin:0 auto;padding:22px 20px 80px}
.page-head{display:flex;align-items:flex-start;gap:16px;flex-wrap:wrap;margin-bottom:18px}
.chips{display:flex;gap:6px;margin-bottom:8px}
.chip{font-size:11px;font-weight:700;padding:3px 9px;border-radius:999px;letter-spacing:.2px}
.chip.dark{background:var(--brown);color:#fff}
.chip.gold{background:var(--gold-soft);color:var(--gold-d);border:1px solid var(--gold-line)}
.chip.green{background:var(--green-bg);color:var(--green);border:1px solid var(--green-line)}
h1{font-size:26px;margin:0;letter-spacing:-.6px}
.sub{color:var(--ink3);font-size:12.5px;margin-top:4px}
.head-act{margin-left:auto;display:flex;gap:8px;flex-wrap:wrap}

.grid{display:grid;grid-template-columns:minmax(0,1fr) 330px;gap:18px;align-items:start}
@media(max-width:1080px){.grid{grid-template-columns:minmax(0,1fr)}}

.card{background:var(--card);border:1.5px solid var(--gold-line);border-radius:var(--r);
  box-shadow:var(--sh);margin-bottom:16px;overflow:hidden}
.card.plain{border-color:var(--line)}
.card-h{display:flex;align-items:center;gap:8px;padding:13px 18px;font-weight:700;font-size:14.5px;
  border-bottom:1px solid var(--line)}
.card-h .ic{font-size:15px}
.card-b{padding:18px}

/* ---------- 폼 ---------- */
.f-grid{display:grid;grid-template-columns:1fr 1fr;gap:14px 16px}
@media(max-width:620px){.f-grid{grid-template-columns:1fr}}
.field label{display:block;font-size:12px;color:var(--ink2);margin-bottom:5px;font-weight:600}
.req{color:var(--red);margin-left:2px}
.inp{
  width:100%;padding:9px 11px;border:1.5px solid var(--line2);border-radius:9px;background:#fff;
  transition:border-color .12s, box-shadow .12s;
}
.inp:focus{outline:0;border-color:var(--gold);box-shadow:0 0 0 3px rgba(242,169,0,.16)}
.inp.err{border-color:var(--red-line);background:var(--red-bg)}
select.inp{appearance:none;
  background-image:url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='11' height='7'><path d='M1 1l4.5 4.5L10 1' stroke='%236B5B4B' stroke-width='1.6' fill='none' stroke-linecap='round'/></svg>");
  background-repeat:no-repeat;background-position:right 11px center;padding-right:30px}
.chk{display:flex;align-items:flex-start;gap:9px;padding:11px 13px;background:#FCFAF6;
  border:1px solid var(--line);border-radius:10px;margin-top:14px;font-size:13px;cursor:pointer}
.chk input{margin-top:2px;accent-color:var(--gold);width:15px;height:15px;flex:none}
.hint{font-size:11.5px;color:var(--ink3);margin-top:5px}

.preset-row{display:flex;gap:8px}
.preset{flex:1;border:1.5px solid var(--line2);background:#fff;border-radius:9px;padding:9px 6px;
  font-size:13px;font-weight:600;color:var(--ink2);text-align:center}
.preset.on{background:var(--gold);border-color:var(--gold);color:#3A2A12}
.preset:disabled{opacity:.45;cursor:not-allowed}

.endbox{border:1.5px dashed var(--gold-line);background:var(--gold-soft);border-radius:10px;
  padding:11px 13px;display:flex;align-items:center;gap:10px;flex-wrap:wrap;min-height:44px}
.endbox.empty{border-color:var(--line2);background:#FCFAF6;color:var(--ink3);font-size:12.5px}
.endbox strong{font-size:15px}
.endbox.col{display:block;padding:11px 13px}
.prow{display:flex;align-items:center;gap:9px;flex-wrap:wrap;padding:5px 0;font-size:13.5px}
.prow + .prow{border-top:1px dashed var(--gold-line);margin-top:3px;padding-top:9px}
.ptag{background:var(--brown);color:#fff;font-size:11px;font-weight:800;padding:2px 9px;border-radius:999px;flex:none}
.ptag.t2{background:var(--gold-d)}
.parrow{color:var(--ink3)}
.pdays{font-size:11px;color:var(--ink3)}
.pedit{margin-left:auto;padding:4px 10px;font-size:11.5px}
.pgap{margin-top:8px;padding-top:8px;border-top:1px dashed var(--gold-line);
  font-size:11.5px;color:var(--ink2)}

/* ---------- 알림 패널 ---------- */
.alert{border-radius:var(--r);padding:14px 18px;margin-bottom:16px;border:1.5px solid;font-size:13px}
.alert.red{background:var(--red-bg);border-color:var(--red-line)}
.alert.green{background:var(--green-bg);border-color:var(--green-line)}
.alert-t{font-weight:700;display:flex;align-items:center;gap:7px;margin-bottom:7px}
.alert.red .alert-t{color:var(--red)}
.alert.green .alert-t{color:var(--green)}
.alert ul{margin:0;padding-left:19px}
.alert li{margin:3px 0;color:var(--ink2)}
.alert.red li{color:#A8283C}

/* ---------- 주차 카드 ---------- */
.wk{border:1px solid var(--line2);border-radius:12px;overflow:hidden;margin-bottom:14px;background:#fff}
.wk.locked{border-color:var(--green-line);box-shadow:0 0 0 2px rgba(14,163,113,.13)}
.wk-h{background:var(--brown);color:#fff;padding:10px 14px;display:flex;align-items:center;gap:9px;
  font-size:13px;font-weight:700}
.wk-h .rt{margin-left:auto;font-weight:600;font-size:12px;color:#E8DCCB}
.wk-h .rt b{color:var(--gold);font-size:13.5px;margin-left:5px}
.wk-badge{background:var(--green);color:#fff;font-size:10.5px;padding:2px 8px;border-radius:999px}

.row{display:grid;grid-template-columns:64px 1fr 1fr 1fr 96px 118px;gap:10px;align-items:center;
  padding:11px 14px;border-bottom:1px solid var(--line)}
@media(max-width:900px){
  .row{grid-template-columns:56px 1fr 1fr;grid-auto-rows:auto}
  .row .c-real{grid-column:2/3}.row .c-chk{grid-column:3/4}
}
.row:last-of-type{border-bottom:0}
.row.locked{background:var(--green-bg)}
.row.off{background:#FAFAF9}
.row.hol{background:var(--pink-bg)}
.row.bad{background:var(--red-bg)}
.daycell{display:flex;align-items:center;gap:8px}
.daydot{width:26px;height:26px;border-radius:50%;display:grid;place-items:center;font-size:12px;
  font-weight:700;background:var(--gold-soft);color:var(--ink2);flex:none}
.row.hol .daydot{background:#FBD5E1;color:#B03A5B}
.daycell small{display:block;font-size:11px;color:var(--ink3);line-height:1.25}
.daycell b{font-size:12.5px;font-weight:700}
.cl{font-size:11px;color:var(--ink3);display:block;margin-bottom:3px}
.sel{width:100%;padding:7px 9px;border:1.5px solid var(--line2);border-radius:8px;background:#fff;font-size:13px;
  appearance:none;background-image:url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='11' height='7'><path d='M1 1l4.5 4.5L10 1' stroke='%236B5B4B' stroke-width='1.6' fill='none' stroke-linecap='round'/></svg>");
  background-repeat:no-repeat;background-position:right 9px center;padding-right:26px}
.sel:focus{outline:0;border-color:var(--gold);box-shadow:0 0 0 3px rgba(242,169,0,.16)}
.sel:disabled{background:#F5F2ED;color:var(--ink3);cursor:not-allowed;background-image:none}
.realbox{border:1.5px solid var(--gold);background:var(--gold-soft);border-radius:8px;padding:6px 8px;
  text-align:center;font-weight:700;font-size:13.5px;color:var(--gold-d)}
.realbox.mute{border-color:var(--line2);background:#F5F2ED;color:var(--ink3);font-weight:600}
.realbox.bad{border-color:var(--red-line);background:#fff;color:var(--red)}
.c-chk{display:flex;flex-direction:column;gap:4px}
.mini{display:flex;align-items:center;gap:6px;font-size:11.5px;cursor:pointer;color:var(--ink2)}
.mini input{accent-color:var(--gold);width:14px;height:14px;margin:0}
.mini.hol{color:#C2416B}
.mini.hol input{accent-color:#DB2777}
.mini input:disabled{opacity:.55}
.mini input:disabled:checked{opacity:1}
.mini:has(input:checked){font-weight:700;color:var(--ink)}
.mini.hol:has(input:checked){color:#C2416B}
.wk-f{display:flex;align-items:center;gap:10px;padding:11px 14px;background:#FCFAF6;flex-wrap:wrap;
  border-top:1px solid var(--line)}
.wk-f .msg{font-size:11.5px;color:var(--ink3);display:flex;align-items:center;gap:6px}
.wk.locked .wk-f{background:var(--green-bg)}
.wk.locked .wk-f .msg{color:var(--green)}
.wk-btns{margin-left:auto;display:flex;gap:7px;flex-wrap:wrap}
.btn.lock{background:var(--gold);border-color:var(--gold);color:#3A2A12;font-weight:700}
.btn.unlock{background:#fff;border-color:var(--green-line);color:var(--green);font-weight:700}
.btn.reset{background:#fff;border-color:var(--line2);color:var(--ink2)}
.btn.reset:hover{background:#FDF3F4;border-color:var(--red-line);color:var(--red)}
.tbtn{background:transparent;border:1px solid rgba(255,255,255,.45);color:#fff;border-radius:7px;
  padding:3px 10px;font-size:12px;font-weight:700;margin-left:12px}
.tbtn:hover{background:rgba(255,255,255,.16)}
.hol-nm{color:#C2416B;font-weight:700}
.hol-nm.off{color:var(--ink3);font-weight:600;text-decoration:line-through}
.auto-tag{background:#FBD5E1;color:#B03A5B;font-size:9.5px;font-weight:700;padding:1px 5px;border-radius:4px}
.framebar{background:#4A2020;color:#FFE6E6;font-size:12.5px;padding:9px 20px;display:flex;
  align-items:center;gap:12px;flex-wrap:wrap;justify-content:center}
.framebar .btn{background:#fff;border-color:#fff;color:#4A2020;font-weight:700;padding:5px 12px;font-size:12px}
.envtbl{width:100%;border-collapse:collapse;font-size:11.5px}
.envtbl td{padding:5px 8px;border-bottom:1px solid #F2ECE2;vertical-align:top}
.envtbl td:first-child{color:var(--ink3);white-space:nowrap;width:110px}
.envtbl td:last-child{font-weight:600;word-break:break-all}
.uhead{display:flex;align-items:center;gap:10px;flex-wrap:wrap;margin:18px 0 10px;padding:9px 13px;
  background:linear-gradient(90deg,var(--gold-soft),#fff);border-left:4px solid var(--gold);border-radius:0 9px 9px 0}
.uhead .ux{font-size:13px;font-weight:800;color:var(--ink)}
.uhead .ud{font-size:11.5px;color:var(--ink3)}
.uhead .us{margin-left:auto;font-size:11.5px;font-weight:700;color:var(--gold-d)}
.uhead .us.ok{color:var(--green)}
/* 우측 게이지 블록 — 단위기간(2주)마다 동일한 형태로 세로 배치 */
.gnote{font-size:11.5px;color:var(--ink2);line-height:1.6;margin-bottom:10px}
.gblk.multi{border:1.5px solid var(--line2);border-radius:12px;padding:11px;margin-bottom:11px;background:#FDFBF7}
.gblk.multi .sum-box{margin-bottom:11px}
.ghead{display:flex;align-items:center;gap:7px;margin-bottom:9px}
.gtag{background:var(--brown);color:#fff;font-size:11.5px;font-weight:800;padding:3px 10px;border-radius:999px}
.gsub{font-size:10.5px;color:var(--ink3)}
.gst{margin-left:auto;font-size:10.5px;font-weight:700;padding:2px 8px;border-radius:999px;
  background:var(--gold-soft);color:var(--gold-d);border:1px solid var(--gold-line)}
.gst.ok  {background:var(--green-bg);color:var(--green);border-color:var(--green-line)}
.gst.over{background:var(--red-bg);color:var(--red);border-color:var(--red-line)}
.gblk .k{font-size:11.5px;color:var(--ink3)}
.gblk .v{font-size:19px;font-weight:800}
.gblk .v.gold{color:var(--gold-d)}
.gtot{display:flex;align-items:baseline;font-size:12px;color:var(--ink2);padding:9px 12px;margin-bottom:13px;
  border:1px dashed var(--line2);border-radius:10px}
.gtot b{margin-left:auto;font-size:14px;font-weight:800;color:var(--gold-d)}
.gtot b.ok{color:var(--green)} .gtot b.over{color:var(--red)}
.empty-note{padding:34px 18px;text-align:center;color:var(--ink3);font-size:13px;
  border:1px dashed var(--line2);border-radius:12px;background:#FCFAF6}

/* ---------- 우측 요약 ---------- */
.side{position:sticky;top:70px}
@media(max-width:1080px){.side{position:static}}
.sum-box{border:1.5px solid var(--gold-line);background:var(--gold-soft);border-radius:11px;padding:13px;margin-bottom:13px}
.sum-box .lb{display:flex;justify-content:space-between;font-size:11.5px;color:var(--ink2)}
.big{font-size:30px;font-weight:800;letter-spacing:-1px;line-height:1.15;margin-top:2px}
.big span{font-size:14px;font-weight:600;margin-left:3px}
.note{font-size:11px;color:var(--ink2);margin-top:8px;display:flex;gap:6px;line-height:1.5}
.note.warn{color:#B03A5B;font-weight:600}
.bar{height:8px;border-radius:99px;background:#EFE6D8;overflow:hidden;margin:7px 0 9px}
.bar i{display:block;height:100%;border-radius:99px;background:linear-gradient(90deg,var(--gold),var(--brown));
  transition:width .25s}
.bar.over i{background:linear-gradient(90deg,#F87171,var(--red))}
.bar.done i{background:linear-gradient(90deg,var(--gold),var(--green))}
.kv{display:flex;justify-content:space-between;align-items:baseline}
.kv .k{font-size:11.5px;color:var(--ink3)}
.kv .v{font-size:19px;font-weight:800}
.kv .v.gold{color:var(--gold-d)}
.flag{font-size:11.5px;padding:8px 10px;border-radius:8px;margin-top:8px;display:flex;gap:6px;line-height:1.5}
.flag.warn{background:var(--gold-soft);border:1px solid var(--gold-line);color:#8A6400}
.flag.bad{background:var(--red-bg);border:1px solid var(--red-line);color:#A8283C;font-weight:600}
.wkstat{border:1px solid var(--line);border-radius:11px;padding:12px 13px;margin-bottom:13px}
.wkstat h4{margin:0 0 8px;font-size:12.5px;display:flex;align-items:center;gap:6px}
.wkstat .r{display:flex;align-items:center;gap:7px;font-size:12px;padding:3px 0}
.dot{width:7px;height:7px;border-radius:50%;background:#D6C9B6;flex:none}
.dot.on{background:var(--green)}
.wkstat .r .nm{color:var(--ink2)}
.wkstat .r .st{margin-left:auto;font-size:11.5px;color:var(--ink3)}
.wkstat .r .st.on{color:var(--green);font-weight:700}
.wkstat .tot{border-top:1px dashed var(--line2);margin-top:8px;padding-top:8px;display:flex;font-size:12px}
.wkstat .tot b{margin-left:auto;color:var(--gold-d)}
.wkstat .tot b.ok{color:var(--green)}
.stat4{display:grid;grid-template-columns:1fr 1fr;gap:9px;margin-bottom:13px}
.st-c{border:1px solid var(--line);border-radius:10px;padding:9px 11px}
.st-c .k{font-size:11px;color:var(--ink3)}
.st-c .v{font-size:16px;font-weight:800;margin-top:1px}
.st-c .v.red{color:var(--red)}
.meta-r{display:flex;justify-content:space-between;font-size:11.5px;color:var(--ink2);padding:3px 0}
.meta-r b{font-weight:600}
.side-act{display:flex;flex-direction:column;gap:8px;margin-top:12px}
.side-act .btn{justify-content:center;padding:11px}

/* ---------- 모달 ---------- */
.mask{position:fixed;inset:0;background:rgba(43,33,24,.5);z-index:60;display:flex;
  align-items:flex-start;justify-content:center;padding:24px 16px;overflow:auto}
.modal{background:#fff;border-radius:var(--r);max-width:880px;width:100%;box-shadow:0 24px 70px -20px rgba(0,0,0,.4)}
.modal-h{display:flex;align-items:center;gap:10px;padding:12px 18px;border-bottom:1px solid var(--line);
  position:sticky;top:0;background:#fff;border-radius:var(--r) var(--r) 0 0;z-index:2}
.modal-h .t{font-size:13.5px;font-weight:700;display:flex;align-items:center;gap:7px}
.modal-h .sp{flex:1}

/* ---------- 신청서(미리보기 = 인쇄본) ---------- */
.doc{padding:34px 38px;border-top:5px solid var(--gold);border-bottom:5px solid var(--gold);margin:14px}
.doc .co{font-size:12px;font-weight:700;color:var(--ink2);letter-spacing:.3px}
.doc h2{font-size:23px;margin:6px 0 14px;letter-spacing:-.6px;padding-bottom:14px;border-bottom:2px solid var(--ink)}
.doc-meta{display:grid;grid-template-columns:1fr 1fr;gap:14px;margin-bottom:16px}
.doc-meta .k{font-size:11px;color:var(--ink3);margin-bottom:3px}
.doc-meta .v{font-size:14px;font-weight:700}
.doc-meta .v small{display:block;font-size:11.5px;font-weight:500;color:var(--ink2);margin-top:2px}
.doc-tot{background:var(--gold-soft);border-radius:10px;padding:13px 16px;margin-bottom:20px}
.doc-tot .k{font-size:11px;color:var(--ink2)}
.doc-tot .v{font-size:26px;font-weight:800;color:var(--gold-d);letter-spacing:-.8px}
.doc-tot .v span{font-size:14px;color:var(--ink);margin-left:3px}
.blk-h{display:flex;align-items:baseline;margin:16px 0 7px}
.blk-h .n{font-size:13.5px;font-weight:700}
.blk-h .d{font-size:11px;color:var(--ink3);margin-left:7px}
.blk-h .s{margin-left:auto;font-size:11.5px;color:var(--ink2)}
.blk-h .s b{color:var(--gold-d);font-size:13px}
table.dt{width:100%;border-collapse:collapse;font-size:12px}
table.dt th{background:#F7F1E6;color:var(--ink2);font-weight:700;font-size:11px;padding:7px 8px;
  text-align:left;border-bottom:1px solid var(--line2)}
table.dt td{padding:7px 8px;border-bottom:1px solid #F2ECE2}
table.dt tr.dim td{color:var(--ink3)}
table.dt td.rmk{font-weight:700}
table.dt td.b{font-weight:700}
/* 비고 색상 — 자체휴무 초록 / 법정공휴일 빨강 / 주말 회색 */
table.dt tr.r-off{background:#F2FBF7}
table.dt tr.r-hol{background:#FEF3F6}
table.dt td.rmk.c-off{color:#0EA371}
table.dt td.rmk.c-hol{color:#DC2743}
table.dt td.rmk.c-wk {color:#9A8B7A;font-weight:600}
.rmk-key{display:flex;gap:14px;flex-wrap:wrap;font-size:11px;color:var(--ink2);margin:10px 0 2px}
.rmk-key span{display:flex;align-items:center;gap:5px}
.rmk-key i{width:9px;height:9px;border-radius:3px;display:inline-block}
.doc-f{margin-top:22px;padding-top:12px;border-top:1px solid var(--line);font-size:10.5px;color:var(--ink3)}

/* ---------- 운영 기준 ---------- */
.two{display:grid;grid-template-columns:1fr 1fr;gap:16px}
@media(max-width:820px){.two{grid-template-columns:1fr}}
.proc{display:grid;grid-template-columns:1fr 34px 1fr;gap:10px;align-items:center}
@media(max-width:760px){.proc{grid-template-columns:1fr}.proc .arrow{transform:rotate(90deg);margin:0 auto}}
.proc-c{border:1px solid var(--line2);border-radius:12px;padding:15px;background:#FCFAF6;height:100%}
.proc-n{display:inline-flex;align-items:center;gap:7px;font-size:11.5px;font-weight:700;margin-bottom:9px}
.proc-n i{width:21px;height:21px;border-radius:50%;background:var(--gold);color:#3A2A12;display:grid;
  place-items:center;font-style:normal;font-size:11.5px}
.proc-c.b2 .proc-n i{background:var(--brown);color:#fff}
.proc-c h4{margin:0 0 8px;font-size:13.5px}
.proc-c ul{margin:0;padding-left:17px;font-size:12.5px;color:var(--ink2)}
.proc-c li{margin:4px 0}
.arrow{text-align:center;color:var(--gold);font-size:19px}
.tgt{display:flex;align-items:flex-start;gap:9px;font-size:13px;padding:5px 0}
.tgt .y{color:var(--green);font-weight:700}
.tgt .n{color:var(--red);font-weight:700}
.spec{display:grid;grid-template-columns:1fr 1fr;gap:10px}
.spec-c{background:#FCFAF6;border:1px solid var(--line);border-radius:10px;padding:11px 13px}
.spec-c .k{font-size:11px;color:var(--ink3)}
.spec-c .v{font-size:14.5px;font-weight:700;margin-top:2px}
table.std{width:100%;border-collapse:collapse;font-size:13px}
table.std th{text-align:left;font-size:11px;color:var(--ink3);font-weight:600;padding:6px 4px;
  border-bottom:1px solid var(--line2)}
table.std th:last-child,table.std td:last-child{text-align:right}
table.std td{padding:8px 4px;border-bottom:1px solid #F5EFE4}
table.std td:last-child{font-weight:700}
.tick{display:flex;gap:8px;font-size:13px;padding:4px 0;color:var(--ink2)}
.tick i{color:var(--green);font-style:normal;flex:none}
.info-b{background:var(--gold-soft);border:1px solid var(--gold-line);border-radius:11px;
  padding:13px 16px;font-size:12.5px;color:var(--ink2);margin-top:16px}

/* ---------- HR 운영 ---------- */
.lock-wrap{max-width:430px;margin:52px auto;text-align:center}
.lock-ic{width:56px;height:56px;border-radius:15px;background:var(--gold);display:grid;place-items:center;
  margin:0 auto 14px;font-size:25px}
.lock-wrap h2{font-size:20px;margin:0 0 5px}
.lock-wrap .sub{margin-bottom:20px}
.pw-wrap{position:relative}
.pw-wrap .eye{position:absolute;right:9px;top:50%;transform:translateY(-50%);border:0;background:none;
  padding:5px;font-size:14px;opacity:.6}
.stat-cards{display:grid;grid-template-columns:repeat(4,1fr);gap:12px;margin-bottom:16px}
@media(max-width:820px){.stat-cards{grid-template-columns:1fr 1fr}}
.sc{background:#fff;border:1.5px solid var(--line2);border-radius:12px;padding:13px 15px}
.sc .k{font-size:11.5px;color:var(--ink2);display:flex;align-items:center;gap:5px;font-weight:600}
.sc .v{font-size:27px;font-weight:800;letter-spacing:-.8px;line-height:1.2;margin:3px 0 1px}
.sc .d{font-size:11px;color:var(--ink3)}
.sc.a{border-color:var(--gold-line)} .sc.a .v{color:var(--gold-d)}
.sc.b{border-color:var(--green-line)} .sc.b .v{color:var(--green)}
.sc.c{border-color:var(--red-line)} .sc.c .v{color:var(--red)}
.subtabs{display:flex;gap:4px;border-bottom:1px solid var(--line);margin-bottom:14px;flex-wrap:wrap}
.subtab{border:0;background:none;padding:9px 14px;font-size:13px;color:var(--ink2);
  border-bottom:2px solid transparent;display:flex;align-items:center;gap:6px}
.subtab.on{color:var(--ink);font-weight:700;border-bottom-color:var(--gold)}
.cnt{background:var(--line);border-radius:999px;font-size:10.5px;padding:1px 7px;font-weight:700}
.subtab.on .cnt{background:var(--gold);color:#3A2A12}
table.adm{width:100%;border-collapse:collapse;font-size:12.5px}
table.adm th{text-align:left;font-size:11px;color:var(--ink3);font-weight:600;padding:8px 9px;
  border-bottom:1px solid var(--line2);white-space:nowrap}
table.adm td{padding:9px;border-bottom:1px solid #F5EFE4;vertical-align:middle}
table.adm tr.clk{cursor:pointer}
table.adm tr.clk:hover{background:var(--gold-soft)}
table.adm tr.delrow{background:var(--red-bg)}
table.adm tr.delrow:hover{background:var(--red-bg)}
.xdel{width:22px;height:22px;border-radius:6px;border:1px solid var(--line2);background:#fff;
  color:var(--ink3);font-size:11px;line-height:1;display:grid;place-items:center;padding:0}
.xdel:hover{background:var(--red);border-color:var(--red);color:#fff}
tr.delrow .xdel{background:var(--red);border-color:var(--red);color:#fff}
.detail.delconf .detail-in{background:var(--red-bg)}
.pill{font-size:10.5px;font-weight:700;padding:2px 8px;border-radius:999px;white-space:nowrap}
.pill.p{background:var(--gold-soft);color:var(--gold-d);border:1px solid var(--gold-line)}
.pill.a{background:var(--green-bg);color:var(--green);border:1px solid var(--green-line)}
.pill.r{background:var(--red-bg);color:var(--red);border:1px solid var(--red-line)}
.act{display:flex;gap:5px;justify-content:flex-end}
.act .btn{padding:5px 10px;font-size:11.5px}
.btn.ok{background:var(--green);border-color:var(--green);color:#fff;font-weight:700}
.btn.no{background:#fff;border-color:var(--red-line);color:var(--red);font-weight:700}
.sp-links{display:grid;grid-template-columns:repeat(3,1fr);gap:11px}
@media(max-width:760px){.sp-links{grid-template-columns:1fr}}
.sp-l{border:1px solid var(--line2);border-radius:10px;padding:12px 14px;background:#FCFAF6}
.sp-l .n{font-size:12.5px;font-weight:700;display:flex;align-items:center;gap:6px}
.sp-l .d{font-size:11px;color:var(--ink3);margin-top:2px}
.search{position:relative;max-width:250px;width:100%}
.search .inp{padding-left:30px;font-size:12.5px;padding-top:7px;padding-bottom:7px}
.search .mag{position:absolute;left:10px;top:50%;transform:translateY(-50%);opacity:.45;font-size:12px}
.detail{background:#FCFAF6;border-top:1px solid var(--line2)}
.detail-in{padding:14px 16px}
.foot-note{text-align:center;font-size:11.5px;color:var(--ink3);margin-top:18px;padding-top:14px;
  border-top:1px solid var(--line)}
.toast{position:fixed;left:50%;bottom:26px;transform:translateX(-50%) translateY(14px);z-index:90;
  background:var(--brown);color:#fff;padding:11px 20px;border-radius:11px;font-size:13px;
  opacity:0;pointer-events:none;transition:all .22s;box-shadow:0 12px 30px -10px rgba(0,0,0,.45)}
.toast.on{opacity:1;transform:translateX(-50%) translateY(0);pointer-events:auto}
.toast{display:flex;align-items:center}

/* ---------- 임신 선택 시 입력 차단 ---------- */
.blocked{position:relative}
.blocked .card-b{opacity:.42;pointer-events:none;filter:grayscale(.7)}
.block-note{background:var(--red-bg);border:1.5px solid var(--red-line);border-radius:11px;
  padding:13px 16px;font-size:13px;color:#A8283C;display:flex;gap:9px;align-items:flex-start;line-height:1.6}
.block-note b{color:var(--red)}

/* ---------- 대시보드 ---------- */
.dash{display:grid;grid-template-columns:1fr 1fr;gap:16px}
@media(max-width:900px){.dash{grid-template-columns:1fr}}
.chart{padding:4px 2px}
.crow{display:grid;grid-template-columns:104px 1fr 52px;gap:10px;align-items:center;padding:4px 0}
.crow .lb{font-size:12px;color:var(--ink2);text-align:right;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.crow .tr{background:#F4EFE6;border-radius:5px;height:16px;position:relative;overflow:hidden}
.crow .tr i{position:absolute;left:0;top:0;bottom:0;border-radius:0 5px 5px 0;display:block;
  background:var(--bar,#B98A16);transition:width .3s}
.crow .vl{font-size:12px;font-weight:700;color:var(--ink)}
.cols{display:flex;align-items:flex-end;gap:6px;height:132px;padding:6px 2px 0;border-bottom:1px solid var(--line)}
.col{flex:1;display:flex;flex-direction:column;align-items:center;justify-content:flex-end;gap:5px;height:100%}
.col .bar2{width:100%;max-width:38px;border-radius:5px 5px 0 0;background:var(--bar,#B98A16);min-height:2px;
  transition:height .3s}
.col .n{font-size:11px;font-weight:700;color:var(--ink)}
.colx{display:flex;gap:6px;padding-top:6px}
.colx div{flex:1;text-align:center;font-size:10.5px;color:var(--ink3)}
.legend{display:flex;gap:12px;flex-wrap:wrap;font-size:11px;color:var(--ink2);margin-top:11px;
  padding-top:9px;border-top:1px dashed var(--line2)}
.legend span{display:flex;align-items:center;gap:5px}
.legend i{width:9px;height:9px;border-radius:3px}
.meter{margin:2px 0 12px}
.meter .top{display:flex;justify-content:space-between;align-items:baseline;font-size:12px;color:var(--ink2)}
.meter .top b{font-size:17px;color:var(--ink)}
.meter .tr{height:9px;border-radius:99px;background:#F4EFE6;overflow:hidden;margin-top:6px}
.meter .tr i{display:block;height:100%;border-radius:99px}
.meter .cap{font-size:10.5px;color:var(--ink3);margin-top:4px}
.risk{display:flex;gap:9px;align-items:flex-start;padding:9px 11px;border-radius:9px;font-size:12.5px;
  margin-bottom:7px;line-height:1.55}
.risk.ok{background:var(--green-bg);border:1px solid var(--green-line);color:#077050}
.risk.warn{background:var(--gold-soft);border:1px solid var(--gold-line);color:#8A6400}
.risk.bad{background:var(--red-bg);border:1px solid var(--red-line);color:#A8283C}
.risk b{white-space:nowrap}
.nodata{padding:26px;text-align:center;color:var(--ink3);font-size:12.5px}
</style>
</head>
<body>

<div class="nav">
  <div class="nav-in">
    <div class="brand">
      <div class="brand-mark">🏢</div>
      <div class="brand-txt"><strong id="coName">KB라이프생명</strong><span>탄력근로 신청 시스템</span></div>
    </div>
    <div class="tabs">
      <button class="tab on" data-view="form">📄 신청서 작성</button>
      <button class="tab" data-view="standards">📖 운영 기준</button>
    </div>
    <div class="nav-sp"></div>
    <button class="btn" id="navAdmin">⚙️ HR파트 운영</button>
  </div>
</div>

<div id="frameBar" class="framebar hide">
  <span>⚠ 이 페이지가 <b>미리보기 창 안에서</b> 열렸습니다. JPG 다운로드가 차단될 수 있습니다.</span>
  <button class="btn" id="openTop">↗ 새 창에서 열기</button>
</div>

<!-- ================= 신청서 작성 ================= -->
<div class="wrap" id="v-form">
  <div class="page-head">
    <div>
      <div class="chips">
        <span class="chip dark">HR 시스템</span>
        <span class="chip gold" id="unitChip">2주 단위</span>
      </div>
      <h1>탄력적 근로시간제 신청서 생성</h1>
      <div class="sub">근무계획 입력 → 자동 검증 → 신청서 JPG 다운로드</div>
    </div>
    <div class="head-act">
      <button class="btn ghost" id="btnReset">✕ 초기화</button>
      <button class="btn" id="btnPrev" disabled>👁 미리보기</button>
      <button class="btn gold" id="btnJpg" disabled>🖼 JPG 다운로드</button>
    </div>
  </div>

  <div id="alertBox"></div>

  <div class="grid">
    <div>
      <!-- 신청자 정보 -->
      <div class="card">
        <div class="card-h"><span class="ic">👤</span> 신청자 정보</div>
        <div class="card-b">
          <div class="f-grid">
            <div class="field"><label>사번<span class="req">*</span></label>
              <input class="inp" id="f-empNo" placeholder="예: L000000" autocomplete="off"></div>
            <div class="field"><label>성명<span class="req">*</span></label>
              <input class="inp" id="f-name" placeholder="홍길동" autocomplete="off"></div>
            <div class="field"><label>부서<span class="req">*</span></label>
              <input class="inp" id="f-dept" placeholder="00파트" autocomplete="off"></div>
            <div class="field"><label>직급<span class="req">*</span></label>
              <input class="inp" id="f-title" placeholder="매니저" autocomplete="off"></div>
          </div>
          <label class="chk"><input type="checkbox" id="f-preg">
            <span>현재 임신 중입니다. <b>(체크 시 신청 불가 – 본 제도 적용 제외 대상)</b></span></label>
        </div>
      </div>

      <div id="blockNote" class="block-note hide">
        <span style="font-size:16px">🚫</span>
        <span><b>임신 중인 근로자는 탄력적 근로시간제 적용 제외 대상입니다.</b><br>
        운영기간·신청사유·근무계획 입력이 모두 차단되었습니다.
        신청이 필요하신 경우 HR파트로 문의해 주세요.</span>
      </div>

      <!-- 운영기간 -->
      <div class="card" id="cardPeriod">
        <div class="card-h"><span class="ic">📅</span> 운영기간 및 신청사유</div>
        <div class="card-b">
          <div class="f-grid">
            <div class="field"><label>시작일<span class="req">*</span></label>
              <input class="inp" type="date" id="f-start"></div>
            <div class="field"><label>신청 기간 프리셋</label>
              <div class="preset-row" id="presetRow"></div>
              <div class="hint" id="presetHint">시작일을 먼저 선택해 주세요.</div>
            </div>
          </div>
          <div class="field" style="margin-top:14px">
            <label>↳ 종료일<span class="req">*</span>
              <span class="chip gold" id="endTag" style="margin-left:6px">자동 지정</span></label>
            <div id="endBox" class="endbox empty">ⓘ 시작일을 먼저 선택하면 종료일이 자동으로 지정됩니다.</div>
          </div>
          <div class="field" style="margin-top:14px;max-width:340px">
            <label>신청사유<span class="req">*</span></label>
            <select class="inp" id="f-reason"></select>
          </div>
        </div>
      </div>

      <!-- 근무계획 -->
      <div class="card" id="cardPlan">
        <div class="card-h"><span class="ic">📋</span> 근무계획 입력
          <button class="btn ghost" id="btnResetAll" style="margin-left:auto;padding:5px 11px;font-size:11.5px"
            title="모든 주차를 처음 상태로 되돌립니다">↺ 전체 초기화</button>
        </div>
        <div class="card-b">
          <div style="font-size:12.5px;color:var(--ink2);margin-bottom:14px;line-height:1.7">
            시작시간과 종료시간을 선택하면 휴게시간과 실근무시간이 자동으로 계산되며, 우측 요약에 실시간으로 반영됩니다.
            (08:00 ~ 22:00, 30분 단위)<br>
            주간 계획을 완료한 후 「주간 확정」 버튼을 눌러 주세요.<br>
            <span style="color:var(--gold-d)">💡 휴게시간은 4시간 미만 없음 · 4시간 이상~8시간 이하 1시간 자동 ·
            8시간 초과~12시간 미만 1시간/1시간 30분 선택 · 12시간 이상 1시간 30분 자동</span>
          </div>
          <div id="weeks"><div class="empty-note">상단에서 운영기간을 먼저 선택해 주세요.</div></div>
        </div>
      </div>
    </div>

    <!-- 우측 요약 -->
    <div class="side">
      <div class="card">
        <div class="card-h"><span class="ic">🕐</span> 근무시간 요약</div>
        <div class="card-b" id="summary"></div>
      </div>
    </div>
  </div>
</div>

<!-- ================= 운영 기준 ================= -->
<div class="wrap hide" id="v-standards">
  <div class="page-head">
    <div>
      <h1>운영 기준 안내</h1>
      <div class="sub">2주 단위 탄력적 근로시간제 (근로기준법 §51①) 적용 기준 및 운영 가이드</div>
    </div>
    <div class="head-act"><button class="btn" data-view="form">← 신청서 작성으로</button></div>
  </div>

  <div class="card">
    <div class="card-h"><span class="ic">🗂</span> 신청방법 (프로세스)</div>
    <div class="card-b">
      <div class="sub" style="margin:-6px 0 14px">아래 2단계를 순서대로 진행해 주세요.</div>
      <div class="proc">
        <div class="proc-c">
          <div class="proc-n"><i>1</i> Process 1</div>
          <h4>인사시스템(Workday) 신청서 제출</h4>
          <ul>
            <li>본 앱에서 생성한 신청서(JPG)를 직속상사 결재 후 첨부</li>
            <li>Workday → 변경신청 → 유연근무제 신청</li>
            <li>신청 기간 및 사유 입력 후 결재 상신</li>
          </ul>
        </div>
        <div class="arrow">→</div>
        <div class="proc-c b2">
          <div class="proc-n"><i>2</i> Process 2</div>
          <h4>근태관리시스템(M-Office) 설정</h4>
          <ul>
            <li>Workday 승인 완료 후 M-Office 접속</li>
            <li>근태 설정 → 유연근무 → 일자별 근무계획 등록</li>
            <li>신청서와 동일하게 시작/종료 시간 설정</li>
          </ul>
        </div>
      </div>
    </div>
  </div>

  <div class="two">
    <div class="card">
      <div class="card-h"><span class="ic">👥</span> 적용 대상</div>
      <div class="card-b">
        <div class="tgt"><span class="y">✓</span><span>전체 정규직 및 계약직</span></div>
        <div class="tgt"><span class="n">✗</span><span>임신 중인 근로자는 적용 제외</span></div>
      </div>
    </div>
    <div class="card">
      <div class="card-h"><span class="ic">🕐</span> 근무시간 기준</div>
      <div class="card-b">
        <div class="spec">
          <div class="spec-c"><div class="k">시업시간</div><div class="v">08:00 ~ 10:00</div></div>
          <div class="spec-c"><div class="k">업무 가능</div><div class="v">08:00 ~ 22:00</div></div>
          <div class="spec-c"><div class="k">1일 최대</div><div class="v">12시간</div></div>
          <div class="spec-c"><div class="k">특정 주 한도</div><div class="v">48시간</div></div>
          <div class="spec-c" style="grid-column:1/-1"><div class="k">적용 불가일</div><div class="v">주말 / 법정공휴일 (자동 판정)</div></div>
        </div>
      </div>
    </div>
    <div class="card">
      <div class="card-h"><span class="ic">☕</span> 휴게시간 기준</div>
      <div class="card-b">
        <table class="std">
          <tr><th>실근무시간</th><th>휴게시간</th></tr>
          <tr><td>4시간 미만</td><td>휴게 없음</td></tr>
          <tr><td>4시간 이상 ~ <b>8시간 이하</b> (8시간 포함)</td><td>1시간 (자동 부여)</td></tr>
          <tr><td><b>8시간 초과</b> (8시간 1분부터)</td><td>1시간 / 1시간 30분 (선택)</td></tr>
          <tr><td>총 근무 12시간 이상</td><td>1시간 30분 (자동 부여)</td></tr>
        </table>
        <div class="hint" style="margin-top:10px">💡 <b>실근무 8시간까지는 1시간이 자동 부여</b>되며, 8시간을 초과하면 휴게시간을 직접 선택할 수 있습니다.
        (예: 09:00~18:00 = 실근무 8시간 → 1시간 자동 / 09:00~18:30 = 실근무 8시간 30분 → 선택 가능)</div>
      </div>
    </div>
    <div class="card">
      <div class="card-h"><span class="ic">📅</span> 신청 기간</div>
      <div class="card-b">
        <div class="tick"><i>✓</i><span><b>단위기간은 2주(14일)</b>이며 배정시간은 80시간입니다.</span></div>
        <div class="tick"><i>✓</i><span><b>「추가 2주 선택」(28일)</b>은 연속된 <b>2주 단위 2건</b>을 한 번에 작성하는 기능입니다.
          법정 4주 단위 제도가 아니며, <b>각 2주가 각각 80시간을 충족</b>해야 합니다.</span></div>
        <div class="tick"><i>✓</i><span>종료일은 수동으로 변경할 수 있으며, 변경 시 프리셋은 해제됩니다.</span></div>
        <div class="tick"><i>✓</i><span>기간 내 <b>대한민국 법정공휴일은 자동으로 체크</b>되며, 1일당 8시간이 배정시간에서 공제됩니다.</span></div>
        <div class="tick"><i>✓</i><span>자체 휴무일은 배정시간에서 차감되지 않아 다른 근무일로 채워야 합니다.</span></div>
      </div>
    </div>
  </div>

  <div class="info-b">
    <b>안내:</b> 본 앱은 Workday 신청 전 근무계획 검증 및 신청서 자동 생성 용도로 사용됩니다.
    생성된 JPG를 직속상사 결재 후 Workday에 첨부해 주시기 바랍니다.
  </div>
</div>

<!-- ================= HR 운영 ================= -->
<div class="wrap hide" id="v-admin"></div>

<div id="modalRoot"></div>
<div class="toast" id="toast"></div>

<script>
"use strict";
/* ==========================================================================
   0) 설정 — 운영 기준을 바꿔야 하면 이 블록만 수정하세요.
   ========================================================================== */
const CFG = {
  company:'KB라이프생명',
  dept:'HR파트',
  workOpen:'08:00', workClose:'22:00',   // 업무 가능
  startWindow:['08:00','10:00'],          // 시업시간 권장 구간
  stepMin:30,                             // 시간 선택 단위(분)
  maxDailyReal:12,                        // 1일 최대 실근무
  weeklyHoursPerWeek:40,                  // 주당 배정 기준
  holidayDeduct:8,                        // 법정공휴일 1일당 공제
  /* 본 제도는 근로기준법 §51① "2주 이내 단위" 탄력적 근로시간제입니다.
     「추가 2주 선택」은 법정 4주 단위 제도가 아니라, 연속된 2주 단위 2건을
     한 번에 작성하기 위한 편의 기능입니다. 따라서 단위기간은 항상 2주이고,
     각 2주가 각각 배정시간(80h)을 충족해야 합니다. */
  unitWeeks:2,                            // 법정 단위기간 = 2주
  weeklyCap:48,                           // 2주 단위 → 특정 주 48시간 초과 불가
  presets:[{w:2, label:'2주 단위 (14일)'}, {w:4, label:'추가 2주 선택 (28일)'}],
  reasons:['프로젝트 수행','교육 대응','결산 업무','감사·검사 대응','조직 협의','업무 집중','기타'],
  adminInitialPw:'1234'
};

/* ── SharePoint 연동 ─────────────────────────────────────────────────────
   이 HTML을 SharePoint 사이트의 문서 라이브러리에 올려두면 사이트 주소를
   자동으로 인식해 연결합니다. (별도로 링크를 넣을 필요가 없습니다)
   자동 인식이 안 되는 경우에만 아래 siteUrl을 직접 적어 고정하세요.
   ※ 반드시 SharePoint와 '같은 주소(origin)'에서 실행되어야 합니다.       */
const SP = {
  enabled:false,                    // 연결 테스트 성공 시 자동으로 true
  siteUrl:'',                       // 비워두면 자동 인식 (예: 'http://sp.사내/sites/FlexWork')
  listSubmissions:'SubmissionLogs',
  listSettings:'AdminSettings',
  status:'off',                     // off | ok | fail
  info:null                         // 진단 결과
};

/** 실행 위치로부터 SharePoint 사이트 주소 자동 판별 */
function spAutoDetect(){
  if(location.protocol === 'file:') return '';
  if(window._spPageContextInfo && _spPageContextInfo.webAbsoluteUrl) return _spPageContextInfo.webAbsoluteUrl;
  const m = location.pathname.match(/^(.*?\/(?:sites|teams|personal)\/[^\/]+)(?:\/|$)/i);
  return location.origin + (m ? m[1] : '');
}

/** 연결 테스트 + 원인 진단 */
async function spTest(url){
  const R = (ok,title,msg,how)=>({ok, title, msg, how});
  if(location.protocol === 'file:')
    return R(false,'로컬 파일로 실행 중',
      '이 앱이 내 PC의 파일(file://)로 열려 있습니다. 브라우저는 로컬 파일에서 서버로 나가는 요청을 무조건 차단하므로, 사이트 주소를 정확히 넣어도 연동되지 않습니다.',
      'HTML 파일을 SharePoint 사이트의 문서 라이브러리(예: 사이트 자산)에 업로드하고, 그 주소로 접속해 주세요.');

  if(!url) return R(false,'사이트 주소 없음','SharePoint 사이트 주소가 비어 있습니다.','아래 칸에 사이트 주소를 입력한 뒤 연결 테스트를 눌러 주세요.');

  let target;
  try{ target = new URL(url, location.href); }
  catch(e){ return R(false,'주소 형식 오류','사이트 주소를 해석할 수 없습니다: '+url,'예: http://sp.사내도메인/sites/FlexWork'); }

  if(target.origin !== location.origin)
    return R(false,'다른 주소에서 실행 중',
      '앱은 '+location.origin+' 에서 실행 중인데 SharePoint는 '+target.origin+' 입니다. 서로 다른 주소라 브라우저가 요청을 차단합니다(CORS). SharePoint REST API는 이 차단을 풀 수 없습니다.',
      '앱 파일을 '+target.origin+' 의 SharePoint 문서 라이브러리에 올리고 그 주소로 접속해 주세요.');

  const base = target.href.replace(/\/$/,'');
  let web;
  try{
    const r = await fetch(base+'/_api/web?$select=Title,ServerRelativeUrl',
      {credentials:'include', headers:{'Accept':'application/json;odata=nometadata'}});
    if(r.status===401 || r.status===403)
      return R(false,'접근 권한 없음','사이트에 접근할 권한이 없습니다. (HTTP '+r.status+')',
        '해당 SharePoint 사이트에 본인 계정의 읽기 권한이 부여되어 있는지 확인해 주세요.');
    if(r.status===404)
      return R(false,'사이트를 찾을 수 없음','입력한 주소에 SharePoint 사이트가 없습니다. (HTTP 404)',
        '사이트 주소를 다시 확인해 주세요. 하위 사이트라면 전체 경로가 필요합니다.');
    if(!r.ok) return R(false,'연결 실패','서버가 HTTP '+r.status+' 를 반환했습니다.','IT 담당자에게 위 응답 코드를 전달해 주세요.');
    web = await r.json();
  }catch(e){
    return R(false,'서버에 연결할 수 없음','네트워크 요청이 차단되었거나 서버에 도달하지 못했습니다. ('+e.message+')',
      '내부망에 접속되어 있는지, 사이트 주소가 올바른지 확인해 주세요.');
  }

  // 리스트 존재 여부 점검
  const need = [SP.listSubmissions, SP.listSettings], miss = [];
  for(const nm of need){
    try{
      const r = await fetch(base+"/_api/web/lists/getbytitle('"+nm+"')?$select=Title",
        {credentials:'include', headers:{'Accept':'application/json;odata=nometadata'}});
      if(!r.ok) miss.push(nm);
    }catch(e){ miss.push(nm); }
  }
  if(miss.length)
    return R(false,'리스트가 없습니다',
      '사이트("'+(web.Title||'')+'")에는 연결되었지만 다음 리스트가 없습니다: '+miss.join(', '),
      '아래 「리스트 설계」를 참고해 해당 이름으로 리스트를 만들어 주세요.');

  return R(true,'연결 완료','사이트 "'+(web.Title||'')+'" 에 연결되었고 리스트 2개를 모두 확인했습니다.','');
}

async function spConnect(url){
  const res = await spTest(url);
  SP.info = res;
  if(res.ok){ SP.siteUrl = new URL(url, location.href).href.replace(/\/$/,''); SP.enabled = true; SP.status='ok'; }
  else { SP.enabled = false; SP.status='fail'; }
  return res;
}

/* 리스트 설계 — 이 이름·타입 그대로 만들면 됩니다 */
const LIST_SCHEMA = {
  SubmissionLogs: [
    ['Title','한 줄 텍스트','성명'],
    ['EmpNo','한 줄 텍스트','사번'],
    ['Dept','한 줄 텍스트','부서'],
    ['JobTitle','한 줄 텍스트','직급'],
    ['StartDate','한 줄 텍스트','신청 시작일 (YYYY-MM-DD)'],
    ['EndDate','한 줄 텍스트','신청 종료일 (YYYY-MM-DD)'],
    ['Reason','한 줄 텍스트','신청사유'],
    ['TotalHours','숫자 (소수 2자리)','총 실근무시간'],
    ['Status','선택 (pending/approved/rejected)','승인 상태'],
    ['PlanJson','여러 줄 텍스트 (일반 텍스트)','일자별 근무계획 (JSON)']
  ],
  AdminSettings: [
    ['Title','한 줄 텍스트','설정 키'],
    ['Value','여러 줄 텍스트','설정 값']
  ]
};

/* ==========================================================================
   1) 유틸
   ========================================================================== */
const DOW = ['일','월','화','수','목','금','토'];
const $  = (s,r)=> (r||document).querySelector(s);
const $$ = (s,r)=> Array.from((r||document).querySelectorAll(s));
const esc = s => String(s==null?'':s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));

function toMin(t){ const [h,m]=t.split(':').map(Number); return h*60+m; }
function toHM(m){ return String(Math.floor(m/60)).padStart(2,'0')+':'+String(m%60).padStart(2,'0'); }
function d2s(d){ return d.getFullYear()+'-'+String(d.getMonth()+1).padStart(2,'0')+'-'+String(d.getDate()).padStart(2,'0'); }
function s2d(s){ const [y,m,d]=s.split('-').map(Number); return new Date(y,m-1,d,12,0,0); }
function addDays(s,n){ const d=s2d(s); d.setDate(d.getDate()+n); return d2s(d); }
function dowOf(s){ return s2d(s).getDay(); }
function isWeekend(s){ const w=dowOf(s); return w===0||w===6; }
function diffDays(a,b){ return Math.round((s2d(b)-s2d(a))/86400000); }
function mondayOf(s){ const w=dowOf(s); return addDays(s, w===0?-6:1-w); }
function fmtK(s){ const d=s2d(s); return d.getFullYear()+'. '+(d.getMonth()+1)+'. '+d.getDate()+'.'; }
function fmtMD(s){ const d=s2d(s); return String(d.getMonth()+1).padStart(2,'0')+'/'+String(d.getDate()).padStart(2,'0'); }
function h(n){ const r=Math.round(n*100)/100; return (r%1===0? r : r.toFixed(r*10%1===0?1:2)); }

const TIMES = (()=>{ const a=[]; for(let m=toMin(CFG.workOpen); m<=toMin(CFG.workClose); m+=CFG.stepMin) a.push(toHM(m)); return a; })();

/** 휴게 규칙 — 기준은 실근무시간입니다.
 *   실근무 4시간 미만            → 휴게 없음
 *   실근무 4시간 이상 ~ 8시간 이하 → 1시간 자동 (8시간 정각 포함)
 *   실근무 8시간 초과            → 1시간 / 1시간 30분 선택
 *   총 근무 12시간 이상          → 1시간 30분 자동
 *  gross = 종료 - 시작 (휴게 포함). 1시간 휴게를 전제로 실근무를 판정합니다. */
function breakRule(gross){
  if(gross < 4)            return {opts:[0],     auto:true };   // 실근무 4h 미만
  if(gross >= 12)          return {opts:[1.5],   auto:true };   // 총 12h 이상
  if(gross - 1 <= 8)       return {opts:[1],     auto:true };   // 실근무 8h 이하
  return                        {opts:[1,1.5], auto:false};   // 실근무 8h 초과
}
function brkLabel(b){ return b===0?'-' : b===1.5?'1시간 30분' : b===1?'1시간' : h(b)+'시간'; }

/* 실행 환경 — SharePoint 미리보기 iframe 안에서는 다운로드가 차단될 수 있습니다 */
const inFrame = (function(){ try{ return window.top !== window.self; }catch(e){ return true; } })();
function envInfo(){
  const a = document.createElement('a'), c = document.createElement('canvas');
  return {
    실행위치: location.href.split('?')[0],
    프로토콜: location.protocol,
    iframe안: inFrame ? '예 (다운로드 차단 가능)' : '아니오',
    download속성: ('download' in a) ? '지원' : '미지원',
    'canvas.toBlob': c.toBlob ? '지원' : (c.msToBlob ? 'msToBlob만 지원' : '미지원'),
    msSaveBlob: navigator.msSaveBlob ? '지원' : '미지원',
    팝업: '실행 시 확인',
    브라우저: navigator.userAgent
  };
}

/* ==========================================================================
   1-B) 대한민국 법정공휴일 (관공서의 공휴일에 관한 규정)
   ────────────────────────────────────────────────────────────────────────
   ※ 브라우저에는 한국 공휴일 데이터가 없습니다(Date/Intl은 날짜 계산만 합니다).
     양력 공휴일과 대체공휴일은 아래에서 자동 계산하고,
     음력 기반(설날·추석·부처님오신날)만 연도별 표로 관리합니다.
     ▶ 매년 인사혁신처 「관공서 공휴일」 확정 후 LUNAR에 해당 연도를 추가해 주세요.
   ========================================================================== */
const HOL_FIXED = [            // 양력 고정 공휴일
  [1,1,'신정'], [3,1,'삼일절'], [5,5,'어린이날'], [6,6,'현충일'],
  [7,17,'제헌절'], [8,15,'광복절'], [10,3,'개천절'], [10,9,'한글날'], [12,25,'성탄절']
];
const HOL_LUNAR = {            // 음력 기반 — 연도별 확정 데이터
  2026:[['02-16','설날 연휴'],['02-17','설날'],['02-18','설날 연휴'],
        ['05-24','부처님오신날'],
        ['09-24','추석 연휴'],['09-25','추석'],['09-26','추석 연휴']],
  2027:[['02-06','설날 연휴'],['02-07','설날'],['02-08','설날 연휴'],
        ['05-13','부처님오신날'],
        ['09-14','추석 연휴'],['09-15','추석'],['09-16','추석 연휴']]
};
const HOL_EXTRA = {};          // 임시공휴일·선거일 등 (예: '2026-06-03':'지방선거')

/* 대체공휴일 대상: 신정·현충일·제헌절은 제외 */
const SUB_TARGET = ['삼일절','어린이날','부처님오신날','광복절','개천절','한글날','성탄절'];
const p2 = n => String(n).padStart(2,'0');
const holCache = {};

function koHolidays(year){
  if(holCache[year]) return holCache[year];
  const raw = [];
  HOL_FIXED.forEach(([m,d,nm])=> raw.push([year+'-'+p2(m)+'-'+p2(d), nm]));
  (HOL_LUNAR[year]||[]).forEach(([md,nm])=> raw.push([year+'-'+md, nm]));
  Object.keys(HOL_EXTRA).forEach(ds=>{ if(ds.slice(0,4)==String(year)) raw.push([ds, HOL_EXTRA[ds]]); });

  const map = new Map();
  raw.sort().forEach(([ds,nm])=>{ if(!map.has(ds)) map.set(ds,nm); });

  // 대체공휴일 — 설날/추석 연휴는 일요일과 겹칠 때, 나머지는 토·일과 겹칠 때
  const dupe = {};  // 공휴일끼리 겹친 날 (어린이날 대체 사유)
  raw.forEach(([ds])=> dupe[ds] = (dupe[ds]||0)+1);
  const subs = [];
  Array.from(map.entries()).sort().forEach(([ds,nm])=>{
    const w = dowOf(ds);
    let need;
    if(nm.indexOf('설날')===0 || nm.indexOf('추석')===0) need = (w===0);
    else if(nm==='어린이날') need = (w===0 || w===6 || dupe[ds]>1);
    else need = (SUB_TARGET.indexOf(nm)>=0 && (w===0 || w===6));
    if(!need) return;
    let c = addDays(ds,1);
    while(map.has(c) || subs.some(s=>s[0]===c) || isWeekend(c)) c = addDays(c,1);
    subs.push([c, nm+' 대체공휴일']);
  });
  subs.forEach(([ds,nm])=>{ if(!map.has(ds)) map.set(ds,nm); });
  return (holCache[year] = map);
}

/** 신청 기간에 걸린 연도 중 음력 데이터가 없는 연도 */
function holMissingYears(){
  const ys = new Set();
  allDays().forEach(c=> ys.add(Number(c.slice(0,4))));
  return Array.from(ys).filter(y=> !HOL_LUNAR[y]);
}

/** 기간 내 법정공휴일을 자동으로 체크 */
function applyAutoHolidays(){
  st.autoHol = {};
  workdaysInRange().forEach(c=>{
    const m = koHolidays(Number(c.slice(0,4)));
    if(m.has(c)){ st.autoHol[c] = m.get(c); const p = plan(c); p.hol = true; p.off = false; }
  });
}

/* ==========================================================================
   2) 상태
   ========================================================================== */
const st = {
  view:'form',
  emp:{empNo:'',name:'',dept:'',title:'',preg:false},
  start:'', start2:'', end:'', preset:null, reason:'',
  plans:{},      // 'YYYY-MM-DD' -> {start,end,brk,off,hol}
  autoHol:{},    // 'YYYY-MM-DD' -> 공휴일명 (자동 판정)
  locked:{},     // mondayKey -> true
  admin:{in:false, pw:CFG.adminInitialPw, tab:'pending', q:'', open:null, del:null}
};

function defPlan(){ return {start:'09:00', end:'18:00', brk:1, off:false, hol:false}; }
function plan(ds){ if(!st.plans[ds]) st.plans[ds]=defPlan(); return st.plans[ds]; }

/** 하루 계산 결과 */
function calcDay(ds){
  const p = st.plans[ds];
  if(!p || p.off || p.hol) return {gross:0, brk:0, real:0, off:!!(p&&p.off), hol:!!(p&&p.hol), bad:false};
  const gross = (toMin(p.end) - toMin(p.start))/60;
  if(gross <= 0) return {gross:0, brk:0, real:0, off:false, hol:false, bad:true};
  const rule = breakRule(gross);
  let brk = p.brk;
  if(rule.auto || rule.opts.indexOf(brk)<0){ brk = rule.opts[0]; p.brk = brk; }
  const real = Math.round((gross-brk)*100)/100;
  return {gross, brk, real, off:false, hol:false, bad: real > CFG.maxDailyReal, rule};
}

/* ── 단위기간 정의 ────────────────────────────────────────────────────────
   각 단위기간은 법정 기준에 따라 항상 2주(14일)입니다.
   「추가 2주 선택」 시 2차 시작일은 기본적으로 1차 종료일 다음 날이지만,
   사용자가 뒤로 미룰 수 있습니다(사이에 공백 허용 = 별개 신청 2건).      */
const SPAN = CFG.unitWeeks*7;                       // 14
function periodStarts(){
  if(!st.start) return [];
  const a = [st.start];
  if(st.preset === 4) a.push(st.start2 || defaultStart2());
  return a;
}
function defaultStart2(){ return st.start ? addDays(st.start, SPAN) : ''; }
function minStart2(){ return st.start ? addDays(st.start, SPAN) : ''; }

/** 단위기간 범위 [{idx,from,to,days}] */
function periodDefs(){
  return periodStarts().map((s,i)=>{
    const to = addDays(s, SPAN-1), days=[]; let c=s;
    while(diffDays(c,to)>=0){ days.push(c); c=addDays(c,1); }
    return {idx:i+1, from:s, to, days};
  });
}
/** 신청 기간 전체(모든 단위기간)의 날짜 */
function allDays(){ return periodDefs().reduce((a,p)=>a.concat(p.days), []); }
/** 입력 대상 평일(월~금) */
function workdaysInRange(){ return allDays().filter(d=>!isWeekend(d)); }

/** 캘린더 주(월요일 시작) 그룹 — 단위기간 경계를 넘지 않도록 기간별로 나눕니다 */
function calWeeks(){
  const out=[];
  periodDefs().forEach(p=>{
    const map = new Map();
    p.days.filter(d=>!isWeekend(d)).forEach(ds=>{
      const k = mondayOf(ds); if(!map.has(k)) map.set(k,[]); map.get(k).push(ds);
    });
    Array.from(map.entries()).forEach(([k,v])=>
      out.push({key:p.idx+'|'+k, mon:k, pIdx:p.idx, days:v}));
  });
  out.forEach((w,i)=> w.idx = i+1);
  return out;
}
/** 각 단위기간을 7일씩 2블록으로 — 신청서(인쇄본)용 */
function unitBlocks(){
  const out=[];
  periodDefs().forEach(p=>{
    for(let s=0; s<SPAN; s+=7){
      const from = addDays(p.from, s), to = addDays(p.from, s+6);
      const days=[]; let c=from;
      while(diffDays(c,to)>=0){ days.push(c); c=addDays(c,1); }
      out.push({idx:out.length+1, from, to, days, pIdx:p.idx});
    }
  });
  return out;
}

/** 법정 단위기간(2주)별 집계 */
function unitPeriods(){
  return periodDefs().map(p=>{
    let planned=0, hol=0, off=0, work=0;
    p.days.filter(d=>!isWeekend(d)).forEach(ds=>{
      const cc = calcDay(ds);
      if(cc.hol){ hol++; return; }
      if(cc.off){ off++; return; }
      if(cc.real>0){ planned += cc.real; work++; }
    });
    const base   = CFG.unitWeeks * CFG.weeklyHoursPerWeek;
    const assign = Math.max(0, Math.round((base - hol*CFG.holidayDeduct)*100)/100);
    planned = Math.round(planned*100)/100;
    return Object.assign({}, p, {n:SPAN, base, assign, planned, hol, off, work,
      rest: Math.round((assign-planned)*100)/100,
      pct: assign>0 ? Math.round(planned/assign*1000)/10 : 0,
      ok: assign>0 && Math.abs(planned-assign) < 0.001});
  });
}
/** 1차와 2차 사이의 공백 일수 (0이면 연속) */
function periodGap(){
  const P = periodDefs();
  return P.length>1 ? diffDays(P[0].to, P[1].from) - 1 : 0;
}

/** 전체 집계 (단위기간 합산) */
function totals(){
  const days = workdaysInRange(), P = unitPeriods();
  let overDay=0, badTime=0;
  days.forEach(ds=>{
    const c = calcDay(ds);
    if(c.hol||c.off) return;
    if(c.bad && c.real===0){ badTime++; return; }
    if(c.bad) overDay++;
  });
  const sum = k => Math.round(P.reduce((a,p)=>a+p[k],0)*100)/100;
  const planned=sum('planned'), assign=sum('assign'), base=sum('base');
  const workDays=P.reduce((a,p)=>a+p.work,0);
  const totalDays = P.length * SPAN;
  return {days, periods:P, planned, assign, base,
          rest: Math.round((assign-planned)*100)/100,
          pct: assign>0 ? Math.round(planned/assign*1000)/10 : 0,
          workDays, offDays:P.reduce((a,p)=>a+p.off,0), holDays:P.reduce((a,p)=>a+p.hol,0),
          overDay, badTime, totalDays, weeks:Math.round(totalDays/7), cap:CFG.weeklyCap,
          avg: workDays? Math.round(planned/workDays*100)/100 : 0};
}
function weekReal(days){ return Math.round(days.reduce((a,ds)=>a+calcDay(ds).real,0)*100)/100; }

/* ==========================================================================
   3) 검증
   ========================================================================== */
function validate(){
  const e=[], T=totals();
  if(!st.emp.empNo.trim()) e.push('사번을 입력해 주세요.');
  if(!st.emp.name.trim())  e.push('성명을 입력해 주세요.');
  if(!st.emp.dept.trim())  e.push('부서를 입력해 주세요.');
  if(!st.emp.title.trim()) e.push('직급을 입력해 주세요.');
  if(st.emp.preg) e.push('임신 중인 근로자는 본 제도 적용 제외 대상으로 신청할 수 없습니다.');
  if(!st.start) e.push('시작일을 선택해 주세요.');
  else if(!st.preset) e.push('시작일 선택 후 「2주 단위」 또는 「추가 2주 선택」 버튼을 눌러 주세요.');
  if(st.preset===4 && st.start2 && diffDays(minStart2(), st.start2) < 0)
    e.push('2차 시작일은 1차 종료일('+addDays(st.start,SPAN-1)+') 다음 날 이후여야 합니다.');
  if(!st.reason) e.push('신청사유를 선택해 주세요.');

  if(st.start && st.preset){
    if(T.badTime) e.push('종료시간이 시작시간보다 빠른 근무일이 있습니다. 시간을 다시 확인해 주세요.');
    if(T.overDay) e.push('1일 실근무 '+CFG.maxDailyReal+'시간을 초과한 근무일이 '+T.overDay+'일 있습니다.');

    unitBlocks().forEach(b=>{
      const r = Math.round(b.days.reduce((a,ds)=>a+calcDay(ds).real,0)*100)/100;
      if(r > T.cap) e.push(b.idx+'주차 실근무 '+h(r)+'h — 2주 단위 탄력근로제의 특정 주 '+T.cap+'시간 한도를 초과했습니다.');
    });

    const ws = calWeeks(), un = ws.filter(w=>!st.locked[w.key]);
    if(ws.length && un.length) e.push('주간 계획을 모두 「주간 확정」해 주세요. (미확정 '+un.length+'주)');

    // 단위기간(2주)마다 각각 배정시간을 충족해야 합니다.
    const P = T.periods, many = P.length > 1;
    P.forEach(p=>{
      const tag = many ? p.idx+'차 단위기간('+p.from+' ~ '+p.to+') ' : '';
      if(p.planned > p.assign)
        e.push(tag+'계획 '+h(p.planned)+'h가 배정시간 '+h(p.assign)+'h를 초과했습니다.');
      else if(p.planned < p.assign)
        e.push(tag+'배정시간('+h(p.assign)+'h)만큼 실근무를 채워 주세요. (현재 '+h(p.planned)+'h · 잔여 '+h(p.rest)+'h)');
    });
  }
  return e;
}

/* ==========================================================================
   4) 렌더 — 신청서 작성
   ========================================================================== */
function renderAlert(errs){
  const box = $('#alertBox');
  if(!errs.length){
    box.innerHTML = '<div class="alert green"><div class="alert-t">✓ 신청서를 생성할 수 있습니다</div>'+
      '<div style="color:var(--ink2)">모든 검증 항목을 통과했습니다. 미리보기로 내용을 확인한 뒤 JPG를 다운로드해 주세요.</div></div>';
    return;
  }
  box.innerHTML = '<div class="alert red"><div class="alert-t">⚠ 신청서 생성 전 확인이 필요합니다</div><ul>'+
    errs.map(x=>'<li>'+esc(x)+'</li>').join('')+'</ul></div>';
}

/** 임신 선택 시 이후 입력 전체 차단 */
function blocked(){ return !!st.emp.preg; }

function applyBlock(){
  const b = blocked();
  ['#cardPeriod','#cardPlan'].forEach(s=> $(s).classList.toggle('blocked', b));
  $('#blockNote').classList.toggle('hide', !b);
  ['#f-start','#f-reason'].forEach(s=> $(s).disabled = b);
  $$('.preset').forEach(el=>{ if(b) el.disabled = true; });
  $$('#weeks select, #weeks input, #weeks button').forEach(el=> { if(b) el.disabled = true; });
}

function renderPeriod(){
  const has = !!st.start && !blocked();
  $('#presetRow').innerHTML = CFG.presets.map(p=>
    '<button class="preset'+(st.preset===p.w?' on':'')+'" data-w="'+p.w+'"'+(has?'':' disabled')+'>'+p.label+'</button>').join('');
  $$('.preset').forEach(b=> b.onclick = ()=>{
    if(!st.start) return;
    st.preset = Number(b.dataset.w);
    st.start2 = st.preset===4 ? defaultStart2() : '';
    syncEnd(); st.locked = {}; st.plans = {}; applyAutoHolidays(); render();
  });
  $('#presetHint').innerHTML = has
    ? '버튼을 누르면 종료일이 자동 지정됩니다. <b>「추가 2주 선택」은 2주 단위 2건을 한 번에 작성</b>하는 것입니다.'
    : '시작일을 먼저 선택해 주세요.';
  $('#unitChip').textContent = !st.preset ? '기간 미지정'
    : st.preset===CFG.unitWeeks ? '2주 단위' : '2주 단위 × '+(st.preset/CFG.unitWeeks)+'회';
  $('#endTag').classList.toggle('hide', !st.preset);

  const box = $('#endBox'), P = periodDefs();
  if(!P.length){
    box.className = 'endbox empty';
    box.textContent = 'ⓘ 시작일을 선택하고 위 버튼을 누르면 단위기간이 지정됩니다.';
    return;
  }
  const gap = periodGap();
  box.className = 'endbox col';
  box.innerHTML = P.map(p=>{
    const dF=s2d(p.from), dT=s2d(p.to);
    return '<div class="prow">'+
      '<span class="ptag'+(p.idx===2?' t2':'')+'">'+p.idx+'차</span>'+
      '<b>'+fmtK(p.from)+' ('+DOW[dF.getDay()]+')</b><span class="parrow">~</span>'+
      '<b>'+fmtK(p.to)+' ('+DOW[dT.getDay()]+')</b>'+
      '<span class="pdays">2주 · 14일</span>'+
      (p.idx===2 ? '<button class="btn ghost pedit" id="btnS2">📅 시작일 변경</button>' : '')+
    '</div>';
  }).join('') +
    (P.length>1
      ? '<div class="pgap">'+(gap===0
          ? '↳ 1차 종료 다음 날부터 이어집니다 <b>(연속 28일)</b>'
          : '↳ 1차와 2차 사이에 <b>'+gap+'일</b>의 공백이 있습니다. 두 건은 별개 단위기간으로 각각 검증됩니다.')+
        '</div>' : '');

  const e2 = $('#btnS2');
  if(e2) e2.onclick = ()=>{
    const wrap = e2.parentNode;
    wrap.innerHTML = '<span class="ptag t2">2차</span><span class="pdays">시작일</span>';
    const i = document.createElement('input');
    i.type='date'; i.className='inp'; i.style.maxWidth='185px';
    i.value = st.start2 || defaultStart2(); i.min = minStart2();
    i.onchange = ()=>{
      if(!i.value) return;
      if(diffDays(minStart2(), i.value) < 0){
        toast('2차 시작일은 '+minStart2()+' 이후여야 합니다.'); i.value = minStart2();
      }
      st.start2 = i.value; syncEnd(); st.locked = {}; applyAutoHolidays(); render();
    };
    const b = document.createElement('button');
    b.className='btn ghost pedit'; b.textContent='↺ 기본값';
    b.onclick = ()=>{ st.start2 = defaultStart2(); syncEnd(); st.locked={}; applyAutoHolidays(); render(); };
    wrap.appendChild(i); wrap.appendChild(b); i.focus();
  };
}

/** 표시·기록용 종료일 = 마지막 단위기간의 종료일 */
function syncEnd(){
  const P = periodDefs();
  st.end = P.length ? P[P.length-1].to : '';
}

function renderWeeks(){
  const host = $('#weeks');
  if(!st.start || !st.preset){
    host.innerHTML = '<div class="empty-note">상단에서 운영기간을 먼저 선택해 주세요.</div>';
    return;
  }
  const weeks = calWeeks();
  if(!weeks.length){ host.innerHTML = '<div class="empty-note">선택한 기간에 평일이 없습니다.</div>'; return; }

  const P = unitPeriods(), many = P.length > 1;
  let lastP = null;

  const miss = holMissingYears();
  const banner = miss.length
    ? '<div class="risk warn" style="margin-bottom:12px">⚠ <span><b>'+miss.join(', ')+
      '년</b>의 음력 공휴일(설날·추석·부처님오신날) 데이터가 등록되어 있지 않아 자동 체크되지 않습니다. '+
      '해당 일자는 「법정공휴일」을 직접 체크해 주세요.</span></div>'
    : (Object.keys(st.autoHol||{}).length
      ? '<div class="risk ok" style="margin-bottom:12px">🎌 <span>기간 내 법정공휴일 '+
        Object.keys(st.autoHol).length+'일을 자동으로 체크했습니다 — '+
        Object.keys(st.autoHol).sort().map(d=>fmtMD(d)+' '+st.autoHol[d]).join(', ')+
        '<br><span style="color:var(--ink2)">사내 사정으로 근무하는 날이라면 <b>「자동」 체크를 해제</b>하시면 됩니다. '+
        '해제 시 배정시간에서 공제되지 않습니다.</span></span></div>'
      : '');

  host.innerHTML = banner + weeks.map(w=>{
    let head = '';
    const pp = P[w.pIdx-1];
    if(many && pp && pp !== lastP){
      lastP = pp;
      head = '<div class="uhead"><span class="ux">'+pp.idx+'차 단위기간</span>'+
        '<span class="ud">'+pp.from+' ~ '+pp.to+' (2주 · 14일)</span>'+
        '<span class="us'+(pp.ok?' ok':'')+'">배정 '+h(pp.assign)+'h · 계획 '+h(pp.planned)+'h'+
        (pp.ok?' ✓':' (잔여 '+h(pp.rest)+'h)')+'</span></div>';
    }
    return head + weekCard(w);
  }).join('');

  bindWeekEvents();
}

function weekCard(w){
  return (function(){
    const lk = !!st.locked[w.key], real = weekReal(w.days);
    const rows = w.days.map(ds=>{
      const p = plan(ds), c = calcDay(ds), d = s2d(ds);
      const dis = lk || p.off || p.hol;
      const rule = (!p.off && !p.hol && c.gross>0) ? breakRule(c.gross) : null;
      const brkPick = rule && !rule.auto;
      const cls = ['row', lk?'locked':'', p.hol?'hol':(p.off?'off':''), (c.bad?'bad':'')].filter(Boolean).join(' ');

      const autoH = st.autoHol && st.autoHol[ds];
      const relaxed = autoH && !p.hol;          // 자동 지정을 사용자가 해제한 상태
      const opts = t => TIMES.map(v=>'<option value="'+v+'"'+(v===t?' selected':'')+'>'+v+'</option>').join('');
      const brkSel = brkPick
        ? '<select class="sel" data-k="brk" data-d="'+ds+'"'+(dis?' disabled':'')+'>'+
            rule.opts.map(v=>'<option value="'+v+'"'+(v===p.brk?' selected':'')+'>'+brkLabel(v)+'</option>').join('')+'</select>'
        : '<div style="padding:7px 2px;font-size:13px;color:'+(dis?'var(--ink3)':'var(--ink)')+'">'+
            (p.off||p.hol ? '-' : brkLabel(c.brk))+'</div>';

      return '<div class="'+cls+'">'+
        '<div class="daycell"><div class="daydot">'+DOW[d.getDay()]+'</div>'+
          '<div><b>'+fmtMD(ds)+'</b><small>'+(autoH
            ? '<span class="hol-nm'+(relaxed?' off':'')+'">'+esc(autoH)+(relaxed?' (해제)':'')+'</span>'
            : d.getFullYear())+'</small></div></div>'+
        '<div><span class="cl">시작시간</span><select class="sel" data-k="start" data-d="'+ds+'"'+(dis?' disabled':'')+'>'+opts(p.start)+'</select></div>'+
        '<div><span class="cl">종료시간</span><select class="sel" data-k="end" data-d="'+ds+'"'+(dis?' disabled':'')+'>'+opts(p.end)+'</select></div>'+
        '<div><span class="cl">휴게('+(brkPick?'선택':'자동')+')</span>'+brkSel+'</div>'+
        '<div class="c-real"><span class="cl">🕐 실근무(자동)</span>'+
          '<div class="realbox '+(p.off||p.hol?'mute':(c.bad?'bad':''))+'">'+((p.off||p.hol)?'-':h(c.real)+'h')+'</div></div>'+
        '<div class="c-chk">'+
          '<label class="mini"><input type="checkbox" data-k="off" data-d="'+ds+'"'+(p.off?' checked':'')+(lk||p.hol?' disabled':'')+'> 휴무일 설정</label>'+
          '<label class="mini hol"'+(autoH?' title="'+esc(autoH)+' — 자동 지정되었으며 필요 시 해제할 수 있습니다."':'')+'>'+
            '<input type="checkbox" data-k="hol" data-d="'+ds+'"'+(p.hol?' checked':'')+(lk||p.off?' disabled':'')+'> '+
            (autoH? esc(autoH.length>6? autoH.slice(0,6)+'…' : autoH)+' <span class="auto-tag">자동</span>' : '법정공휴일')+'</label>'+
        '</div>'+
      '</div>';
    }).join('');

    return '<div class="wk'+(lk?' locked':'')+'">'+
      '<div class="wk-h">'+w.idx+'주차 · '+fmtK(w.mon)+' (월) 주시작'+
        (lk?' <span class="wk-badge">✓ 확정됨</span>':'')+
        '<span class="rt">주간 실근무<b>'+h(real)+'h</b></span></div>'+
      rows+
      '<div class="wk-f">'+
        (lk ? '<span class="msg">🔒 이 주간 계획이 확정되었습니다.</span>'+
              '<div class="wk-btns">'+
                '<button class="btn unlock" data-unlock="'+w.key+'">✕ '+w.idx+'주차 확정 해제</button></div>'
            : '<span class="msg">ⓘ 이 주간 계획을 확정하면 다운로드가 가능해집니다.</span>'+
              '<div class="wk-btns">'+
                '<button class="btn reset" data-reset="'+w.key+'" title="이 주차의 시간·휴무 설정을 처음 상태로 되돌립니다">↺ '+w.idx+'주차 초기화</button>'+
                '<button class="btn lock" data-lock="'+w.key+'">✓ '+w.idx+'주차 계획 확정 ('+h(real)+'h)</button></div>')+
      '</div></div>';
  })();
}

function bindWeekEvents(){
  $$('#weeks .sel').forEach(el=> el.onchange = ()=>{
    const p = plan(el.dataset.d), k = el.dataset.k;
    p[k] = (k==='brk') ? parseFloat(el.value) : el.value;
    if(k==='start' && toMin(p.end) <= toMin(p.start)){
      const ni = Math.min(TIMES.indexOf(p.start)+ Math.round(480/CFG.stepMin), TIMES.length-1);
      p.end = TIMES[ni];
    }
    render();
  });
  $$('#weeks input[type=checkbox]').forEach(el=> el.onchange = ()=>{
    const p = plan(el.dataset.d), k = el.dataset.k;
    p[k] = el.checked;
    if(el.checked){ if(k==='off') p.hol=false; else p.off=false; }
    render();
  });
  $$('#weeks [data-lock]').forEach(b=> b.onclick = ()=>{ st.locked[b.dataset.lock]=true; render(); toast('주간 계획을 확정했습니다.'); });
  $$('#weeks [data-unlock]').forEach(b=> b.onclick = ()=>{ delete st.locked[b.dataset.unlock]; render(); });
  $$('#weeks [data-reset]').forEach(b=> b.onclick = ()=> resetWeek(b.dataset.reset));
}

/** 주차 초기화 — 기본 근무시간으로 되돌리고 법정공휴일은 자동 판정 상태로 복원 */
function resetWeek(key){
  const w = calWeeks().find(x=>x.key===key);
  if(!w) return;
  const snap = {};
  w.days.forEach(ds=> snap[ds] = Object.assign({}, st.plans[ds] || defPlan()));
  w.days.forEach(ds=>{
    const p = defPlan();
    if(st.autoHol && st.autoHol[ds]) p.hol = true;   // 공휴일 자동 지정은 되살림
    st.plans[ds] = p;
  });
  render();
  toast(w.idx+'주차를 초기화했습니다.', ()=>{
    Object.keys(snap).forEach(ds=> st.plans[ds] = snap[ds]);
    render(); toast(w.idx+'주차를 되돌렸습니다.');
  });
}

/** 모든 주차 초기화 */
function resetAllWeeks(){
  const ws = calWeeks(); if(!ws.length) return;
  const snap = {}, lk = Object.assign({}, st.locked);
  Object.keys(st.plans).forEach(ds=> snap[ds] = Object.assign({}, st.plans[ds]));
  workdaysInRange().forEach(ds=>{
    const p = defPlan();
    if(st.autoHol && st.autoHol[ds]) p.hol = true;
    st.plans[ds] = p;
  });
  st.locked = {};
  render();
  toast('근무계획 '+ws.length+'개 주차를 모두 초기화했습니다.', ()=>{
    st.plans = snap; st.locked = lk; render(); toast('근무계획을 되돌렸습니다.');
  });
}

function renderSummary(){
  const T = totals(), ws = calWeeks();
  const lockedH = Math.round(ws.filter(w=>st.locked[w.key]).reduce((a,w)=>a+weekReal(w.days),0)*100)/100;
  const over = T.planned > T.assign, done = T.assign>0 && Math.abs(T.planned-T.assign)<0.001;

  const many = T.periods.length > 1;

  /* 게이지 블록 — 단위기간(2주)마다 동일한 형태로 위아래에 쌓입니다.
     1블록: 1~2주차 / 2블록: 3~4주차 */
  function gauge(p){
    const has = !!p, assign = has? p.assign : T.assign, planned = has? p.planned : T.planned;
    const base = has? p.base : T.base, hol = has? p.hol : T.holDays;
    const rest = has? p.rest : T.rest, pct = has? p.pct : T.pct;
    const ov = planned > assign, dn = assign>0 && Math.abs(planned-assign)<0.001;
    const label = has ? ((p.idx-1)*2+1)+'~'+(p.idx*2)+'주차' : null;
    const right = has ? p.from.slice(5).replace('-','.')+' ~ '+p.to.slice(5).replace('-','.')
      : (st.preset? '2주 기준' : (T.totalDays? T.totalDays+'일 기준' : '기간 미지정'));

    return '<div class="gblk'+(many?' multi':'')+'">'+
      (label? '<div class="ghead"><span class="gtag">'+label+'</span>'+
              '<span class="gsub">2주 단위 '+p.idx+'건째</span>'+
              '<span class="gst '+(ov?'over':(dn?'ok':''))+'">'+(ov?'초과':(dn?'충족 ✓':'미달'))+'</span></div>' : '')+
      '<div class="sum-box">'+
        '<div class="lb"><span>배정해야 하는 시간</span><span>'+right+'</span></div>'+
        '<div class="big">'+h(assign)+'<span>시간</span>'+
          '<span style="float:right;font-size:11.5px;color:var(--ink2);font-weight:600">('+h(base)+'h'+
            (hol?' – '+(hol*CFG.holidayDeduct)+'h':'')+')</span></div>'+
        (hol? '<div class="note warn">⊖ 법정공휴일 '+hol+'일 공제 (1일당 '+CFG.holidayDeduct+'시간)</div>' : '')+
        (has? '' : '<div class="note">ⓘ 자체 휴무일은 배정시간에서 차감되지 않아 다른 근무일로 채워야 합니다.</div>')+
      '</div>'+
      '<div class="lb" style="display:flex;justify-content:space-between;font-size:11.5px;color:var(--ink2)">'+
        '<span>● 실시간 계획 누적</span>'+
        '<b style="color:'+(ov?'var(--red)':(dn?'var(--green)':'var(--gold-d)'))+'">'+pct+'%'+(ov?' 초과':(dn?' ✓':''))+'</b></div>'+
      '<div class="bar '+(ov?'over':(dn?'done':''))+'"><i style="width:'+Math.min(100,pct)+'%"></i></div>'+
      '<div style="display:flex;justify-content:space-between">'+
        '<div><div class="k">계획 누적</div><div class="v gold">'+h(planned)+'<span style="font-size:12px">h</span></div></div>'+
        '<div style="text-align:right"><div class="k">잔여</div><div class="v">'+h(rest)+'<span style="font-size:12px">h</span></div></div>'+
      '</div>'+
      (ov ? '<div class="flag bad">⚠ 계획('+h(planned)+'h) &gt; 배정('+h(assign)+'h). 신청이 불가합니다.</div>'
          : (assign>0 && !dn ? '<div class="flag warn">ⓘ 배정시간('+h(assign)+'h)만큼 실근무를 채워주세요.</div>' : ''))+
    '</div>';
  }

  $('#summary').innerHTML =
    (many ? '<div class="gnote">📌 <b>2주 단위 '+T.periods.length+'건</b>으로 신청됩니다. '+
      '각 블록이 <b>각각</b> 배정시간을 충족해야 합니다.</div>' : '')+
    (many ? T.periods.map(p=>gauge(p)).join('') : gauge(null))+
    (many ? '<div class="gtot"><span>합계</span><b class="'+(over?'over':(done?'ok':''))+'">'+
      h(T.planned)+' / '+h(T.assign)+'h</b></div>' : '')+

    (ws.length ? '<div class="wkstat"><h4>⊙ 주간 확정 현황</h4>'+
      ws.map(w=>{ const on=!!st.locked[w.key];
        return '<div class="r"><span class="dot'+(on?' on':'')+'"></span>'+
               '<span class="nm">'+w.idx+'주차 '+h(weekReal(w.days))+'h</span>'+
               '<span class="st'+(on?' on':'')+'">'+(on?'확정':'미확정')+'</span></div>'; }).join('')+
      '<div class="tot"><span>확정 누적</span><b class="'+(Math.abs(lockedH-T.assign)<0.001?'ok':'')+'">'+h(lockedH)+'h / '+h(T.assign)+'h</b></div>'+
      '</div>' : '')+

    '<div class="stat4">'+
      '<div class="st-c"><div class="k">일평균 계획</div><div class="v">'+h(T.avg)+'h</div></div>'+
      '<div class="st-c"><div class="k">근무일수</div><div class="v">'+T.workDays+'일</div></div>'+
      '<div class="st-c"><div class="k">법정공휴일</div><div class="v'+(T.holDays?' red':'')+'">'+T.holDays+'일</div></div>'+
      '<div class="st-c"><div class="k">휴무일</div><div class="v">'+T.offDays+'일</div></div>'+
    '</div>'+
    '<div class="meta-r"><span>업무 가능</span><b>'+CFG.workOpen+' ~ '+CFG.workClose+' ('+CFG.stepMin+'분 단위)</b></div>'+
    '<div class="meta-r"><span>1일 최대</span><b>'+CFG.maxDailyReal+'시간</b></div>'+
    '<div class="meta-r"><span>특정 주 한도</span><b>'+T.cap+'시간 (2주 단위)</b></div>'+
    '<div class="side-act">'+
      '<button class="btn '+(0?'':'dark')+'" id="sJpg">🖼 신청서 JPG 다운로드</button>'+
      '<button class="btn" id="sPrev">👁 신청서 미리보기</button>'+
    '</div>';

  const ok = validate().length===0;
  ['#sJpg','#sPrev','#btnJpg','#btnPrev'].forEach(s=>{ const b=$(s); if(b) b.disabled = !ok; });
  $('#sJpg').onclick = downloadJpg;
  $('#sPrev').onclick = openPreview;
}

function render(){
  renderPeriod(); renderWeeks(); renderAlert(validate()); renderSummary(); applyBlock();
}

/* ==========================================================================
   5) 신청서(인쇄본) 데이터 & 미리보기
   ========================================================================== */
function docData(){
  const T = totals(), P = T.periods, many = P.length > 1;

  return {
    company: CFG.company,
    unitLabel: '2주 단위 탄력적 근로시간제 신청서',
    unitNote: many ? (periodGap()===0 ? '연속 2건 (총 28일)' : '2건 (1차·2차 사이 '+periodGap()+'일 공백)')+
                     ' · 각 2주가 독립 단위기간입니다' : '',
    rangeText: P.map(p=>p.from+' ~ '+p.to).join('   |   '),
    periods: P.map(p=>({idx:p.idx, from:p.from, to:p.to, assign:p.assign, planned:p.planned, hol:p.hol})),
    many, gap: periodGap(),
    emp: Object.assign({}, st.emp),
    start: st.start, end: st.end, reason: st.reason,
    total: T.planned, assign: T.assign,
    blocks: unitBlocks().map(b=>{
      const rows = b.days.map(ds=>{
        const p = st.plans[ds], c = calcDay(ds), d = s2d(ds);
        let rmk='', kind='';
        if(isWeekend(ds)){ rmk='주말'; kind='wk'; }
        else if(p&&p.hol){ kind='hol'; rmk = (st.autoHol&&st.autoHol[ds]) || '법정공휴일'; }
        else if(p&&p.off){ rmk='자체휴무'; kind='off'; }
        const work = !rmk && c.real>0;
        return {date:ds, dow:DOW[d.getDay()], kind,
                start: work? p.start:'-', end: work? p.end:'-',
                brk: work? h(c.brk)+'h':'-', real: work? h(c.real)+'h':'-', rmk};
      });
      const sub = Math.round(b.days.reduce((a,ds)=>a+calcDay(ds).real,0)*100)/100;
      return {idx:b.idx, from:b.from, to:b.to, rows, sub, pIdx: b.pIdx};
    }),
    stamp: new Date().toLocaleString('ko-KR')
  };
}

/* 비고 표기 규칙 — 자체휴무 초록 / 법정공휴일 빨강 / 주말 회색 */
const RMK = {
  ''   :{cls:'',      row:'',      ink:'#2B2118', bg:null},
  off  :{cls:'c-off', row:'r-off', ink:'#0EA371', bg:'#F2FBF7'},
  hol  :{cls:'c-hol', row:'r-hol', ink:'#DC2743', bg:'#FEF3F6'},
  wk   :{cls:'c-wk',  row:'',      ink:'#9A8B7A', bg:'#FCFAF7'}
};
const rk = k => RMK[k||''] || RMK[''];

function docHTML(D){
  return '<div class="doc" id="docNode">'+
    '<div class="co">'+esc(D.company)+'</div>'+
    '<h2>'+esc(D.unitLabel)+(D.unitNote? '<span style="display:block;font-size:11.5px;font-weight:600;color:var(--ink2);margin-top:5px">'+esc(D.unitNote)+'</span>':'')+'</h2>'+
    '<div class="doc-meta">'+
      '<div><div class="k">신청자</div><div class="v">'+esc(D.emp.name)+' ('+esc(D.emp.empNo)+')'+
        '<small>'+esc(D.emp.dept)+' / '+esc(D.emp.title)+'</small></div></div>'+
      '<div><div class="k">신청 기간'+(D.many?' (2주 단위 2건)':'')+'</div><div class="v" style="font-size:'+(D.many?'13':'14')+'px">'+
        esc(D.rangeText)+'<small>사유: '+esc(D.reason)+'</small></div></div>'+
    '</div>'+
    '<div class="doc-tot"><div class="k">총 근무시간</div><div class="v">'+h(D.total)+'<span>시간</span>'+
      (D.many? '<span style="font-size:11.5px;font-weight:600;color:var(--ink2);margin-left:10px">'+
        D.periods.map(p=>p.idx+'차 '+h(p.planned)+'h').join(' + ')+'</span>':'')+'</div></div>'+
    D.blocks.map((b,i)=>
      ((D.many && (i===0 || D.blocks[i-1].pIdx !== b.pIdx))
        ? (function(){ const p = D.periods[b.pIdx-1];
            return '<div class="uhead" style="margin:18px 0 6px"><span class="ux">'+p.idx+'차 단위기간 (2주)</span>'+
              '<span class="ud">'+p.from+' ~ '+p.to+'</span>'+
              '<span class="us ok">배정 '+h(p.assign)+'h · 계획 '+h(p.planned)+'h'+
              (p.hol? ' (공휴일 '+p.hol+'일 공제)':'')+'</span></div>'; })() : '')+
      '<div class="blk-h"><span class="n">'+b.idx+'주차</span>'+
        '<span class="d">'+b.from+' ~ '+b.to+'</span>'+
        '<span class="s">소계 <b>'+h(b.sub)+'h</b></span></div>'+
      '<table class="dt"><tr><th>일자</th><th>요일</th><th>시작</th><th>종료</th><th>휴게</th><th>실근무</th><th>비고</th></tr>'+
      b.rows.map(r=>'<tr class="'+(r.rmk?'dim ':'')+rk(r.kind).row+'">'+
        '<td>'+r.date+'</td><td>'+r.dow+'</td><td>'+r.start+'</td><td>'+r.end+'</td>'+
        '<td>'+r.brk+'</td><td class="b">'+r.real+'</td>'+
        '<td class="rmk '+rk(r.kind).cls+'">'+esc(r.rmk)+'</td></tr>').join('')+
      '</table>').join('')+
    '<div class="rmk-key">'+
      '<span><i style="background:#0EA371"></i>자체휴무</span>'+
      '<span><i style="background:#DC2743"></i>법정공휴일</span>'+
      '<span><i style="background:#9A8B7A"></i>주말</span></div>'+
    '<div class="doc-f">생성일시: '+esc(D.stamp)+'<br>'+esc(D.company)+' '+CFG.dept+' · 탄력근로 신청 시스템</div>'+
  '</div>';
}

function openPreview(){
  const D = docData();
  $('#modalRoot').innerHTML =
    '<div class="mask" id="mask"><div class="modal">'+
      '<div class="modal-h"><span class="t">📄 신청서 미리보기</span><span class="sp"></span>'+
        '<button class="btn gold" id="mJpg">🖼 JPG 다운로드</button>'+
        '<button class="btn ghost" id="mClose">✕ 닫기</button></div>'+
      docHTML(D)+
    '</div></div>';
  $('#mClose').onclick = closeModal;
  $('#mask').onclick = e=>{ if(e.target.id==='mask') closeModal(); };
  $('#mJpg').onclick = downloadJpg;
}
function closeModal(){ $('#modalRoot').innerHTML=''; }

/* ==========================================================================
   6) JPG 생성 — Canvas 2D로 직접 그림 (외부 라이브러리 불필요)
   ========================================================================== */
function downloadJpg(){
  const D = docData(), S = 2;                 // 2배 해상도
  const W = 900, PAD = 46;
  const F = (sz,w) => (w||400)+' '+sz+'px "Malgun Gothic","맑은 고딕","Apple SD Gothic Neo","Noto Sans KR",sans-serif';

  // --- 1) 높이 먼저 계산
  let y = PAD + 8;
  y += 20 + 34 + 18;                          // 회사명 + 제목 + 구분선
  y += 56 + 16;                               // 신청자/기간 메타
  y += 62 + 22;                               // 총 근무시간 박스
  if(D.unitNote) y += 16;
  D.blocks.forEach((b,i)=>{
    if(D.many && (i===0 || D.blocks[i-1].pIdx !== b.pIdx)) y += 34;
    y += 30 + 26 + b.rows.length*25 + 16; });
  y += 20 + 34;                               // 범례 + 푸터
  const H = y + PAD;

  const cv = document.createElement('canvas');
  cv.width = W*S; cv.height = H*S;
  const x = cv.getContext('2d');
  x.scale(S,S);
  x.textBaseline = 'alphabetic';

  const GOLD='#F2A900', GOLDD='#B8820A', INK='#2B2118', INK2='#6B5B4B', INK3='#9A8B7A', LINE='#F0E9DE';
  x.fillStyle='#FFFFFF'; x.fillRect(0,0,W,H);
  x.fillStyle=GOLD; x.fillRect(0,0,W,6); x.fillRect(0,H-6,W,6);

  const C = { l:PAD, r:W-PAD, w:W-PAD*2 };
  const text=(s,px,py,font,color,align)=>{ x.font=font; x.fillStyle=color; x.textAlign=align||'left'; x.fillText(String(s),px,py); };
  const line=(y0,c)=>{ x.strokeStyle=c||LINE; x.lineWidth=1; x.beginPath(); x.moveTo(C.l,y0+.5); x.lineTo(C.r,y0+.5); x.stroke(); };
  const rrect=(px,py,w,hh,r,fill)=>{ x.beginPath(); x.moveTo(px+r,py);
    x.arcTo(px+w,py,px+w,py+hh,r); x.arcTo(px+w,py+hh,px,py+hh,r);
    x.arcTo(px,py+hh,px,py,r); x.arcTo(px,py,px+w,py,r); x.closePath(); x.fillStyle=fill; x.fill(); };

  y = PAD + 20;
  text(D.company, C.l, y, F(12,700), INK2);
  y += 30;
  text(D.unitLabel, C.l, y, F(23,800), INK);
  if(D.unitNote){ y += 16; text(D.unitNote, C.l, y, F(11.5,600), INK2); }
  y += 16; x.strokeStyle=INK; x.lineWidth=2;
  x.beginPath(); x.moveTo(C.l,y+.5); x.lineTo(C.r,y+.5); x.stroke();
  y += 26;

  // 메타 2열
  const colB = C.l + C.w/2;
  text('신청자', C.l, y, F(11), INK3);
  text('신청 기간'+(D.many?' (2주 단위 2건)':''), colB, y, F(11), INK3);
  y += 19;
  text(D.emp.name+' ('+D.emp.empNo+')', C.l, y, F(15,700), INK);
  text(D.rangeText, colB, y, F(D.many?12.5:15,700), INK);
  y += 17;
  text(D.emp.dept+' / '+D.emp.title, C.l, y, F(12), INK2);
  text('사유: '+D.reason, colB, y, F(12), INK2);
  y += 24;

  // 총 근무시간
  rrect(C.l, y, C.w, 62, 10, '#FFF9EC');
  text('총 근무시간', C.l+18, y+24, F(11), INK2);
  x.font = F(27,800); x.fillStyle=GOLDD; x.textAlign='left';
  x.fillText(h(D.total), C.l+18, y+50);
  const tw = x.measureText(h(D.total)).width;
  text('시간', C.l+18+tw+6, y+50, F(13,600), INK);
  y += 62 + 24;

  // 표
  const CW = [148, 56, 96, 96, 84, 96, C.w-148-56-96-96-84-96];
  const CX = []; let acc=C.l; CW.forEach(w=>{ CX.push(acc); acc+=w; });

  D.blocks.forEach((b,i)=>{
    if(D.many && (i===0 || D.blocks[i-1].pIdx !== b.pIdx)){
      const p = D.periods[b.pIdx-1];
      rrect(C.l, y, C.w, 28, 6, '#FFF6E2');
      x.fillStyle=GOLD; x.fillRect(C.l, y, 4, 28);
      text(p.idx+'차 단위기간 (2주)', C.l+14, y+19, F(12.5,800), INK);
      const pw = x.measureText(p.idx+'차 단위기간 (2주)').width;
      text(p.from+' ~ '+p.to, C.l+14+pw+10, y+19, F(10.5), INK3);
      text('배정 '+h(p.assign)+'h · 계획 '+h(p.planned)+'h', C.r-10, y+19, F(11,700), GOLDD, 'right');
      x.textAlign='left';
      y += 34;
    }
    text(b.idx+'주차', C.l, y+12, F(13.5,700), INK);
    const nw = x.measureText(b.idx+'주차').width;
    text(b.from+' ~ '+b.to, C.l+nw+9, y+12, F(11), INK3);
    x.textAlign='right';
    text('소계 '+h(b.sub)+'h', C.r, y+12, F(12.5,700), GOLDD, 'right');
    x.textAlign='left';
    y += 24;

    x.fillStyle='#F7F1E6'; x.fillRect(C.l, y, C.w, 26);
    ['일자','요일','시작','종료','휴게','실근무','비고'].forEach((t,i)=> text(t, CX[i]+9, y+17, F(11,700), INK2));
    y += 26; line(y,'#E4D8C4');

    b.rows.forEach(r=>{
      const dim = !!r.rmk, R = rk(r.kind);
      if(R.bg){ x.fillStyle=R.bg; x.fillRect(C.l,y,C.w,25); }
      const col = dim? INK3 : INK;
      text(r.date, CX[0]+9, y+17, F(12), col);
      text(r.dow,  CX[1]+9, y+17, F(12,dim?400:700), col);
      text(r.start,CX[2]+9, y+17, F(12), col);
      text(r.end,  CX[3]+9, y+17, F(12), col);
      text(r.brk,  CX[4]+9, y+17, F(12), col);
      text(r.real, CX[5]+9, y+17, F(12,700), col);
      if(r.rmk){                                   // 색 점 + 색 텍스트
        x.fillStyle = R.ink; x.beginPath(); x.arc(CX[6]+13, y+13, 3.2, 0, 6.284); x.fill();
        text(r.rmk, CX[6]+21, y+17, F(11.5,700), R.ink);
      }
      y += 25; line(y);
    });
    y += 16;
  });

  // 범례
  y += 4;
  let lx = C.l;
  [['자체휴무','#0EA371'],['법정공휴일','#DC2743'],['주말','#9A8B7A']].forEach(([t,c])=>{
    x.fillStyle=c; x.beginPath(); x.arc(lx+4, y+4, 4, 0, 6.284); x.fill();
    text(t, lx+13, y+8, F(10.5,600), INK2);
    x.font=F(10.5,600); lx += 13 + x.measureText(t).width + 16;
  });
  y += 16; line(y); y += 18;
  text('생성일시: '+D.stamp, C.l, y, F(10.5), INK3);
  text(D.company+' '+CFG.dept+' · 탄력근로 신청 시스템', C.l, y+14, F(10.5), INK3);

  // 파일명: 사번을 ASCII로 포함해 한글이 제거되는 환경에서도 식별 가능하게 함
  const name = '탄력근로신청서_'+(D.emp.empNo||'')+'_'+(D.emp.name||'신청자')+'_'+
               D.start.replace(/-/g,'')+'-'+D.end.replace(/-/g,'')+'.jpg';

  const done = bl => {
    Store.add(buildRecord(D));
    if(st.view==='admin') renderAdmin();
    deliverImage(bl, cv, name);
  };
  if(cv.toBlob) cv.toBlob(done, 'image/jpeg', 0.94);
  else if(cv.msToBlob) done(cv.msToBlob());          // 구형 IE/Edge
  else done(dataUrlToBlob(cv.toDataURL('image/jpeg', 0.94)));
}

function dataUrlToBlob(u){
  const [meta, b64] = u.split(','), mime = meta.match(/:(.*?);/)[1];
  const bin = atob(b64), arr = new Uint8Array(bin.length);
  for(let i=0;i<bin.length;i++) arr[i] = bin.charCodeAt(i);
  return new Blob([arr], {type:mime});
}

/* ── 이미지 전달 ─────────────────────────────────────────────────────────
   SharePoint 문서 라이브러리·미리보기 iframe·사내 브라우저 정책 등에서
   자동 다운로드가 막히는 경우가 있어, 3중으로 내려받을 수 있게 합니다.
   ① navigator.msSaveBlob (구형 IE/Edge)  ② <a download>  ③ 화면에 띄워 직접 저장 */
function deliverImage(blob, canvas, name){
  let auto = false;
  try{
    if(navigator.msSaveBlob){ navigator.msSaveBlob(blob, name); auto = true; }
    else{
      const a = document.createElement('a');
      if('download' in a){
        const u = URL.createObjectURL(blob);
        a.href = u; a.download = name; a.style.display='none';
        document.body.appendChild(a); a.click();
        setTimeout(()=>{ URL.revokeObjectURL(u); a.remove(); }, 4000);
        auto = true;
      }
    }
  }catch(e){ auto = false; }

  const url = URL.createObjectURL(blob);
  const dataUrl = canvas.toDataURL('image/jpeg', 0.94);   // 우클릭 저장용 (blob 차단 대비)

  $('#modalRoot').innerHTML =
    '<div class="mask" id="mask"><div class="modal" style="max-width:760px">'+
      '<div class="modal-h"><span class="t">✅ 신청서가 생성되었습니다</span><span class="sp"></span>'+
        '<button class="btn gold" id="dlAgain">⬇ 다시 다운로드</button>'+
        '<button class="btn" id="dlNew">↗ 새 창에서 열기</button>'+
        '<button class="btn ghost" id="mClose">✕ 닫기</button></div>'+
      '<div class="card-b">'+
        (inFrame
          ? '<div class="risk bad">⚠ <span>이 페이지가 <b>미리보기 창(iframe) 안에서</b> 열려 있습니다. '+
            '브라우저가 다운로드를 차단할 수 있으니 <b>「새 창에서 열기」</b>를 누르거나, 아래 이미지를 '+
            '<b>마우스 오른쪽 클릭 → 「다른 이름으로 사진 저장」</b> 해주세요.</span></div>'
          : '<div class="risk '+(auto?'ok':'warn')+'">'+(auto?'⬇':'⚠')+' <span>'+
            (auto ? '다운로드를 시작했습니다. <b>다운로드 폴더</b>를 확인해 주세요.<br>'
                  : '자동 다운로드가 차단되었습니다. ')+
            '받아지지 않았다면 아래 이미지를 <b>마우스 오른쪽 클릭 → 「다른 이름으로 사진 저장」</b> 하시면 됩니다.</span></div>')+
        '<div class="hint" style="margin:9px 0 4px">파일명: <b>'+esc(name)+'</b></div>'+
        '<div style="border:1px solid var(--line2);border-radius:10px;overflow:auto;max-height:460px;background:#fff">'+
          '<img id="dlImg" src="'+dataUrl+'" alt="신청서" style="width:100%;display:block">'+
        '</div>'+
        '<div class="info-b" style="margin-top:12px">'+
          '생성된 신청서는 <b>승인 대기</b>로 접수되었습니다. 이 JPG를 직속상사 결재 후 '+
          'Workday → 변경신청 → 유연근무제 신청에 첨부해 주세요.</div>'+
      '</div></div></div>';

  $('#mClose').onclick = ()=>{ URL.revokeObjectURL(url); closeModal(); };
  $('#mask').onclick = e=>{ if(e.target.id==='mask'){ URL.revokeObjectURL(url); closeModal(); } };
  $('#dlAgain').onclick = ()=>{
    if(navigator.msSaveBlob) return navigator.msSaveBlob(blob, name);
    const a=document.createElement('a'); a.href=url; a.download=name;
    document.body.appendChild(a); a.click(); a.remove();
    toast('다운로드를 다시 시도했습니다.');
  };
  $('#dlNew').onclick = ()=>{
    const w = window.open('', '_blank');
    if(!w) return toast('팝업이 차단되었습니다. 이미지를 우클릭해 저장해 주세요.');
    w.document.write('<!doctype html><meta charset="utf-8"><title>'+esc(name)+'</title>'+
      '<body style="margin:0;background:#333;text-align:center">'+
      '<p style="color:#fff;font:13px sans-serif;padding:10px">이미지를 마우스 오른쪽 클릭 → 「다른 이름으로 사진 저장」</p>'+
      '<img src="'+dataUrl+'" style="max-width:100%">');
    w.document.close();
  };
  toast('신청서가 승인 대기로 접수되었습니다.');
}

function buildRecord(D){
  const rows=[];   // 주말·휴무·공휴일 포함 모든 일자를 저장 (엑셀에 그대로 나감)
  D.blocks.forEach(b=> b.rows.forEach(r=> rows.push({
    date:r.date, dow:r.dow, wk:b.idx, unit:b.pIdx, start:r.start, end:r.end,
    brk:r.brk, real:r.real, rmk:r.rmk, kind:r.kind })));
  return {
    id:'S'+Date.now(), status:'pending',
    empNo:D.emp.empNo, name:D.emp.name, dept:D.emp.dept, title:D.emp.title,
    start:D.start, end:D.end, reason:D.reason, total:D.total,
    submitted:new Date().toISOString().slice(0,16).replace('T',' '), rows
  };
}

/* ==========================================================================
   6-B) XLSX 생성기 — 외부 라이브러리 없이 진짜 .xlsx 파일을 만듭니다.
        (ZIP 컨테이너 + CRC32 + OOXML 시트를 직접 작성)
   ========================================================================== */
const CRCT = (()=>{ const t=new Uint32Array(256);
  for(let n=0;n<256;n++){ let c=n; for(let k=0;k<8;k++) c = c&1 ? 0xEDB88320^(c>>>1) : c>>>1; t[n]=c>>>0; }
  return t; })();
function crc32(u8){ let c=0xFFFFFFFF; for(let i=0;i<u8.length;i++) c = CRCT[(c^u8[i])&0xFF]^(c>>>8); return (c^0xFFFFFFFF)>>>0; }
const ENC = new TextEncoder();

/** files: [{name, str}] → .xlsx Blob (STORE 방식, Excel 정상 인식) */
function zipBlob(files){
  const parts=[], cds=[]; let off=0;
  const u16=n=>[n&255,(n>>8)&255], u32=n=>[n&255,(n>>8)&255,(n>>16)&255,(n>>24)&255];
  files.forEach(f=>{
    const nm = ENC.encode(f.name), data = ENC.encode(f.str), crc = crc32(data);
    const lh = new Uint8Array([].concat(
      u32(0x04034b50), u16(20), u16(0), u16(0), u16(0), u16(0),
      u32(crc), u32(data.length), u32(data.length), u16(nm.length), u16(0)));
    parts.push(lh, nm, data);
    cds.push(new Uint8Array([].concat(
      u32(0x02014b50), u16(20), u16(20), u16(0), u16(0), u16(0), u16(0),
      u32(crc), u32(data.length), u32(data.length),
      u16(nm.length), u16(0), u16(0), u16(0), u16(0), u32(0), u32(off))), nm);
    off += lh.length + nm.length + data.length;
  });
  let cdLen=0; cds.forEach(b=> cdLen += b.length);
  const eocd = new Uint8Array([].concat(
    u32(0x06054b50), u16(0), u16(0), u16(files.length), u16(files.length),
    u32(cdLen), u32(off), u16(0)));
  return new Blob(parts.concat(cds, [eocd]), {type:'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'});
}

const xe = s => String(s==null?'':s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&apos;'}[c]));
const colName = n => { let s=''; n++; while(n>0){ const m=(n-1)%26; s=String.fromCharCode(65+m)+s; n=(n-m-1)/26; } return s; };

/* 스타일 인덱스: 0 기본 / 1 제목 / 2 헤더 / 3 숫자 / 4 라벨(굵게) /
   5 자체휴무(초록) / 6 공휴일(빨강) / 7 주말(회색) / 8 소계행 */
const STYLES = `<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<styleSheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">
<fonts count="8">
<font><sz val="10"/><name val="맑은 고딕"/></font>
<font><b/><sz val="15"/><name val="맑은 고딕"/></font>
<font><b/><sz val="10"/><color rgb="FF3A2A12"/><name val="맑은 고딕"/></font>
<font><sz val="10"/><name val="맑은 고딕"/></font>
<font><b/><sz val="10"/><name val="맑은 고딕"/></font>
<font><b/><sz val="10"/><color rgb="FF0EA371"/><name val="맑은 고딕"/></font>
<font><b/><sz val="10"/><color rgb="FFDC2743"/><name val="맑은 고딕"/></font>
<font><sz val="10"/><color rgb="FF9A8B7A"/><name val="맑은 고딕"/></font>
</fonts>
<fills count="6">
<fill><patternFill patternType="none"/></fill>
<fill><patternFill patternType="gray125"/></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FFF2D79A"/><bgColor indexed="64"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FFF2FBF7"/><bgColor indexed="64"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FFFEF3F6"/><bgColor indexed="64"/></patternFill></fill>
<fill><patternFill patternType="solid"><fgColor rgb="FFFFF9EC"/><bgColor indexed="64"/></patternFill></fill>
</fills>
<borders count="2"><border/><border><bottom style="thin"><color rgb="FFD9CDB9"/></bottom></border></borders>
<cellStyleXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" borderId="0"/></cellStyleXfs>
<cellXfs count="9">
<xf fontId="0" fillId="0" borderId="0" xfId="0" applyAlignment="1"><alignment vertical="center"/></xf>
<xf fontId="1" fillId="0" borderId="0" xfId="0" applyFont="1"/>
<xf fontId="2" fillId="2" borderId="1" xfId="0" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>
<xf fontId="3" fillId="0" borderId="0" xfId="0" applyNumberFormat="1" numFmtId="2" applyAlignment="1"><alignment horizontal="right" vertical="center"/></xf>
<xf fontId="4" fillId="0" borderId="0" xfId="0" applyFont="1"/>
<xf fontId="5" fillId="3" borderId="0" xfId="0" applyFont="1" applyFill="1"/>
<xf fontId="6" fillId="4" borderId="0" xfId="0" applyFont="1" applyFill="1"/>
<xf fontId="7" fillId="0" borderId="0" xfId="0" applyFont="1"/>
<xf fontId="4" fillId="5" borderId="1" xfId="0" applyFont="1" applyFill="1" applyBorder="1"/>
</cellXfs>
<cellStyles count="1"><cellStyle name="Normal" xfId="0" builtinId="0"/></cellStyles>
<dxfs count="0"/></styleSheet>`;

/** sheets: [{name, cols:[너비], rows:[[cell,...]]}]  cell = {v, s, n:true} | 값 */
function buildXlsx(sheets){
  const sh = sheets.map((s,i)=>{
    const cols = s.cols ? '<cols>'+s.cols.map((w,j)=>'<col min="'+(j+1)+'" max="'+(j+1)+'" width="'+w+'" customWidth="1"/>').join('')+'</cols>' : '';
    const rows = s.rows.map((r,ri)=>{
      const cs = r.map((c,ci)=>{
        if(c===null||c===undefined||c==='') return '';
        const o = (typeof c==='object') ? c : {v:c};
        const ref = colName(ci)+(ri+1), sty = o.s ? ' s="'+o.s+'"' : '';
        return (o.n && o.v!=='' && isFinite(o.v))
          ? '<c r="'+ref+'"'+sty+'><v>'+Number(o.v)+'</v></c>'
          : '<c r="'+ref+'"'+sty+' t="inlineStr"><is><t xml:space="preserve">'+xe(o.v)+'</t></is></c>';
      }).join('');
      return '<row r="'+(ri+1)+'">'+cs+'</row>';
    }).join('');
    return {name:'xl/worksheets/sheet'+(i+1)+'.xml',
      str:'<?xml version="1.0" encoding="UTF-8" standalone="yes"?><worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main"><sheetViews><sheetView workbookViewId="0"'+(i===0?' tabSelected="1"':'')+'/></sheetViews>'+cols+'<sheetData>'+rows+'</sheetData></worksheet>'};
  });

  const files = [
    {name:'[Content_Types].xml', str:'<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'+
      '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'+
      '<Default Extension="xml" ContentType="application/xml"/>'+
      '<Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'+
      '<Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>'+
      sheets.map((s,i)=>'<Override PartName="/xl/worksheets/sheet'+(i+1)+'.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>').join('')+'</Types>'},
    {name:'_rels/.rels', str:'<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/></Relationships>'},
    {name:'xl/workbook.xml', str:'<?xml version="1.0" encoding="UTF-8" standalone="yes"?><workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"><sheets>'+
      sheets.map((s,i)=>'<sheet name="'+xe(s.name)+'" sheetId="'+(i+1)+'" r:id="rId'+(i+1)+'"/>').join('')+'</sheets></workbook>'},
    {name:'xl/_rels/workbook.xml.rels', str:'<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'+
      sheets.map((s,i)=>'<Relationship Id="rId'+(i+1)+'" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet'+(i+1)+'.xml"/>').join('')+
      '<Relationship Id="rId'+(sheets.length+1)+'" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/></Relationships>'},
    {name:'xl/styles.xml', str:STYLES}
  ].concat(sh);
  return zipBlob(files);
}

function saveBlob(blob, name){
  const u = URL.createObjectURL(blob), a = document.createElement('a');
  a.href=u; a.download=name; document.body.appendChild(a); a.click();
  setTimeout(()=>{ URL.revokeObjectURL(u); a.remove(); }, 1500);
}

/* --- 엑셀 시트 조립 --------------------------------------------------- */
const STATUS_KO = {pending:'승인 대기', approved:'승인 완료', rejected:'반려'};
const rmkStyle = d => { const k = d.kind || (d.rmk==='자체휴무'?'off' : d.rmk==='주말'?'wk' : d.rmk?'hol':'');
  return k==='off'?5 : k==='hol'?6 : k==='wk'?7 : 0; };

/** 개인 1건: 신청 정보 + 일자별 근무표 전체 */
function sheetForOne(r){
  const rows = [
    [{v:CFG.company+' 탄력적 근로시간제 신청 내역', s:1}],
    [],
    [{v:'사번',s:4}, r.empNo, {v:'성명',s:4}, r.name, {v:'부서',s:4}, r.dept, {v:'직급',s:4}, r.title],
    [{v:'신청기간',s:4}, r.start+' ~ '+r.end, {v:'신청사유',s:4}, r.reason,
     {v:'총 근무시간',s:4}, {v:r.total,n:true,s:3}, {v:'상태',s:4}, STATUS_KO[r.status]||r.status],
    [{v:'접수일시',s:4}, r.submitted],
    [],
    [{v:'▣ 일자별 근무계획',s:4}],
    ['일자','요일','주차','시작','종료','휴게(h)','실근무(h)','비고'].map(v=>({v,s:2}))
  ];
  (r.rows||[]).forEach(d=>{
    const s = rmkStyle(d);
    rows.push([
      {v:d.date,s}, {v:d.dow,s}, {v:d.wk? d.wk+'주차':'',s},
      {v:d.start,s}, {v:d.end,s},
      d.rmk? {v:'-',s} : {v:parseFloat(d.brk),n:true,s:3},
      d.rmk? {v:'-',s} : {v:parseFloat(d.real),n:true,s:3},
      {v:d.rmk||'', s}
    ]);
  });
  const work = (r.rows||[]).filter(d=>!d.rmk);
  rows.push([{v:'합계',s:8},{v:'',s:8},{v:'',s:8},{v:'',s:8},{v:'',s:8},{v:'',s:8},
             {v:Math.round(work.reduce((a,d)=>a+parseFloat(d.real||0),0)*100)/100, n:true, s:8},
             {v:'근무 '+work.length+'일', s:8}]);
  rows.push([]);
  rows.push([{v:'※ 비고 색상 — 자체휴무(초록) / 공휴일(빨강) / 주말(회색)', s:7}]);
  return {name:(r.name+'_'+r.empNo).replace(/[\\\/\?\*\[\]:]/g,'').slice(0,28),
          cols:[13,7,8,9,9,10,11,12], rows};
}

/** 목록 요약 시트 */
function sheetList(list, title){
  const rows = [
    [{v:title, s:1}],
    [{v:'생성일시 '+new Date().toLocaleString('ko-KR')+' · 총 '+list.length+'건', s:7}],
    [],
    ['사번','성명','부서','직급','신청기간(시작)','신청기간(종료)','일수','신청사유',
     '총 근무시간(h)','근무일수','자체휴무','공휴일','일평균(h)','상태','접수일시'].map(v=>({v,s:2}))
  ];
  list.forEach(r=>{
    const ds = r.rows||[], work = ds.filter(d=>!d.rmk);
    rows.push([r.empNo, r.name, r.dept, r.title, r.start, r.end,
      {v:diffDays(r.start,r.end)+1, n:true, s:3}, r.reason,
      {v:r.total, n:true, s:3},
      {v:work.length, n:true, s:3},
      {v:ds.filter(d=>d.kind==='off').length, n:true, s:3},
      {v:ds.filter(d=>d.kind==='hol').length, n:true, s:3},
      {v:work.length? Math.round(r.total/work.length*100)/100 : 0, n:true, s:3},
      STATUS_KO[r.status]||r.status, r.submitted]);
  });
  return {name:'신청목록', cols:[11,9,14,11,14,14,6,14,14,9,9,8,10,10,17], rows};
}

/** 전체 일자별 근무표 (한 시트에 모든 사람) */
function sheetAllDays(list){
  const rows = [
    [{v:'일자별 근무계획 전체', s:1}],
    [],
    ['사번','성명','부서','일자','요일','주차','시작','종료','휴게(h)','실근무(h)','비고','신청사유','상태'].map(v=>({v,s:2}))
  ];
  list.forEach(r=> (r.rows||[]).forEach(d=>{
    const s = rmkStyle(d);
    rows.push([{v:r.empNo,s},{v:r.name,s},{v:r.dept,s},
      {v:d.date,s},{v:d.dow,s},{v:d.wk? d.wk+'주차':'',s},{v:d.start,s},{v:d.end,s},
      d.rmk? {v:'-',s} : {v:parseFloat(d.brk),n:true,s:3},
      d.rmk? {v:'-',s} : {v:parseFloat(d.real),n:true,s:3},
      {v:d.rmk||'',s}, {v:r.reason,s}, {v:STATUS_KO[r.status]||r.status,s}]);
  }));
  return {name:'일자별 근무계획', cols:[11,9,14,12,6,8,9,9,10,11,11,14,10], rows};
}

function xlsxOne(r){
  saveBlob(buildXlsx([sheetForOne(r)]),
    '탄력근로_신청내역_'+r.empNo+'_'+r.name+'_'+r.start.replace(/-/g,'')+'.xlsx');
  toast(r.name+' 님의 신청 내역을 엑셀로 다운로드했습니다.');
}
function xlsxMany(list, title, fname){
  if(!list.length) return toast('다운로드할 신청 건이 없습니다.');
  const sheets = [sheetList(list, title), sheetAllDays(list)];
  list.slice(0,18).forEach(r=> sheets.push(sheetForOne(r)));   // 개인별 시트(최대 18명)
  saveBlob(buildXlsx(sheets), fname);
  toast(list.length+'건을 엑셀로 다운로드했습니다.'+(list.length>18?' (개인별 시트는 상위 18명)':''));
}

/* ==========================================================================
   7) 데이터 저장소 — 지금은 메모리, 나중에 SharePoint로 교체
   ========================================================================== */
const Mem = { rows: seed() };
const Store = {
  async all(){ return SP.enabled ? SPStore.all() : Mem.rows.slice(); },
  add(r){ if(SP.enabled) return SPStore.add(r); Mem.rows.unshift(r); },
  setStatus(id,s){ const r=Mem.rows.find(v=>v.id===id); if(r) r.status=s;
                   if(SP.enabled) SPStore.setStatus(id,s); },
  remove(id){ const i=Mem.rows.findIndex(v=>v.id===id); if(i>=0) Mem.rows.splice(i,1);
              if(SP.enabled) return SPStore.remove(id); }
};
/* --- 아래는 온프레미스 SharePoint 준비 후 SP.enabled=true 로만 바꾸면 되는 코드 ---
   같은 origin(SharePoint 사이트 내부)에서 실행되어야 하며,
   Windows 통합인증으로 별도 로그인 없이 동작합니다. */
const SPStore = {
  async digest(){
    const r = await fetch(SP.siteUrl+'/_api/contextinfo', {method:'POST', credentials:'include',
      headers:{'Accept':'application/json;odata=verbose'}});
    return (await r.json()).d.GetContextWebInformation.FormDigestValue;
  },
  async all(){
    const r = await fetch(SP.siteUrl+"/_api/web/lists/getbytitle('"+SP.listSubmissions+"')/items?$top=500&$orderby=Created desc",
      {credentials:'include', headers:{'Accept':'application/json;odata=verbose'}});
    return (await r.json()).d.results.map(i=>({
      id:String(i.Id), status:i.Status, empNo:i.EmpNo, name:i.Title, dept:i.Dept, title:i.JobTitle,
      start:i.StartDate, end:i.EndDate, reason:i.Reason, total:i.TotalHours,
      submitted:(i.Created||'').slice(0,16).replace('T',' '), rows:JSON.parse(i.PlanJson||'[]')
    }));
  },
  async add(rec){
    const dg = await this.digest();
    await fetch(SP.siteUrl+"/_api/web/lists/getbytitle('"+SP.listSubmissions+"')/items", {
      method:'POST', credentials:'include',
      headers:{'Accept':'application/json;odata=verbose','Content-Type':'application/json;odata=verbose','X-RequestDigest':dg},
      body: JSON.stringify({ __metadata:{type:'SP.Data.'+SP.listSubmissions+'ListItem'},
        Title:rec.name, EmpNo:rec.empNo, Dept:rec.dept, JobTitle:rec.title,
        StartDate:rec.start, EndDate:rec.end, Reason:rec.reason,
        TotalHours:rec.total, Status:'pending', PlanJson:JSON.stringify(rec.rows) })
    });
  },
  async setStatus(id, status){
    const dg = await this.digest();
    await fetch(SP.siteUrl+"/_api/web/lists/getbytitle('"+SP.listSubmissions+"')/items("+id+")", {
      method:'POST', credentials:'include',
      headers:{'Accept':'application/json;odata=verbose','Content-Type':'application/json;odata=verbose',
               'X-RequestDigest':dg,'IF-MATCH':'*','X-HTTP-Method':'MERGE'},
      body: JSON.stringify({ __metadata:{type:'SP.Data.'+SP.listSubmissions+'ListItem'}, Status:status })
    });
  },
  async remove(id){
    const dg = await this.digest();
    await fetch(SP.siteUrl+"/_api/web/lists/getbytitle('"+SP.listSubmissions+"')/items("+id+")", {
      method:'POST', credentials:'include',
      headers:{'Accept':'application/json;odata=verbose','X-RequestDigest':dg,
               'IF-MATCH':'*','X-HTTP-Method':'DELETE'}
    });
  }
};

/** 데모용 일자별 근무표 생성 — pattern은 평일 실근무 시간(0이면 자체휴무, -1이면 공휴일) */
function genRows(start, end, pattern, holidays){
  const rows=[]; let i=0, c=start, n=0;
  while(diffDays(c,end) >= 0){
    const d=s2d(c), w=d.getDay(), wk=Math.floor(n/7)+1;
    if(w===0 || w===6){
      rows.push({date:c,dow:DOW[w],wk,start:'-',end:'-',brk:'-',real:'-',rmk:'주말',kind:'wk'});
    }else if((holidays||[]).indexOf(c) >= 0){
      rows.push({date:c,dow:DOW[w],wk,start:'-',end:'-',brk:'-',real:'-',rmk:'법정공휴일',kind:'hol'});
    }else{
      const rl = pattern[i++ % pattern.length];
      if(rl === 0){
        rows.push({date:c,dow:DOW[w],wk,start:'-',end:'-',brk:'-',real:'-',rmk:'자체휴무',kind:'off'});
      }else{
        const brk = rl > 8 ? 1.5 : 1;
        rows.push({date:c,dow:DOW[w],wk,start:'09:00',end:toHM(toMin('09:00')+(rl+brk)*60),
                   brk:brk+'h', real:h(rl)+'h', rmk:'',kind:''});
      }
    }
    c = addDays(c,1); n++;
  }
  return rows;
}
function seed(){
  const A=(id,stt,no,nm,dp,tt,s,e,rs,sub,pat,hol)=>{
    const rows = genRows(s,e,pat,hol);
    const total = Math.round(rows.filter(r=>!r.rmk).reduce((a,r)=>a+parseFloat(r.real),0)*100)/100;
    return {id,status:stt,empNo:no,name:nm,dept:dp,title:tt,start:s,end:e,
            reason:rs,total,submitted:sub,rows};
  };
  return [
    A('S1007','pending','L124311','김서준','디지털파트','매니저','2026-09-07','2026-09-20','프로젝트 수행','2026-08-25 09:12',[10,10,10,10,0,10,10,10,10,0]),
    A('S1006','pending','L118220','박하늘','상품파트','선임매니저','2026-09-01','2026-09-21','결산 업무','2026-08-24 17:40',[11.5,11.5,9,8,0]),
    A('S1005','pending','L129001','윤도현','자산운용파트','매니저','2026-09-14','2026-09-27','업무 집중','2026-08-26 08:30',[9,9,9,9,4]),
    A('S1004','approved','L124092','이유연','HR파트','매니저','2026-08-27','2026-09-09','결산 업무','2026-08-20 11:42',[11.5,11.5,11.5,0,0,11.5,11,8,7],['2026-09-03']),
    A('S1003','approved','L120044','최민재','계리파트','매니저','2026-08-17','2026-08-30','결산 업무','2026-08-12 10:05',[11,11,10,10,0,11,11,8,8,0]),
    A('S1002','approved','L131900','정예린','IT파트','주임','2026-08-10','2026-08-30','프로젝트 수행','2026-08-05 14:22',[10,11,10,9,0]),
    A('S1001','approved','L115402','한지우','준법파트','팀장','2026-07-20','2026-08-02','감사·검사 대응','2026-07-15 09:30',[8,8,8,8,8]),
    A('S1000','approved','L122330','강서윤','디지털파트','선임매니저','2026-07-06','2026-07-19','프로젝트 수행','2026-07-01 13:20',[11.5,11.5,8,8,0,11.5,11.5,9,9,0]),
    A('S0999','approved','L118877','문지호','계리파트','팀장','2026-06-22','2026-07-05','결산 업무','2026-06-17 09:05',[10,10,10,10,0]),
    A('S0998','rejected','L127755','오지훈','영업지원파트','매니저','2026-08-03','2026-08-16','업무 집중','2026-07-30 16:01',[11.5,11.5,11.5,11.5,0]),
    A('S0997','rejected','L133112','배수아','상품파트','주임','2026-06-15','2026-06-28','기타','2026-06-11 10:44',[9,9,9,9,9]),
    A('S0996','approved','L119004','신재원','IT파트','매니저','2026-05-25','2026-06-07','프로젝트 수행','2026-05-20 15:10',[10,10,10,10,0])
  ];
}

/* ==========================================================================
   7-B) 대시보드 집계
   ========================================================================== */
const BAR = '#A87C10';   // 단일 계열 막대 (명도 대비 3:1↑ 검증)

function analytics(rows){
  const today = d2s(new Date()), mon = today.slice(0,7);
  const pend = rows.filter(r=>r.status==='pending');
  const appr = rows.filter(r=>r.status==='approved');
  const wait = r => Math.max(0, diffDays(r.submitted.slice(0,10), today));

  const running = appr.filter(r=> diffDays(r.start,today)>=0 && diffDays(today,r.end)>=0);
  const ending  = appr.filter(r=> diffDays(today,r.end)>=0 && diffDays(today,r.end)<=7);
  const stale   = pend.filter(r=> wait(r) >= 3);
  const thisMon = rows.filter(r=> r.submitted.slice(0,7) === mon);

  const cnt = (arr,f)=>{ const m=new Map(); arr.forEach(r=>{ const k=f(r); m.set(k,(m.get(k)||0)+1); });
    return Array.from(m.entries()).sort((a,b)=>b[1]-a[1]); };

  // 최근 6개월 추이
  const months=[]; const d=new Date();
  for(let i=5;i>=0;i--){ const t=new Date(d.getFullYear(), d.getMonth()-i, 1);
    const k = t.getFullYear()+'-'+String(t.getMonth()+1).padStart(2,'0');
    months.push({k, label:(t.getMonth()+1)+'월', n: rows.filter(r=>r.submitted.slice(0,7)===k).length}); }

  // 근무 강도
  const days = [];
  rows.forEach(r=> (r.rows||[]).forEach(x=>{ if(!x.rmk) days.push(parseFloat(x.real)); }));
  const avgDay = days.length ? Math.round(days.reduce((a,b)=>a+b,0)/days.length*100)/100 : 0;
  const long11 = days.filter(v=>v>=11).length;
  const offCnt = rows.reduce((a,r)=>a+(r.rows||[]).filter(x=>x.kind==='off').length, 0);
  const holCnt = rows.reduce((a,r)=>a+(r.rows||[]).filter(x=>x.kind==='hol').length, 0);
  const avgAppr = appr.length ? Math.round(appr.reduce((a,r)=>a+r.total,0)/appr.length*10)/10 : 0;
  const repeat = cnt(rows, r=>r.empNo+'|'+r.name).filter(([,n])=>n>1).length;

  return {today, pend, appr, rej:rows.filter(r=>r.status==='rejected'),
          running, ending, stale, thisMon, wait,
          maxWait: pend.length ? Math.max.apply(null, pend.map(wait)) : 0,
          byDept: cnt(rows,r=>r.dept), byReason: cnt(rows,r=>r.reason),
          months, avgDay, long11, dayN:days.length, offCnt, holCnt, avgAppr, repeat};
}

/** 가로 막대 — 단일 계열, 값은 직접 라벨 */
function hbar(data, unit){
  if(!data.length) return '<div class="nodata">데이터가 없습니다.</div>';
  const max = Math.max.apply(null, data.map(d=>d[1]));
  return '<div class="chart">'+data.map(([k,v])=>
    '<div class="crow" title="'+esc(k)+' — '+v+(unit||'건')+'">'+
      '<span class="lb">'+esc(k)+'</span>'+
      '<span class="tr"><i style="--bar:'+BAR+';width:'+Math.max(2,v/max*100)+'%"></i></span>'+
      '<span class="vl">'+v+(unit||'건')+'</span></div>').join('')+'</div>';
}
/** 세로 막대 — 시계열 */
function vbar(months){
  const max = Math.max(1, Math.max.apply(null, months.map(m=>m.n)));
  return '<div class="cols">'+months.map(m=>
    '<div class="col" title="'+m.k+' — '+m.n+'건">'+
      '<span class="n">'+m.n+'</span>'+
      '<span class="bar2" style="--bar:'+BAR+';height:'+Math.max(2, m.n/max*82)+'%"></span></div>').join('')+
    '</div><div class="colx">'+months.map(m=>'<div>'+m.label+'</div>').join('')+'</div>';
}
function meter(label, val, unit, pct, color, cap){
  return '<div class="meter"><div class="top"><span>'+label+'</span><b>'+val+
    '<span style="font-size:11px;font-weight:600;color:var(--ink2)">'+unit+'</span></b></div>'+
    '<div class="tr"><i style="width:'+Math.min(100,pct)+'%;background:'+color+'"></i></div>'+
    '<div class="cap">'+cap+'</div></div>';
}

/* ==========================================================================
   8) HR파트 운영
   ========================================================================== */
async function renderAdmin(){
  const host = $('#v-admin');
  if(!st.admin.in){
    host.innerHTML =
      '<div class="lock-wrap"><div class="lock-ic">🔒</div>'+
      '<h2>HR파트 운영자 접근</h2><div class="sub">이 페이지는 HR파트 담당자만 접근 가능합니다.</div>'+
      '<div class="card"><div class="card-h"><span class="ic">🛡</span> 비밀번호 입력</div><div class="card-b">'+
      '<div class="field" style="text-align:left"><label>HR파트 운영 비밀번호<span class="req">*</span></label>'+
      '<div class="pw-wrap"><input class="inp" type="password" id="pw" autocomplete="off">'+
      '<button class="eye" id="pwEye">👁</button></div>'+
      '<div class="hint">초기 비밀번호는 '+CFG.adminInitialPw+'이며, 로그인 후 변경할 수 있습니다.</div></div>'+
      '<button class="btn gold" id="pwGo" style="width:100%;justify-content:center;margin-top:14px;padding:11px">🔓 로그인</button>'+
      '</div></div>'+
      '<div class="hint" style="margin-top:14px">🗄 데이터는 '+(SP.enabled?'SharePoint':'현재 세션')+'에 저장되며, 이력은 HR파트 담당자만 조회할 수 있습니다.</div></div>';
    const go = ()=>{ if($('#pw').value === st.admin.pw){ st.admin.in=true; renderAdmin(); }
                     else { $('#pw').classList.add('err'); toast('비밀번호가 올바르지 않습니다.'); } };
    $('#pwGo').onclick = go;
    $('#pw').onkeydown = e=>{ if(e.key==='Enter') go(); };
    $('#pwEye').onclick = ()=>{ const i=$('#pw'); i.type = i.type==='password'?'text':'password'; };
    return;
  }

  const rows = await Store.all();
  const q = st.admin.q.trim().toLowerCase();
  const match = r => !q || [r.empNo,r.name,r.dept,r.reason].join(' ').toLowerCase().includes(q);
  const by = s => rows.filter(r=>r.status===s);
  const pend=by('pending'), appr=by('approved'), rej=by('rejected');
  const list = ({pending:pend, approved:appr, rejected:rej}[st.admin.tab]).filter(match);
  const LBL = {pending:'승인 대기', approved:'승인 완료', rejected:'반려'};
  const A = analytics(rows);

  host.innerHTML =
    '<div class="page-head"><div>'+
      '<div class="chips"><span class="chip dark">🛡 HR파트 전용</span>'+
        '<span class="chip '+(SP.enabled?'green':'gold')+'">🗄 '+(SP.enabled?'SharePoint 연동':'세션 저장 (연동 전)')+'</span></div>'+
      '<h1>HR파트 운영자 관리</h1>'+
      '<div class="sub">신청 건은 승인 대기로 접수되며, [승인] 후에만 정식 확정됩니다. · 기준일 '+A.today+'</div></div>'+
      '<div class="head-act">'+
        '<button class="btn" id="aRef">↻ 새로고침</button>'+
        '<button class="btn gold" id="aXlsAll">📊 전체 엑셀 다운로드</button>'+
        '<button class="btn" id="aPw">🔑 비밀번호 변경</button>'+
        '<button class="btn dark" id="aOut">↦ 로그아웃</button></div></div>'+

    /* ---------- 운영 알림 ---------- */
    (A.stale.length || A.ending.length
      ? (A.stale.length ? '<div class="risk bad">⚠ <span><b>'+A.stale.length+'건</b>이 3일 이상 승인 대기 중입니다. '+
            '(최장 '+A.maxWait+'일) 처리 지연 건을 우선 검토해 주세요.</span></div>' : '')+
        (A.ending.length ? '<div class="risk warn">📅 <span><b>'+A.ending.length+'건</b>이 이번 주 내 운영 종료 예정입니다. '+
            'M-Office 근무계획 원복 여부를 확인해 주세요.</span></div>' : '')
      : '<div class="risk ok">✓ <span>지연된 승인 대기 건과 임박한 종료 예정 건이 없습니다.</span></div>')+

    /* ---------- KPI ---------- */
    '<div class="stat-cards" style="margin-top:14px">'+
      '<div class="sc a"><div class="k">⧗ 승인 대기</div><div class="v">'+pend.length+'</div>'+
        '<div class="d">'+(pend.length? '최장 대기 '+A.maxWait+'일' : '검토 대기 없음')+'</div></div>'+
      '<div class="sc b"><div class="k">▶ 현재 운영 중</div><div class="v">'+A.running.length+'</div>'+
        '<div class="d">오늘 기준 탄력근로 적용 인원</div></div>'+
      '<div class="sc"><div class="k">📅 이번 주 종료 예정</div><div class="v">'+A.ending.length+'</div>'+
        '<div class="d">근태 원복 확인 필요</div></div>'+
      '<div class="sc"><div class="k">📈 이번 달 신청</div><div class="v">'+A.thisMon.length+'</div>'+
        '<div class="d">누적 '+rows.length+'건 · 재신청자 '+A.repeat+'명</div></div>'+
    '</div>'+

    /* ---------- 차트 ---------- */
    '<div class="dash">'+
      '<div class="card plain"><div class="card-h"><span class="ic">🏢</span> 부서별 신청 건수</div>'+
        '<div class="card-b">'+hbar(A.byDept.slice(0,8))+
        '<div class="legend"><span><i style="background:'+BAR+'"></i>신청 건수 (전체 상태 합계)</span></div></div></div>'+

      '<div class="card plain"><div class="card-h"><span class="ic">🏷</span> 신청사유 분포</div>'+
        '<div class="card-b">'+hbar(A.byReason)+
        '<div class="legend"><span><i style="background:'+BAR+'"></i>신청 건수 · 제도 개선 근거로 활용</span></div></div></div>'+

      '<div class="card plain"><div class="card-h"><span class="ic">📈</span> 월별 신청 추이 (최근 6개월)</div>'+
        '<div class="card-b">'+vbar(A.months)+
        '<div class="legend"><span><i style="background:'+BAR+'"></i>월별 접수 건수</span></div></div></div>'+

      '<div class="card plain"><div class="card-h"><span class="ic">🔥</span> 근무 강도 및 제도 이용</div>'+
        '<div class="card-b">'+
        meter('평균 1일 실근무', A.avgDay, 'h', A.avgDay/CFG.maxDailyReal*100,
              A.avgDay>=11?'#DC2743':A.avgDay>=10?'#E8A33D':'#0EA371',
              '소정 8h · 1일 한도 '+CFG.maxDailyReal+'h 기준')+
        meter('11시간 이상 근무일 비중', A.dayN? Math.round(A.long11/A.dayN*1000)/10:0, '%',
              A.dayN? A.long11/A.dayN*100:0,
              (A.dayN&&A.long11/A.dayN>=.4)?'#DC2743':'#A87C10',
              '전체 근무일 '+A.dayN+'일 중 '+A.long11+'일 · 장시간 근로 모니터링')+
        '<div class="stat4" style="margin:14px 0 0">'+
          '<div class="st-c"><div class="k">승인 평균 근무</div><div class="v">'+A.avgAppr+'h</div></div>'+
          '<div class="st-c"><div class="k">승인율</div><div class="v">'+
            (rows.length? Math.round(A.appr.length/rows.length*100):0)+'%</div></div>'+
          '<div class="st-c"><div class="k">자체휴무 사용</div><div class="v">'+A.offCnt+'일</div></div>'+
          '<div class="st-c"><div class="k">공휴일 포함</div><div class="v">'+A.holCnt+'일</div></div>'+
        '</div></div></div>'+
    '</div>'+

    /* ---------- 이력 관리 ---------- */
    '<div class="card plain" style="margin-top:16px"><div class="card-h"><span class="ic">👥</span> 신청 이력 관리'+
      '<div style="margin-left:auto;display:flex;gap:8px;align-items:center">'+
      '<div class="search"><span class="mag">🔍</span>'+
      '<input class="inp" id="aQ" placeholder="사번, 성명, 부서, 사유 검색" value="'+esc(st.admin.q)+'"></div>'+
      '<button class="btn" id="aXlsTab">📊 이 목록 엑셀</button></div></div>'+
      '<div class="card-b">'+
      '<div class="sub" style="margin:-8px 0 12px">행을 클릭하면 일자별 근무계획을 확인할 수 있고, '+
        '「엑셀」 버튼으로 해당 직원의 신청 내역 전체(일자별 근무표 포함)를 내려받습니다.</div>'+
      '<div class="subtabs">'+
        ['pending','approved','rejected'].map(k=>
          '<button class="subtab'+(st.admin.tab===k?' on':'')+'" data-tab="'+k+'">'+
          ({pending:'⧗',approved:'✓',rejected:'⊘'}[k])+' '+LBL[k]+
          '<span class="cnt">'+({pending:pend,approved:appr,rejected:rej}[k]).length+'</span></button>').join('')+
      '</div>'+
      (list.length ? tableHTML(list) :
        '<div class="empty-note">'+LBL[st.admin.tab]+' 상태의 신청 건이 없습니다.</div>')+
      '</div></div>'+

    spPanel()+

    '<div class="foot-note">🗄 신청 → 승인 대기 → HR파트 승인/반려 순으로 처리됩니다.</div>';

  $('#aRef').onclick = ()=>{ renderAdmin(); toast('목록을 새로고침했습니다.'); };
  $('#aOut').onclick = ()=>{ st.admin.in=false; renderAdmin(); };
  $('#aPw').onclick  = changePw;
  $('#aXlsAll').onclick = ()=> xlsxMany(rows, CFG.company+' 탄력근로 신청 전체 내역',
    '탄력근로_신청내역_전체_'+A.today.replace(/-/g,'')+'.xlsx');
  $('#aXlsTab').onclick = ()=> xlsxMany(list, CFG.company+' 탄력근로 신청 내역 — '+LBL[st.admin.tab],
    '탄력근로_신청내역_'+LBL[st.admin.tab].replace(/\s/g,'')+'_'+A.today.replace(/-/g,'')+'.xlsx');
  $$('#v-admin [data-xls]').forEach(b=> b.onclick = e=>{
    e.stopPropagation();
    const r = rows.find(v=>v.id===b.dataset.xls); if(r) xlsxOne(r); });

  const go = $('#spGo');
  if(go) go.onclick = async ()=>{
    go.disabled = true; go.textContent = '⏳ 확인 중…';
    const res = await spConnect($('#spUrl').value.trim());
    toast(res.ok ? 'SharePoint에 연결되었습니다.' : '연결 실패 — ' + res.title);
    renderAdmin();
  };
  const off = $('#spOff');
  if(off) off.onclick = ()=>{ SP.enabled=false; SP.status='off'; SP.info=null; renderAdmin(); toast('연결을 해제했습니다.'); };
  const ec = $('#envCopy');
  if(ec) ec.onclick = ()=>{
    const e = envInfo(), txt = Object.keys(e).map(k=>k+': '+e[k]).join('\n');
    const ta = document.createElement('textarea');
    ta.value = txt; ta.style.position='fixed'; ta.style.opacity='0';
    document.body.appendChild(ta); ta.select();
    try{ document.execCommand('copy'); toast('환경 정보를 복사했습니다.'); }
    catch(err){ toast('복사에 실패했습니다. 화면의 표를 직접 전달해 주세요.'); }
    ta.remove();
  };
  $$('#v-admin .subtab').forEach(b=> b.onclick = ()=>{ st.admin.tab=b.dataset.tab; st.admin.open=null; st.admin.del=null; renderAdmin(); });
  const qi = $('#aQ');
  if(qi) qi.oninput = ()=>{ st.admin.q = qi.value; const p=qi.selectionStart; renderAdmin().then(()=>{
    const n=$('#aQ'); if(n){ n.focus(); n.setSelectionRange(p,p); } }); };
  $$('#v-admin tr.clk').forEach(tr=> tr.onclick = e=>{
    if(e.target.closest('button')) return;
    st.admin.open = st.admin.open===tr.dataset.id ? null : tr.dataset.id; renderAdmin(); });
  $$('#v-admin [data-set]').forEach(b=> b.onclick = ()=>{
    Store.setStatus(b.dataset.id, b.dataset.set);
    toast(b.dataset.set==='approved'?'승인 처리했습니다.':b.dataset.set==='rejected'?'반려 처리했습니다.':'승인 대기로 되돌렸습니다.');
    renderAdmin(); });
  $$('#v-admin [data-del]').forEach(b=> b.onclick = e=>{
    e.stopPropagation();
    st.admin.del = (st.admin.del === b.dataset.del) ? null : b.dataset.del;
    st.admin.open = null; renderAdmin(); });
  $$('#v-admin [data-delok]').forEach(b=> b.onclick = async e=>{
    e.stopPropagation();
    const r = rows.find(v=>v.id===b.dataset.delok);
    await Store.remove(b.dataset.delok);
    st.admin.del = null; renderAdmin();
    toast((r? r.name+' 님의 ':'')+'신청 내역을 삭제했습니다.'); });
  $$('#v-admin [data-delno]').forEach(b=> b.onclick = e=>{
    e.stopPropagation(); st.admin.del = null; renderAdmin(); });
}

/* ---------- SharePoint 연동 패널 ---------- */
function spPanel(){
  const local = location.protocol === 'file:';
  const guess = SP.siteUrl || spAutoDetect();
  const i = SP.info;

  const state = SP.enabled
    ? '<div class="risk ok">✓ <span><b>연동됨</b> — 신청 이력이 SharePoint 리스트에 저장되고, HR파트가 전체 내역을 조회할 수 있습니다.</span></div>'
    : local
      ? '<div class="risk bad">🚫 <span><b>로컬 파일로 실행 중입니다.</b> 지금은 이 브라우저 안에서만 데이터가 유지되며, '+
        '사이트 주소를 넣어도 연동되지 않습니다. 아래 안내를 확인해 주세요.</span></div>'
      : '<div class="risk warn">⚠ <span><b>연동 전</b> — 신청 이력이 브라우저 세션에만 보관됩니다. (새로고침 시 초기화)</span></div>';

  const diag = i ? '<div class="risk '+(i.ok?'ok':'bad')+'" style="margin-top:10px">'+(i.ok?'✓':'✕')+
      ' <span><b>'+esc(i.title)+'</b><br>'+esc(i.msg)+(i.how? '<br><b>조치:</b> '+esc(i.how):'')+'</span></div>' : '';

  return '<div class="card" style="margin-top:16px"><div class="card-h"><span class="ic">🗄</span> SharePoint 연동'+
    '<span class="chip '+(SP.enabled?'green':'gold')+'" style="margin-left:8px">'+(SP.enabled?'연결됨':'미연결')+'</span></div>'+
    '<div class="card-b">'+ state +

    '<div class="field" style="margin-top:14px">'+
      '<label>SharePoint 사이트 주소</label>'+
      '<div style="display:flex;gap:8px;flex-wrap:wrap">'+
        '<input class="inp" id="spUrl" style="flex:1;min-width:240px" value="'+esc(guess)+'" '+
          'placeholder="예: http://sp.사내도메인/sites/FlexWork">'+
        '<button class="btn gold" id="spGo">🔌 연결 테스트</button>'+
        (SP.enabled? '<button class="btn ghost" id="spOff">연결 해제</button>':'')+
      '</div>'+
      '<div class="hint">'+(local
        ? '⚠ 현재 로컬 파일로 열려 있어 자동 인식이 불가합니다.'
        : '앱이 SharePoint 사이트 안에서 실행되면 이 값이 <b>자동으로 인식</b>됩니다. (현재 감지: '+esc(spAutoDetect()||'없음')+')')+
      '</div>'+
    '</div>'+ diag +

    '<div class="info-b" style="margin-top:14px">'+
      '<b>💡 링크만 넣으면 되나요?</b><br>'+
      '엄밀히는 <b>이 HTML 파일이 SharePoint와 같은 주소에서 실행되어야</b> 합니다. '+
      '브라우저 보안(동일 출처 정책) 때문이며, 주소를 정확히 적어도 파일이 밖에 있으면 차단됩니다.<br>'+
      '<b>가장 간단한 방법:</b> 이 HTML을 만들어 두신 SharePoint 사이트의 문서 라이브러리(사이트 자산 등)에 업로드하고, '+
      '그 파일 주소를 전사에 공지하세요. 그러면 사이트 주소를 <b>입력할 필요도 없이</b> 자동 연동됩니다.'+
    '</div>'+

    '<div style="margin-top:14px">'+
      '<div style="font-size:12.5px;font-weight:700;margin-bottom:8px">📋 필요한 리스트 2개</div>'+
      Object.keys(LIST_SCHEMA).map(nm=>
        '<div style="margin-bottom:10px"><div style="font-size:12px;font-weight:700;color:var(--gold-d);margin-bottom:4px">'+nm+'</div>'+
        '<div style="overflow-x:auto"><table class="dt"><tr><th>내부 이름</th><th>유형</th><th>설명</th></tr>'+
        LIST_SCHEMA[nm].map(c=>'<tr><td class="b">'+c[0]+'</td><td>'+c[1]+'</td><td>'+c[2]+'</td></tr>').join('')+
        '</table></div></div>').join('')+
      '<div class="hint">※ <b>SubmissionLogs</b> 권한을 「항목 만들기 및 사용자가 만든 항목 편집」으로 두면 '+
      '임직원은 본인 신청 건만, HR파트 그룹은 전체를 조회하게 되어 비밀번호 화면 없이도 권한이 분리됩니다.</div>'+
    '</div>'+

    '<div style="margin-top:16px;border-top:1px solid var(--line);padding-top:14px">'+
      '<div style="display:flex;align-items:center;gap:8px;margin-bottom:8px">'+
        '<div style="font-size:12.5px;font-weight:700">🩺 실행 환경 진단</div>'+
        '<button class="btn ghost" id="envCopy" style="margin-left:auto;padding:4px 10px;font-size:11.5px">📋 복사</button></div>'+
      '<div class="hint" style="margin:0 0 8px">JPG 다운로드가 안 될 때 이 정보를 IT 담당자에게 전달하면 원인 파악이 빨라집니다.</div>'+
      '<table class="envtbl">'+Object.keys(envInfo()).map(k=>
        '<tr><td>'+k+'</td><td>'+esc(envInfo()[k])+'</td></tr>').join('')+'</table>'+
    '</div>'+
    '</div></div>';
}

function tableHTML(list){
  return '<div style="overflow-x:auto"><table class="adm">'+
    '<tr><th style="width:32px"></th><th>사번</th><th>성명</th><th>부서 / 직급</th><th>신청 기간</th><th>사유</th>'+
    '<th style="text-align:right">총 근무</th><th>접수일시</th><th>상태</th><th style="text-align:right">처리</th></tr>'+
    list.map(r=>{
      const open = st.admin.open===r.id, del = st.admin.del===r.id;
      const pill = r.status==='pending'?'<span class="pill p">⧗ 승인 대기</span>'
                 : r.status==='approved'?'<span class="pill a">✓ 승인 완료</span>'
                 : '<span class="pill r">⊘ 반려</span>';
      const act = '<button class="btn ghost" data-xls="'+r.id+'" title="이 직원의 신청 내역 + 일자별 근무표 엑셀">📊 엑셀</button>'+
        (r.status==='pending'
        ? '<button class="btn ok" data-set="approved" data-id="'+r.id+'">승인</button>'+
          '<button class="btn no" data-set="rejected" data-id="'+r.id+'">반려</button>'
        : '<button class="btn ghost" data-set="pending" data-id="'+r.id+'">↺ 되돌리기</button>');
      let out = '<tr class="clk'+(del?' delrow':'')+'" data-id="'+r.id+'">'+
        '<td><button class="xdel" data-del="'+r.id+'" title="이 신청 내역 삭제">✕</button></td>'+
        '<td><b>'+esc(r.empNo)+'</b></td><td>'+esc(r.name)+'</td>'+
        '<td>'+esc(r.dept)+' / '+esc(r.title)+'</td>'+
        '<td>'+r.start+' ~ '+r.end+'</td><td>'+esc(r.reason)+'</td>'+
        '<td style="text-align:right"><b>'+h(r.total)+'h</b></td>'+
        '<td style="color:var(--ink3)">'+esc(r.submitted)+'</td>'+
        '<td>'+pill+'</td><td><div class="act">'+act+'</div></td></tr>';
      if(del){
        out += '<tr class="detail delconf"><td colspan="10"><div class="detail-in" '+
          'style="display:flex;align-items:center;gap:12px;flex-wrap:wrap">'+
          '<span style="color:var(--red);font-weight:700">⚠ 이 신청 내역을 삭제할까요?</span>'+
          '<span style="font-size:12px;color:var(--ink2)">'+esc(r.name)+' ('+esc(r.empNo)+') · '+
            r.start+' ~ '+r.end+' · '+h(r.total)+'h — <b>되돌릴 수 없습니다.</b></span>'+
          '<span style="margin-left:auto;display:flex;gap:6px">'+
            '<button class="btn no" data-delok="'+r.id+'">🗑 삭제</button>'+
            '<button class="btn ghost" data-delno="1">취소</button></span>'+
          '</div></td></tr>';
      }
      if(open){
        out += '<tr class="detail"><td colspan="10"><div class="detail-in">'+
          (r.rows && r.rows.length
            ? '<table class="dt" style="max-width:660px"><tr><th>일자</th><th>요일</th><th>주차</th>'+
              '<th>시작</th><th>종료</th><th>휴게</th><th>실근무</th><th>비고</th></tr>'+
              r.rows.map(v=>{ const K = rk(v.kind);
                return '<tr class="'+(v.rmk?'dim ':'')+K.row+'"><td>'+v.date+'</td><td>'+(v.dow||'')+'</td>'+
                '<td>'+(v.wk? v.wk+'주차':'')+'</td><td>'+v.start+'</td><td>'+v.end+'</td>'+
                '<td>'+v.brk+'</td><td class="b">'+v.real+'</td>'+
                '<td class="rmk '+K.cls+'">'+(v.rmk||'')+'</td></tr>'; }).join('')+'</table>'+
              '<div class="rmk-key"><span><i style="background:#0EA371"></i>자체휴무</span>'+
              '<span><i style="background:#DC2743"></i>법정공휴일</span>'+
              '<span><i style="background:#9A8B7A"></i>주말</span></div>'
            : '<span style="font-size:12px;color:var(--ink3)">일자별 근무계획 상세가 저장되지 않은 건입니다.</span>')+
          '</div></td></tr>';
      }
      return out;
    }).join('')+'</table></div>';
}

function changePw(){
  $('#modalRoot').innerHTML =
    '<div class="mask" id="mask"><div class="modal" style="max-width:400px">'+
      '<div class="modal-h"><span class="t">🔑 비밀번호 변경</span><span class="sp"></span>'+
      '<button class="btn ghost" id="mClose">✕</button></div>'+
      '<div class="card-b">'+
        '<div class="field"><label>현재 비밀번호</label><input class="inp" type="password" id="p0"></div>'+
        '<div class="field" style="margin-top:11px"><label>새 비밀번호</label><input class="inp" type="password" id="p1"></div>'+
        '<div class="field" style="margin-top:11px"><label>새 비밀번호 확인</label><input class="inp" type="password" id="p2"></div>'+
        '<button class="btn gold" id="pSave" style="width:100%;justify-content:center;margin-top:15px;padding:10px">저장</button>'+
        '<div class="hint" style="margin-top:9px">※ 연동 전에는 세션에만 반영됩니다. SharePoint 연동 후 AdminSettings 리스트에 저장됩니다.</div>'+
      '</div></div></div>';
  $('#mClose').onclick = closeModal;
  $('#mask').onclick = e=>{ if(e.target.id==='mask') closeModal(); };
  $('#pSave').onclick = ()=>{
    if($('#p0').value !== st.admin.pw) return toast('현재 비밀번호가 올바르지 않습니다.');
    if($('#p1').value.length < 4)      return toast('새 비밀번호는 4자 이상이어야 합니다.');
    if($('#p1').value !== $('#p2').value) return toast('새 비밀번호가 서로 다릅니다.');
    st.admin.pw = $('#p1').value; closeModal(); toast('비밀번호를 변경했습니다.');
  };
}

/* ==========================================================================
   9) 화면 전환 / 이벤트
   ========================================================================== */
function setView(v){
  st.view = v;
  $('#v-form').classList.toggle('hide', v!=='form');
  $('#v-standards').classList.toggle('hide', v!=='standards');
  $('#v-admin').classList.toggle('hide', v!=='admin');
  $$('.tab').forEach(b=> b.classList.toggle('on', b.dataset.view===v));
  $('#navAdmin').classList.toggle('dark', v==='admin');
  window.scrollTo(0,0);
  if(v==='admin') renderAdmin();
}
let toastT;
function toast(m, undo, label){
  const t = $('#toast');
  t.innerHTML = '';
  const s = document.createElement('span'); s.textContent = m; t.appendChild(s);
  if(undo){
    const b = document.createElement('button');
    b.className = 'tbtn'; b.textContent = label || '↩ 되돌리기';
    b.onclick = ()=>{ t.classList.remove('on'); clearTimeout(toastT); undo(); };
    t.appendChild(b);
  }
  t.classList.add('on');
  clearTimeout(toastT);
  toastT = setTimeout(()=> t.classList.remove('on'), undo ? 7000 : 2600);
}

function bind(){
  $$('.tab, [data-view]').forEach(b=>{ if(b.dataset.view) b.onclick = ()=> setView(b.dataset.view); });
  $('#navAdmin').onclick = ()=> setView('admin');

  const map = {'#f-empNo':'empNo','#f-name':'name','#f-dept':'dept','#f-title':'title'};
  Object.keys(map).forEach(s=> $(s).oninput = ()=>{ st.emp[map[s]] = $(s).value; renderAlert(validate()); renderSummary(); });
  $('#f-preg').onchange = ()=>{ st.emp.preg = $('#f-preg').checked; render(); };

  const rs = $('#f-reason');
  rs.innerHTML = '<option value="">선택해 주세요</option>'+CFG.reasons.map(r=>'<option>'+r+'</option>').join('');
  rs.onchange = ()=>{ st.reason = rs.value; render(); };

  $('#f-start').onchange = ()=>{
    st.start = $('#f-start').value;
    if(st.preset === 4) st.start2 = defaultStart2();
    syncEnd();
    st.locked = {}; st.plans = {}; applyAutoHolidays(); render();
  };

  $('#btnPrev').onclick = openPreview;
  $('#btnJpg').onclick  = downloadJpg;
  $('#btnResetAll').onclick = resetAllWeeks;
  $('#btnReset').onclick = ()=>{
    st.emp={empNo:'',name:'',dept:'',title:'',preg:false};
    st.start=''; st.start2=''; st.end=''; st.preset=null; st.reason=''; st.plans={}; st.locked={}; st.autoHol={};
    ['#f-empNo','#f-name','#f-dept','#f-title','#f-start','#f-reason'].forEach(s=> $(s).value='');
    $('#f-preg').checked=false; render(); toast('입력 내용을 초기화했습니다.');
  };
  document.addEventListener('keydown', e=>{ if(e.key==='Escape') closeModal(); });
}

$('#coName').textContent = CFG.company;
if(inFrame){
  $('#frameBar').classList.remove('hide');
  $('#openTop').onclick = ()=>{ window.open(location.href, '_blank'); };
}
bind(); render();
</script>
</body>
</html>
