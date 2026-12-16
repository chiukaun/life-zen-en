%% This page is the Life Dashboard. View it in Reading mode; on your phone it becomes the phone layout. Install the Dataview plugin first and turn on "Enable JavaScript Queries" in its settings. The data is recalculated from your files every time you open it and whenever a file in the vault changes; checking a box on screen edits that line in today's schedule file. If there's no schedule file for today yet (for example, right after you download this), it shows the most recent day that has data. %%

```dataviewjs
// Life Dashboard
// Data: calculated from the files in your vault the moment you open it; nothing is written to any file. When Dataview sees a file change in the vault, it redraws this block on its own (about 2.5 seconds).
// Files it reads: 001 Life Log (schedule, journal, food, workouts), 003 Life Notes (Nutrition Targets, Fridge and Shopping List, Road Map, Spending Principles), 004 Work (Ticket Board, tickets), 005 Spending
// Write-backs: only checkboxes write to files. They edit that line in today's schedule file ([ ] <-> [x], " | ✅ Done HH:MM" appended to the Top priority line, the lines under "🧹 Today's small stuff"); workout checks edit that line in Workout Checklist, and reps go into Rep Log.

// ==== Settings
const MOVE_HOURS = ["12:30", "13:00"];   // Band sets at home get done in this window (the half-hour lunch break); the workout card only nudges you inside it
const REST_SEC = 120;                     // After you log reps for a set, it counts down this many seconds (rest between sets), then reminds you to do the next set; inside the window above, if it has been this long since the last check and no countdown is running, it also reminds you
const REST_BEEP = 0.3;                    // Volume of the three beeps when rest is over (0 to 1), 0 means silent; the dashboard has to be open (another tab counts), and on the phone only while you are in Obsidian
const KW_FIX = {};                        // The sign on each map building is picked from the ticket name; if it picks badly, set it here, e.g. { 15: "Color" }
const WX_AT = { name: "Logan Square", lat: 41.92, lon: -87.71 };   // Where the weather is for: only the center of the neighborhood, never an address; change this line if you move or travel (e.g. { name: "Lisbon", lat: 38.72, lon: -9.14 })
const BREAK_MIN = 20;                     // Minutes the focus timer counts down after you tap "Start", then it reminds you to take a break (inside the window above it tells you to do the next set); focus timer only, unrelated to rest between sets

// ════════ Look: to change how it looks, only edit this part ════════
// Block names: top date | now the current item (with the focus timer) | wx weather | quest 1️⃣ 2️⃣ | chore today's small stuff | move workout | plan today's schedule | stats today's numbers (left column food, what I ate today, shopping; right column body, spending; deficit and waist chart at the bottom) | wait ⏳ waiting on | undone unfinished tasks | diary today's log
// Where things go: edit the two grid-template-areas below (one column on narrow screens, three on wide); writing a block name puts it in that cell; the narrow/wide cutoff is a dashboard width of 900
// Wide layout: the bottoms of the schedule, middle and right columns line up (the last card in the shorter column stretches); the schedule cell follows the height of the other two columns and scrolls when it has a lot
// Below the first screen: the week calendar (.ld-calsec) and the map (.ld-mapsec), in that order
// Three size levels: the current item is biggest -> 1️⃣ 2️⃣ -> everything else
const LOOK = `
.ld-dash{display:grid;grid-template-columns:minmax(0,1fr);gap:0 18px;align-items:start;max-width:760px;margin:0 auto;
  grid-template-areas:"top" "now" "wx" "quest" "chore" "move" "wait" "undone" "plan" "stats" "diary"}
.ld-col{display:contents}
.lm-acts{display:flex;gap:10px;align-items:center}.lm-skip{cursor:pointer;color:var(--wsoft);border:2px solid currentColor;padding:3px 10px;opacity:.85}.lm-skip:hover{opacity:1}.lm-card.skip{opacity:.4}
@container ld (min-width:900px){
  .ld-dash{max-width:1500px;grid-template-columns:minmax(0,1.25fr) minmax(0,1fr) minmax(0,1fr);grid-template-rows:auto minmax(min-content,0px) minmax(min-content,0px) minmax(min-content,0px) auto auto;
    grid-template-areas:
      "top   top   top"
      "now   now   side"
      "quest quest side"
      "chore chore side"
      "plan  mid   side"
      "diary diary diary"}
  .ld-col{display:flex;flex-direction:column;min-width:0;align-self:stretch}
  .ld-col>.ld-cell:last-child{flex:1;display:flex;flex-direction:column}
  .ld-col>.ld-cell:last-child>.ld-win{flex:1}
  /* The schedule cell does not stretch this row: its height follows the middle and right columns, and it scrolls if it does not fit */
  .ld-a-plan{align-self:stretch;contain:size;min-height:560px;display:flex;flex-direction:column}
  .ld-a-plan>.ld-plan{flex:1;min-height:0;display:flex;flex-direction:column}
  .ld-plan-in{flex:1;min-height:0;overflow-y:auto;scrollbar-width:thin}
}
.ld-a-mid{grid-area:mid}.ld-a-side{grid-area:side}
.ld-a-top{grid-area:top}.ld-a-now{grid-area:now}.ld-a-move{grid-area:move}.ld-a-quest{grid-area:quest}.ld-a-plan{grid-area:plan}
.ld-a-chore{grid-area:chore}.ld-a-stats{grid-area:stats}.ld-a-diary{grid-area:diary}.ld-a-wx{grid-area:wx}.ld-a-wait{grid-area:wait}.ld-a-undone{grid-area:undone}
/* Today's numbers: left and right columns stack on their own (left food -> what I ate today, shopping; right body -> spending), the deficit and waist chart spans the bottom */
.ld-stats{grid-template-rows:auto auto;align-content:start}
.ld-st-l,.ld-st-r{min-width:0;display:flex;flex-direction:column}
.ld-st-r{border-left:2px solid var(--wrule)}
.ld-st-l>.ld-stat,.ld-st-r>.ld-stat{border-left:0}
.ld-st-l>.ld-stat+*,.ld-st-r>.ld-stat+*{border-top:2px solid var(--wrule)}
.ld-st-l .ld-row,.ld-st-r .ld-row{flex-wrap:wrap}.ld-st-l .ld-row b,.ld-st-r .ld-row b{margin-left:auto}
.ld-stat.wide.ld-tr{grid-column:1/-1}
/* What I ate today, shopping list: in a narrow column the status goes under the name, one meal takes two lines */
.ld-eatmenu .ld-cmd:first-child{border-top:0}
.ld-eatmenu .ld-cmd>summary{flex-wrap:wrap;gap:3px 8px;padding:11px 10px 11px 8px}
.ld-eatmenu .ld-cmd>summary .nm{font-size:15px}
.ld-eatmenu .ld-cmd>summary .st{margin-left:0;flex-basis:100%;text-align:left;padding-left:18px}
.ld-eatmenu .ld-cmd .in{padding:0 10px 12px 12px}
.ld-eatmenu .ld-meal{grid-template-columns:70px minmax(0,1fr);gap:0 6px}
.ld-eatmenu .ld-meal .n{grid-column:2;text-align:left}
.ld-eatmenu .ld-bag{grid-template-columns:minmax(0,1fr)}
/* Opening any of what I ate, shopping or spending categories: today's numbers become one column (left on top, right below) and the list uses the full card width; closing goes back to two columns */
.ld-stats:has(details[open]){grid-template-columns:minmax(0,1fr)}
.ld-stats:has(details[open]) .ld-st-r{border-left:0;border-top:2px solid var(--wrule)}
.ld-stats:has(details[open]) .ld-eatmenu .ld-cmd>summary{flex-wrap:nowrap;padding:11px 16px 11px 14px}
.ld-stats:has(details[open]) .ld-eatmenu .ld-cmd>summary .st{margin-left:auto;flex-basis:auto;text-align:right;padding-left:0}
.ld-stats:has(details[open]) .ld-eatmenu .ld-cmd .in{padding:0 16px 14px 33px}
.ld-stats:has(details[open]) .ld-eatmenu .ld-meal{grid-template-columns:76px minmax(0,1fr) auto;gap:0 10px}
.ld-stats:has(details[open]) .ld-eatmenu .ld-meal .n{grid-column:auto;text-align:right}
.ld-stats:has(details[open]) .ld-eatmenu .ld-bag{grid-template-columns:repeat(2,minmax(0,1fr))}
/* Unfinished tasks: still open (can be checked), moved to tomorrow (time tomorrow); two lines max each */
.ld-undone .ud-h{font-size:13px;color:var(--wsoft);margin:4px 0 2px}.ld-undone .ud-h+*{margin-top:2px}
.ld-undone .ud-h~.ud-h{margin-top:12px;padding-top:8px;border-top:1px dashed var(--wrule)}
.ld-undone .ld-td{font-size:14.5px;line-height:1.45;margin-top:5px}
.ld-undone .ld-td>span:last-child,.ld-undone .ud-m .x{min-width:0;display:-webkit-box;-webkit-box-orient:vertical;-webkit-line-clamp:2;overflow:hidden;overflow-wrap:anywhere}
.ld-undone .ud-t{font-style:normal;font-size:13px;color:var(--wsoft);margin-right:6px}
.ld-undone .ud-m{display:grid;grid-template-columns:72px minmax(0,1fr);gap:0 8px;align-items:baseline;margin-top:5px;font-size:14px;line-height:1.45;color:var(--wsoft)}
.ld-undone .ud-m .t{font-size:13px;color:var(--gold)}
.ld-undone .ud-none{font-size:14px;color:var(--wsoft)}
.ld-undone a{color:inherit;text-decoration:underline;text-decoration-color:var(--wrule);text-underline-offset:3px}
/* Today's log: laid out, one entry per row, time on the left; bigger text than the other cells */
.ld-diary{padding:16px 18px 10px}
.ld-diary .dy-r{display:grid;grid-template-columns:76px minmax(0,1fr);gap:0 12px;align-items:baseline;padding:9px 0;border-bottom:1px dashed var(--wrule)}
.ld-diary .dy-r:last-child{border-bottom:0}
.ld-diary .dy-r .t{font-size:15px;color:var(--gold)}
.ld-diary .dy-r .x{font-size:16px;line-height:1.65;color:var(--wink);overflow-wrap:anywhere}
.ld-diary .dy-none{padding:8px 0 4px;font-size:15px;color:var(--wsoft)}
.ld-diary .dy-foot{display:flex;align-items:center;gap:10px;margin-top:6px;padding-top:9px;border-top:2px solid var(--wrule);font-size:14px;color:var(--wsoft);cursor:pointer}
.ld-diary .dy-foot .ld-cur{opacity:0;animation:none}.ld-diary .dy-foot:hover .ld-cur{opacity:1}.ld-diary .dy-foot:hover{color:var(--wink)}
/* Waiting on: two lines per ticket, title and the board's "Now" */
.ld-wait .wt-r{padding:7px 0}.ld-wait .wt-r+.wt-r{border-top:1px dashed var(--wrule)}
.ld-wait .ti{font-size:15px;line-height:1.45;color:var(--wink)}
.ld-wait .ti .no{font-size:12.5px;color:var(--wsoft);text-decoration:none;white-space:nowrap}.ld-wait .ti .no:hover{color:var(--wink)}
.ld-wait .nw{font-size:13px;line-height:1.45;color:var(--wsoft);margin-top:2px}
.ld-wait .wt-none,.ld-wait .wt-old{font-size:14px;color:var(--wsoft)}.ld-wait .wt-old{margin-top:6px;color:var(--gold)}
/* Weather: current temperature, today's weather with high and low, umbrella or not (the whole cell turns gold when you need one), what to wear */
.ld-wx .wx-now{display:flex;align-items:baseline;gap:4px 10px;flex-wrap:wrap}
.ld-wx .wx-t{font-size:34px;line-height:1;color:var(--wink)}
.ld-wx .wx-s{font-size:17px;color:var(--wink)}
.ld-wx .wx-d{font-size:14px;color:var(--wsoft);margin-left:auto;white-space:nowrap}
.ld-wx .wx-tip{margin-top:12px;font-size:16px;line-height:1.4;color:var(--wink)}
.ld-wx .wx-more{margin-top:4px;font-size:14px;line-height:1.5;color:var(--wsoft)}
.ld-wx.rain{border-color:var(--gold)}.ld-wx.rain>.ld-tab,.ld-wx.rain .wx-tip{color:var(--gold)}
/* Food: how much you can still eat (if over, how much over) */
.ld-left{display:flex;align-items:baseline;flex-wrap:wrap;gap:0 4px;font-size:13px;color:var(--wsoft);margin-top:2px}
.ld-left b{font-family:var(--px);font-weight:400;font-size:22px;line-height:1.1;color:var(--wink);-webkit-font-smoothing:none}
.ld-left.warn b{color:var(--red)}.ld-left.ok b{color:var(--hp)}
.ld-cell{min-width:0;container-type:inline-size}
.ld-a-top .ld-top{margin:0 0 12px}.ld-a-top .ld-theme{margin:-6px 0 4px}
.ld-cell>.ld-win{margin-bottom:22px}

/* Colors: dark theme, light theme */
.ld-root{--paper:#1A1815;--ink:#EDE6D8;--soft:#A79E8F;--faint:#7A7266;--rule:#3A352E;--win:#100F0D;--wink:#EDE6D8;--wsoft:#A79E8F;--wrule:#38332C;--seg:#2E2A24;--fill:#A79E8F;--acc:#E0805A;--gold:#E5B450;--hp:#6CC08A;--red:#E06A5A;
  --sans:-apple-system,BlinkMacSystemFont,"Segoe UI",Roboto,"Helvetica Neue",Arial,sans-serif;--px:"LD Cubic",monospace;
  color:var(--ink);font-family:var(--sans);container:ld / inline-size;-webkit-font-smoothing:antialiased;line-height:1.5}
.theme-light .ld-root{--paper:#F3EEE3;--ink:#24201B;--soft:#6F675B;--faint:#9A9284;--rule:#D9D0BE;--win:#24201B;--wink:#F3EEE3;--wsoft:#B5AC9C;--wrule:#4A443B;--seg:#3A352E}
.view-content:has(.ld-root){background:#1A1815!important}
.theme-light .view-content:has(.ld-root){background:#F3EEE3!important}
.workspace-leaf-content:has(.ld-root) .view-header{background:#1A1815!important;border-color:transparent!important}
.theme-light .workspace-leaf-content:has(.ld-root) .view-header{background:#F3EEE3!important}

/* Level one: the current item */
.ld-nowbig{border-color:var(--acc);border-width:4px;padding:28px 22px 18px}
.ld-cell>.ld-nowbig{margin-bottom:8px}
.ld-nowbig>.ld-tab{color:var(--acc);font-size:21px;line-height:24px;top:-14px}
.ld-nowbig .task{font-size:2em;font-weight:700;line-height:1.3;word-break:keep-all;text-wrap:pretty}
/* Focus timer: countdown bar. Not started: time left in this block; started: focus countdown; time up: gold, reminder to do the next set */
.ld-pomo{margin:14px 0 2px}
.ld-pomo .pb{height:16px;padding:2px;border:2px solid var(--wrule);border-radius:2px;background:var(--seg)}
.ld-pomo .pb>i{display:block;height:100%;width:var(--w);background:var(--fill)}
.ld-pomo.run .pb>i{background:var(--acc);animation:ldDrain var(--sec) linear forwards}
.ld-pomo.ring .pb{border-color:var(--gold)}.ld-pomo.ring .pb>i{background:var(--gold);animation:ldBlink 1s steps(1,end) infinite}
@keyframes ldDrain{to{width:0}}
.ld-pomo .pl{display:flex;justify-content:space-between;align-items:center;gap:10px;margin-top:8px;font-size:15px;color:var(--wsoft)}
.ld-pomo .pl .ld-px{color:var(--wink);font-size:16px}
.ld-pomo.run .pl>span:first-child{color:var(--acc)}
.ld-pomo.low .pl>span:first-child,.ld-pomo.low .pl>span:first-child .ld-px{color:var(--red)}   /* Timer not started and under 60 min left in this block: red text */
.ld-pomo.ring .pl>span:first-child{color:var(--gold);font-weight:600;font-size:17px}
.ld-pbtn{flex:none;cursor:pointer;font-size:15px;line-height:1;padding:7px 11px;border:2px solid var(--wsoft);border-radius:3px;color:var(--wink);white-space:nowrap}
.ld-pbtn:hover{background:var(--wink);color:var(--win)}
.ld-pbtn .ld-cur{display:inline-block;margin-right:8px;vertical-align:1px}
.ld-pomo.ring .ld-pbtn{border-color:var(--gold)}
.ld-nowbig .task .ld-ck{width:22px;height:22px;border-width:3px;margin-right:12px;vertical-align:-2px}
.ld-nowbig .task .ld-ck.on:after{left:5px;top:1px;width:6px;height:11px;border-width:0 3px 3px 0}
.ld-nowbig .task .done{text-decoration:line-through;color:var(--faint)}
.ld-nowbig .meta{margin-top:10px;font-size:15px;color:var(--wsoft)}
.ld-nowbig .meta .ld-px{color:var(--wink);font-size:16px}
.ld-nowbig .ln{display:block}                       /* Each step of a block title joined with ->, one step per line */
.ld-nowbig .meta .steps .ln{line-height:1.5}
.ld-nowbig .meta .tail{margin-top:4px}
.ld-nowbig .nw{white-space:nowrap}                  /* "X min left" never wraps */
.ld-nowbig .nx{margin-top:4px;font-size:14px;color:var(--wsoft)}
.ld-nowbig .nx .ld-px{font-size:15px;margin-right:6px}
.ld-nowbig .mv{margin-top:8px;font-size:15px;font-weight:600;color:var(--gold)}
.ld-nowbig .dim{color:var(--wsoft);font-weight:400;font-size:.7em}
@container (max-width:520px){.ld-nowbig .task{font-size:1.45em}}

/* Level two: 1️⃣ 2️⃣ side by side, right under Now */
.ld-pair{display:grid;grid-template-columns:minmax(0,1fr);gap:0 18px;align-items:start}
.ld-slim{display:flex;align-items:center;justify-content:space-between;gap:12px;padding:20px 16px 14px}
.ld-slim .cm{color:var(--wsoft);font-size:15px}
.ld-nowbig .qn{margin-top:10px;font-size:15px;color:var(--gold);font-weight:600}
.ld-nowbig .qn .ld-px{font-weight:400;font-size:16px}
.ld-pair>.ld-win{margin-top:16px}
.ld-pair .ld-quest .ld-tab{font-size:18px;line-height:22px}
.ld-pair .ld-quest .nm{font-size:1.4em}
@container (min-width:560px){.ld-pair{grid-template-columns:minmax(0,1fr) minmax(0,1fr)}}

/* Workout: one card per set, one color per body part (--cd) */
.ld-move{--sheet:#221F1B;--sheet2:#2E2A24;padding:22px 16px 14px}
.ld-move.due{border-color:var(--gold)}.ld-move.due>.ld-tab{color:var(--gold)}
.lm-p{--c:var(--cd)}
.lm-sq{display:inline-block;flex:none;width:7px;height:7px;background:var(--c);margin-right:5px}
.lm-head{display:flex;justify-content:space-between;align-items:flex-end;gap:10px;margin:2px 0 8px}
.lm-title{font-size:20px;font-weight:700;line-height:1.2}
.lm-sub{display:flex;flex-wrap:wrap;margin-top:5px;color:var(--wsoft);font-size:12.5px}
.lm-tag{display:inline-flex;align-items:center;margin-right:10px;white-space:nowrap}
.lm-count{display:flex;align-items:baseline;white-space:nowrap}
.lm-count .ld-px{font-size:24px;line-height:1}
.lm-count small{font-size:12.5px;color:var(--wsoft);margin-left:5px}
.lm-bar{display:flex;gap:3px;height:16px;padding:3px;margin:0 0 12px;border:2px solid var(--wrule);border-radius:3px}
.lm-bar>i{flex:1;background:var(--sheet2)}
.lm-bar>i.on{background:var(--hp);box-shadow:inset 0 3px 0 rgba(255,255,255,.22)}
.lm-msg{display:flex;align-items:center;gap:8px;margin:0 0 12px;font-size:14px;font-weight:600;color:var(--gold)}
.lm-msg small{font-weight:400;color:var(--wsoft);font-size:12.5px}
.lm-msg.ok{color:var(--hp)}
.lm-next{position:relative;background:var(--cd);color:#1A1815;border:3px solid #100F0D;border-radius:7px;box-shadow:inset 0 0 0 3px var(--cd),inset 0 0 0 5px rgba(251,248,241,.8),5px 5px 0 0 rgba(0,0,0,.45);padding:13px 14px 12px;margin:0 5px 18px 0;cursor:pointer;transition:transform .08s,box-shadow .08s}
.lm-next:hover{transform:translate(-1px,-1px)}
.lm-next:active{transform:translate(3px,3px);box-shadow:inset 0 0 0 3px var(--cd),inset 0 0 0 5px rgba(251,248,241,.8),1px 1px 0 0 rgba(0,0,0,.45)}
.lm-next .k{font-size:17px;line-height:1.2}
.lm-next .ex{font-size:1.35em;font-weight:700;line-height:1.3;margin:7px 0 4px}
.lm-next .meta{color:rgba(26,24,21,.78);font-size:12.5px}
.lm-next .meta .lm-sq{vertical-align:0}
.lm-next .lm-sq{background:#1A1815}
.lm-next .act{display:flex;justify-content:space-between;align-items:flex-end;flex-wrap:wrap;gap:8px;margin-top:10px}
.lm-next .last{color:rgba(26,24,21,.8);font-size:12.5px}
.lm-next .last b{font-family:var(--px);font-weight:400;font-size:18px;margin:0 2px}
.lm-next .btn{display:inline-flex;align-items:center;gap:8px;flex:none;font-size:17px;line-height:1;padding:7px 10px;border:2px solid #1A1815;border-radius:3px}
.lm-next:hover .btn{background:#1A1815;color:var(--cd)}
.lm-ask{background:var(--win);color:var(--wink);border:3px solid var(--cd);border-radius:7px;margin:0 0 16px;padding:12px 12px 10px}
.lm-ask .q{display:flex;flex-wrap:wrap;align-items:baseline;gap:4px 10px}
.lm-ask .q .nm{font-weight:700;font-size:1.05em}
.lm-ask .q .ld-px{font-size:18px;color:var(--gold)}
.lm-ask .hint{color:var(--wsoft);font-size:12.5px;margin:5px 0 10px}
.lm-ask .nums{display:grid;grid-template-columns:repeat(7,minmax(0,1fr));gap:4px}
.lm-ask .nums span{box-sizing:border-box;height:42px;display:flex;align-items:center;justify-content:center;border:2px solid var(--wink);border-radius:3px;font-family:var(--px);font-size:19px;line-height:1;cursor:pointer;-webkit-font-smoothing:none}
.lm-ask .nums span.num:hover,.lm-ask .nums span.on{background:var(--cd);border-color:var(--cd);color:#1A1815}
.lm-ask .nums span.step{border-style:dashed;color:var(--wsoft);border-color:var(--wrule)}
.lm-ask .foot{display:flex;justify-content:space-between;margin-top:10px;color:var(--wsoft);font-size:13px}
.lm-ask .foot span{cursor:pointer;padding:3px 0}
.lm-round{display:flex;align-items:center;gap:8px;font-size:11.5px;font-weight:600;color:var(--wsoft);letter-spacing:.14em;margin:12px 0 6px}
.lm-round:after,.lm-sec:after{content:"";flex:1;height:1px;background:var(--wrule)}
.lm-grid{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:6px}
.lm-card{position:relative;background:color-mix(in srgb,var(--c) 14%,var(--sheet));border:1px solid color-mix(in srgb,var(--c) 30%,var(--wrule));border-radius:3px;padding:8px 7px;min-height:64px;cursor:pointer;transition:transform .12s,border-color .12s}
.lm-card:hover{border-color:var(--c);transform:translateY(-1px)}
.lm-card .m{display:flex;align-items:center;font-size:11px;font-weight:600;color:var(--c);padding-right:19px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.lm-card .e{margin-top:4px;font-size:12.5px;font-weight:600;line-height:1.35}
.lm-card .ck{position:absolute;right:6px;top:7px;width:14px;height:14px;box-sizing:border-box;border:1.5px solid color-mix(in srgb,var(--c) 55%,var(--wrule));border-radius:2px;display:flex;align-items:center;justify-content:center}
.lm-card .ck svg{display:block;width:9px;height:8px;fill:var(--win)}
.lm-card.done{background:transparent;border:1px dashed var(--wrule);padding-bottom:24px}
.lm-card.done .m,.lm-card.done .e{opacity:.45}
.lm-card.done .e{text-decoration:line-through;text-decoration-thickness:1px}
.lm-card.done .ck{background:var(--c);border-color:var(--c)}
.lm-card.is-next{border-color:var(--c);box-shadow:inset 0 0 0 1px var(--c)}
.lm-rp{position:absolute;right:5px;bottom:5px;font-size:11px;line-height:1.5;color:var(--wsoft);border:1px dashed var(--wrule);border-radius:3px;padding:0 4px;cursor:pointer;white-space:nowrap}
.lm-rp.has{color:var(--wink);border:1px solid var(--c)}
.lm-rest{border:3px solid var(--wink);border-radius:7px;margin:0 0 14px;padding:18px 12px;text-align:center;font-size:18px;line-height:1.3}
.lm-sec{display:flex;align-items:center;gap:10px;font-weight:700;font-size:13px;margin:14px 0 8px}
.lm-mus .row{display:flex;align-items:center;gap:8px;font-size:12.5px;margin:5px 0}
.lm-mus .nm{display:flex;align-items:center;width:78px;white-space:nowrap}
.lm-mus .tr{flex:1;height:8px;background:var(--sheet2)}
.lm-mus .tr>i{display:block;height:100%;background:var(--c)}
.lm-mus .v{width:40px;text-align:right;color:var(--wsoft);font-variant-numeric:tabular-nums}
.lm-days{display:grid;grid-template-columns:repeat(7,minmax(0,1fr));gap:4px}
.lm-day{text-align:center;border:1px solid var(--wrule);border-radius:3px;padding:5px 1px;background:var(--sheet);color:var(--wsoft);font-size:11px;font-variant-numeric:tabular-nums}
.lm-day b{display:block;color:var(--wink);font-size:12px;font-weight:600}
.lm-day.today{border-color:var(--acc);box-shadow:inset 0 0 0 1px var(--acc)}
.lm-day.full{background:color-mix(in srgb,var(--hp) 22%,var(--sheet))}
.lm-day{cursor:pointer}.lm-day:hover{border-color:var(--wink)}
.lm-day.sel{background:var(--wink);border-color:var(--wink);color:var(--sheet)}.lm-day.sel b{color:var(--sheet)}   /* Mon to Sun: tapping a card above switches to that day */
.lm-days{margin:14px 0 4px}
.lm-other{display:flex;justify-content:space-between;align-items:center;gap:8px;margin:0 0 10px;font-size:13px;color:var(--wsoft)}
.lm-other span[data-mday]{cursor:pointer;border:2px solid var(--acc);color:var(--acc);border-radius:3px;padding:3px 8px;font-size:14px}
.lm-card.look{cursor:default}.lm-card.look:hover{transform:none}
/* Rest between sets: counts down after logging reps */
.lm-timer{border:3px solid var(--acc);border-radius:7px;margin:0 0 14px;padding:10px 12px}
.lm-timer .tl{display:flex;align-items:center;justify-content:space-between;gap:10px}
.lm-timer .k{font-size:15px;color:var(--acc)}
.lm-timer .t{font-family:var(--px);font-size:40px;line-height:1;color:var(--wink);-webkit-font-smoothing:none;font-variant-numeric:tabular-nums}
.lm-timer .x{flex:none;white-space:nowrap;cursor:pointer;font-size:14px;color:var(--wsoft);border:2px solid var(--wrule);border-radius:3px;padding:3px 8px}
.lm-timer .pb{height:12px;margin-top:8px;padding:2px;border:2px solid var(--wrule);border-radius:2px}
.lm-timer .pb>i{display:block;height:100%;width:var(--w);background:var(--acc);animation:ldDrain var(--sec) linear forwards}
.lm-timer.ring{border-color:var(--gold);background:color-mix(in srgb,var(--gold) 16%,transparent)}
.lm-timer.ring .k{color:var(--gold);font-size:19px;font-weight:700;white-space:nowrap;animation:ldBlink 1s steps(1,end) infinite}
.lm-timer.ring .t{color:var(--gold);font-size:26px}
.lm-log .row{display:flex;flex-wrap:wrap;align-items:baseline;gap:2px 10px;padding:6px 0;border-bottom:1px solid var(--wrule);font-size:12.5px}
.lm-log .nm{display:flex;align-items:center;width:100%;font-weight:600}
.lm-log .vals{color:var(--wsoft);font-variant-numeric:tabular-nums}
.lm-log .vals b{color:var(--wink);font-weight:600}
.ld-move .also{margin-top:10px;font-size:13px;color:var(--wsoft)}
@container (min-width:520px){.lm-card .e{font-size:14px}.lm-next .ex{font-size:1.55em}}

/* Schedule: long titles keep only the short title, details open on tap */
.ld-more{display:inline-block;margin-left:8px;font-size:12.5px;color:var(--wsoft)}
.ld-more>summary{list-style:none;cursor:pointer}
.ld-more>summary::-webkit-details-marker{display:none}
.ld-more[open]{display:block;margin-left:0}
.ld-more .in small{display:block;margin-top:2px}
.ld-bring-end{border-top:2px solid var(--wrule);margin-top:6px;padding-top:10px}
.ld-p .ld-td>span:last-child{min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}   /* To-dos in the schedule column are one line each, long ones get cut off (hover to see the full text) */

/* Other parts */
.view-content:has(.ld-root) .inline-title,.view-content:has(.ld-root) .metadata-container,.view-content:has(.ld-root) .embedded-backlinks{display:none!important}
.view-content:has(.ld-root) .markdown-preview-view,.view-content:has(.ld-root) .markdown-reading-view{background:transparent!important}
.view-content:has(.ld-root) .markdown-preview-sizer{max-width:none!important}
.ld-root *{box-sizing:border-box}
.ld-px{font-family:var(--px);font-weight:400;-webkit-font-smoothing:none;letter-spacing:.03em}
.ap{font-size:.7em}
.ld-top{display:flex;align-items:center;gap:10px;margin:4px 0 22px}
.ld-top svg{width:34px;height:auto;shape-rendering:crispEdges;flex:none;border:2px solid var(--ink);border-radius:2px}
.ld-top .who{font-size:20px;line-height:1}
.ld-top .when{color:var(--soft);font-size:15px;line-height:1;margin-left:auto}
.ld-win{position:relative;background:var(--win);color:var(--wink);border:3px solid var(--wink);border-radius:8px;box-shadow:0 0 0 3px var(--win);margin:14px 3px 26px;padding:20px 18px 16px}
.ld-tab{position:absolute;top:-11px;left:14px;background:var(--win);padding:0 8px;font-size:15px;line-height:19px;color:var(--wink)}
.ld-quest{cursor:pointer}
.ld-quest .nm{font-size:1.15em;word-break:keep-all;text-wrap:pretty;font-weight:700;line-height:1.3;margin:2px 0 10px}
.ld-quest .first{display:flex;align-items:baseline;gap:8px;color:var(--gold);font-weight:600;font-size:14px}
.ld-quest .first .k{font-size:14px;flex:none}
.ld-quest .act{display:flex;justify-content:flex-end;margin-top:10px}
.ld-btn{display:inline-flex;align-items:center;gap:10px;font-size:16px;line-height:1;padding:7px 12px 7px 10px;border:2px solid var(--wink);border-radius:3px}
.ld-quest:hover .ld-btn{background:var(--wink);color:var(--win)}
.ld-cur{width:0;height:0;border-left:9px solid currentColor;border-top:6px solid transparent;border-bottom:6px solid transparent;flex:none;animation:ldBlink 1s steps(1,end) infinite}
@keyframes ldBlink{50%{opacity:0}}
.ld-main{border-color:var(--gold);padding-top:22px}
.ld-main .ld-tab{color:var(--gold)}
.ld-side{border-color:#8DA6E2;padding-top:22px}
.ld-side .ld-tab{color:#8DA6E2}
.ld-quest.done .nm{text-decoration:line-through;text-decoration-thickness:2px;opacity:.6}
.ld-quest.done .ld-btn{background:var(--hp);border-color:var(--hp);color:#100F0D}
.ld-quest.done{border-color:var(--hp)}.ld-quest.done .ld-tab{color:var(--hp)}
.ld-sec{display:flex;align-items:center;gap:10px;font-size:18px;line-height:1;margin:6px 0 4px;color:var(--ink)}
.ld-sec:after{content:"";flex:1;height:2px;background:repeating-linear-gradient(90deg,var(--rule) 0 4px,transparent 4px 8px)}
.ld-stats{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:0;padding:0}
.ld-stat{padding:20px 14px 14px;min-width:0}
.ld-stat+.ld-stat{border-left:2px solid var(--wrule)}
.ld-stat.wide{grid-column:1/-1;border-left:0;border-top:2px solid var(--wrule)}
.ld-stat h4{all:unset;display:flex;align-items:baseline;gap:10px;font-family:var(--px);font-size:17px;line-height:1;-webkit-font-smoothing:none;margin-bottom:12px}
.ld-stat h4 small{font-family:var(--sans);font-size:13px;color:var(--wsoft);-webkit-font-smoothing:antialiased}
.ld-row{display:flex;justify-content:space-between;align-items:baseline;gap:6px;font-size:14px;color:var(--wsoft);margin-top:9px}
.ld-row:first-of-type{margin-top:0}
.ld-row b{font-family:var(--px);font-weight:400;font-size:17px;color:var(--wink);-webkit-font-smoothing:none;white-space:nowrap}
.ld-row b small{font-size:13px;color:var(--wsoft)}
.ld-row .hint{font-size:12px;color:var(--wsoft)}
.ld-bar{display:flex;gap:2px;height:12px;padding:2px;margin:5px 0 0;border:2px solid var(--wrule);border-radius:2px}
.ld-bar>i{flex:1;background:var(--seg)}
.ld-bar>i.on{background:var(--fill)}
.ld-bar.ok>i.on{background:var(--hp)}
.ld-bar.warn>i.on{background:var(--red)}
.ld-sub{font-size:12.5px;color:var(--wsoft);margin-top:4px}
.ld-down{color:var(--hp)}
.ld-fold{margin-top:12px;font-size:14px}
.ld-fold summary{list-style:none;cursor:pointer;color:var(--wsoft);display:flex;align-items:center;gap:8px}
.ld-fold summary::-webkit-details-marker{display:none}
.ld-fold summary:before{content:"";width:0;height:0;border-left:7px solid currentColor;border-top:5px solid transparent;border-bottom:5px solid transparent;transition:transform .1s}
.ld-fold[open] summary:before{transform:rotate(90deg)}
.ld-fold .in{padding:8px 0 2px 15px}
.ld-li{display:flex;justify-content:space-between;gap:10px;padding:5px 0;border-bottom:1px dashed var(--wrule);font-size:14px}
.ld-li:last-child{border-bottom:0}
.ld-li .ld-px{font-size:15px}
.ld-li .d{color:var(--wsoft);margin-right:8px}
.ld-plan{padding:20px 0 8px}
.ld-bring{padding:0 16px 10px;font-size:14px;color:var(--wsoft)}
.ld-bring b{color:var(--wink);font-weight:600}
.ld-p{display:grid;grid-template-columns:22px 80px 1fr;align-items:baseline;gap:0 6px;padding:8px 16px 8px 6px;font-size:15px}
.ld-p .t{font-size:16px;color:var(--wsoft)}
.ld-p .w{min-width:0}
.ld-p .w small{display:block;color:var(--wsoft);font-size:12.5px;margin-top:2px}
.ld-p .mk{display:flex;justify-content:center;align-self:center}
/* Items whose time has passed: the whole line dims (still visible and checkable, just quieter) */
.ld-p.past{color:var(--faint);opacity:.55}
.ld-p.past .t{color:var(--faint)}
.ld-p.now{background:#2A2620;color:var(--wink)}
.theme-light .ld-p.now{background:#3A342C}
.ld-p.now .t{color:var(--wink)}
.ld-p.now .mk{color:var(--acc)}
.ld-p .tag{font-size:13px;color:var(--acc);margin-left:8px;white-space:nowrap}
.ld-ck{display:inline-block;width:14px;height:14px;border:2px solid var(--wsoft);border-radius:1px;margin-right:8px;vertical-align:-1px;cursor:pointer;position:relative;flex:none}
.ld-ck.on{background:var(--hp);border-color:var(--hp)}
.ld-ck.on:after{content:"";position:absolute;left:3px;top:0;width:4px;height:7px;border:solid #100F0D;border-width:0 2px 2px 0;transform:rotate(45deg)}
.ld-p .done{text-decoration:line-through;color:var(--faint)}
.ld-menu{padding:14px 0 10px}
.ld-cmd{border-top:2px solid var(--wrule)}
.ld-tab+.ld-cmd{border-top:0}
.ld-cmd>summary{list-style:none;cursor:pointer;display:flex;align-items:center;gap:10px;padding:11px 16px 11px 14px}
.ld-cmd>summary::-webkit-details-marker{display:none}
.ld-cmd>summary .ld-cur{color:var(--wink);opacity:0;animation:none}
.ld-cmd>summary:hover .ld-cur,.ld-cmd[open]>summary .ld-cur{opacity:1}
.ld-cmd[open]>summary .ld-cur{transform:rotate(90deg)}
.ld-cmd>summary .nm{font-size:16px;line-height:1}
.ld-cmd>summary .st{margin-left:auto;font-size:13px;color:var(--wsoft);text-align:right}
.ld-cmd .in{padding:0 16px 14px 33px;font-size:14px}
.ld-meal{display:grid;grid-template-columns:76px 1fr auto;gap:0 10px;align-items:baseline;padding:7px 0;border-bottom:1px dashed var(--wrule)}
.ld-meal .t{font-size:15px;color:var(--wsoft)}
.ld-meal .n{font-size:13px;color:var(--wsoft);white-space:nowrap;text-align:right}
.ld-meal .n .ld-px{font-size:15px;color:var(--wink)}
.ld-meal.plan{color:var(--wsoft)}
.ld-meal.plan .n .ld-px{color:var(--wsoft)}
.ld-meal.sum{border-bottom:0;border-top:2px solid var(--wrule);margin-top:2px;font-weight:600}
.ld-goal{font-size:12.5px;color:var(--wsoft);margin-top:6px}
.ld-bag{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:0 16px}
.ld-bag h5{all:unset;display:block;font-family:var(--px);font-size:15px;color:var(--wsoft);-webkit-font-smoothing:none;margin:2px 0 4px}
.ld-item{display:flex;align-items:center;padding:6px 0;font-size:14px;cursor:default}
.ld-item:before{content:"• ";color:var(--wsoft)}
.ld-item.got{color:var(--faint);text-decoration:line-through}
.ld-jump>.sm{display:flex;align-items:center;gap:10px;padding:11px 16px 11px 14px;cursor:pointer}
.ld-jump .nm{font-size:16px;line-height:1}.ld-jump .st{margin-left:auto;font-size:13px;color:var(--wsoft);text-align:right}
.ld-jump .ld-cur{color:var(--wink);opacity:0;animation:none}.ld-jump[data-jump]:hover .ld-cur{opacity:1}.ld-jump:not([data-jump])>.sm{cursor:default}
/* Big deficit and waist chart (top of the second screen) */
.ld-stat.ld-tr{padding-bottom:8px}
.ld-tr-read{font-size:14px;color:var(--wsoft);min-height:42px;line-height:21px;-webkit-font-smoothing:none}
.ld-tr-read b{color:var(--wink);font-weight:normal}.ld-tr-read small{font-size:13px;color:var(--gold);margin-right:10px}
.ld-tr-plot{margin-top:8px;min-height:262px}
.ld-tr-plot svg{display:block;overflow:visible;touch-action:pan-y}
.ld-tr-plot text{font-family:var(--px);font-size:12px;fill:var(--wsoft);-webkit-font-smoothing:none}
.ld-tr-plot text.bl{font-size:13px;fill:var(--wink)}
.ld-tr-plot text.wl{fill:var(--gold);font-size:13px;paint-order:stroke;stroke:var(--win);stroke-width:4px;stroke-linejoin:round}.ld-tr-plot text.wl.lo{fill:var(--hp)}
.ld-tr-plot .grid{stroke:var(--wrule);stroke-width:1}.ld-tr-plot .zero{stroke:var(--wsoft);stroke-width:1}
.ld-tr-plot .mon{stroke:var(--wrule);stroke-width:1;stroke-dasharray:2 3}
.ld-tr-plot rect.pos{fill:var(--hp)}.ld-tr-plot rect.neg{fill:var(--red)}
.ld-tr-plot polyline{fill:none;stroke:var(--gold);stroke-width:2;shape-rendering:auto}
.ld-tr-plot rect.dot{fill:var(--gold)}.ld-tr-plot rect.sw{fill:var(--gold)}.ld-tr-plot rect.sw.pos{fill:var(--hp)}
.ld-tr-plot rect.hl{fill:var(--wink);opacity:.1}.ld-tr-plot rect.hit{fill:transparent;cursor:crosshair}
.ld-quote{color:var(--wsoft);font-size:14px}
.ld-foot{text-align:center;color:var(--faint);font-size:13px;margin:8px 0 30px}
.ld-theme{color:var(--soft);font-size:14px;margin:-14px 0 18px;padding-left:44px}
.ld-p .t small{display:block;font-size:12px;color:var(--faint);line-height:1.2}
.ld-p .w a,.ld-quest a,.ld-td a,.ld-theme a,.ld-nowbig a{color:inherit;text-decoration:underline;text-decoration-color:var(--wrule);text-underline-offset:3px}
.ld-tap{cursor:pointer}
.ld-td{display:flex;align-items:baseline;gap:0;margin-top:6px;font-size:14px;cursor:pointer;color:var(--wink)}
.ld-td .ld-ck{flex:none;align-self:center}
.ld-td .done,.ld-tap .done{text-decoration:line-through;color:var(--faint)}
.ld-p.past .ld-td{color:var(--faint)}
/* Today's small stuff: one per line, several columns when wide; the top right shows how many are checked */
.ld-chore .ch-list{display:grid;grid-template-columns:repeat(auto-fill,minmax(260px,1fr));gap:2px 22px}
.ld-chore .ld-td{font-size:15px;line-height:1.45;margin-top:4px}
.ld-chore .ld-td>span:last-child{min-width:0;overflow-wrap:anywhere}
.ld-chore .ld-td .ld-ck{align-self:flex-start;margin-top:4px}   /* For two-line items, the checkbox lines up with the first line */
.ld-chore .ch-due{font-style:normal;font-size:12.5px;color:var(--gold);margin-left:6px;white-space:nowrap}
.ld-chore .ld-td .done .ch-due{color:inherit}
.ld-chore .ch-n{position:absolute;top:-11px;right:14px;background:var(--win);padding:0 8px;font-size:13px;line-height:19px;color:var(--wsoft)}
.ld-chore .ch-none{font-size:14px;color:var(--wsoft)}
.ld-notime{flex:none;align-self:center;font-style:normal;font-size:11px;line-height:1;color:var(--red);border:1px solid currentColor;padding:2px 4px 1px;margin-right:6px}
.ld-main .ld-sub,.ld-side .ld-sub{font-size:14px}
.ld-up{color:var(--red)}
.ld-focus{display:block;color:var(--wsoft);font-size:12.5px;margin-top:2px}
.ld-cday{padding:6px 0 8px;border-bottom:1px dashed var(--wrule)}
.ld-cday:last-of-type{border-bottom:0}
.ld-cday .dl{font-size:15px;color:var(--wsoft);margin-bottom:4px}
.ld-cday.today .dl{color:var(--acc)}
.ld-cday.past{opacity:.6}
.ld-ev{display:grid;grid-template-columns:auto 1fr;gap:0 10px;align-items:baseline;padding:3px 0 3px 10px;border-left:4px solid var(--c);margin:3px 0;font-size:14px}
.ld-ev .tm{font-size:14px;color:var(--wsoft);white-space:nowrap}
.ld-ev.gone{color:var(--wsoft)}
.ld-ev.none{border-left-color:transparent;color:var(--faint)}
.ld-legend{display:flex;flex-wrap:wrap;gap:4px 14px;margin-top:10px;font-size:12.5px;color:var(--wsoft)}
.ld-legend span:before{content:"";display:inline-block;width:10px;height:10px;background:var(--c);margin-right:5px;vertical-align:-1px}
/* Second screen: next three weeks, week calendar */
.ld-calsec{max-width:1500px;margin:8px auto 26px}
.ld-calsec>.ld-sec{margin:10px 0 16px}
.ld-calsec>.ld-sec small{font-family:var(--sans);font-size:13px;color:var(--soft);margin-left:6px;-webkit-font-smoothing:antialiased}
.ld-weeks{display:grid;grid-template-columns:minmax(0,1fr);gap:0 18px}
@container ld (min-width:640px){.ld-weeks{grid-template-columns:repeat(3,minmax(0,1fr))}}
.ld-wk{padding:20px 16px 14px;margin-bottom:22px}
.ld-wk.cur{border-color:var(--acc)}.ld-wk.cur>.ld-tab{color:var(--acc)}
.ld-wk .dt{font-size:15px;color:var(--wsoft);margin-bottom:8px}
.ld-wk ol{list-style:none;margin:0;padding:0;counter-reset:p}
.ld-wk li{counter-increment:p;display:flex;gap:8px;padding:6px 0;border-top:1px dashed var(--wrule);font-size:14px;line-height:1.4}
.ld-wk li:first-child{border-top:0}
.ld-wk li:before{content:counter(p);font-family:var(--px);color:var(--wsoft);flex:none;width:12px}
.ld-wk.cur li:first-child{font-weight:700}
.ld-wk .fc{margin-top:8px;font-size:12.5px;color:var(--gold)}
/* Week calendar: pixel style (same as the window frames and workout cards: hard edges, block shadows, pixel font) */
.ld-wcal{border:3px solid var(--wink);border-radius:8px;box-shadow:0 0 0 3px var(--win);background:var(--win);color:var(--wink);margin:0 3px 12px;padding:12px 12px 14px;overflow-x:auto}
.ld-wcal .hd,.ld-wcal .ad{display:grid;grid-template-columns:46px repeat(7,minmax(92px,1fr));gap:0 4px}
.ld-wcal .hd span{position:relative;font-family:var(--px);font-size:14px;color:var(--wsoft);text-align:center;padding:4px 0 3px;margin-bottom:10px;-webkit-font-smoothing:none;background:var(--seg);box-shadow:inset 0 -3px 0 rgba(0,0,0,.35)}
.ld-wcal .hd span:first-child{background:none;box-shadow:none}
.ld-wcal .hd span.today{color:#1A1815;background:var(--acc)}
.ld-wcal .hd span.today:after{content:"";position:absolute;left:50%;bottom:-8px;width:12px;height:6px;margin-left:-6px;background:var(--acc);
  clip-path:polygon(0 0,100% 0,100% 34%,83% 34%,83% 67%,67% 67%,67% 100%,33% 100%,33% 67%,17% 67%,17% 34%,0 34%);animation:ldBlink 1.2s steps(1) infinite}
.ld-wcal .ad{padding:2px 0 6px}
.ld-wcal .ad .t{font-family:var(--px);font-size:11px;color:var(--faint);-webkit-font-smoothing:none}
.ld-wcal .ad i{display:block;font-style:normal;font-size:12px;background:var(--c);color:#fff;padding:1px 5px;margin:2px 3px 2px 0;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;
  box-shadow:inset 0 0 0 2px color-mix(in srgb,var(--c) 55%,black),2px 2px 0 rgba(0,0,0,.55)}
.ld-wcal .bd{position:relative;display:grid;grid-template-columns:46px repeat(7,minmax(92px,1fr));gap:0 4px;border-top:2px solid var(--wrule);
  }
.ld-wcal .hl{position:absolute;left:0;right:0;height:2px;margin-top:-1px;background:linear-gradient(90deg,var(--wrule) 50%,transparent 0) 0 0/6px 2px}
.ld-wcal .gut{position:relative;background:var(--win)}
.ld-wcal .gut span{position:absolute;right:6px;transform:translateY(-50%);font-family:var(--px);font-size:11px;color:var(--faint);-webkit-font-smoothing:none}
.ld-wcal .gut span:first-child{transform:none}
.ld-wcal .col{position:relative}
.ld-wcal .col.today{background:rgba(224,128,90,.07);outline:2px dashed rgba(224,128,90,.5);outline-offset:-2px}
.ld-wcal .ev{position:absolute;left:2px;right:5px;overflow:hidden;background:var(--c);color:#fff;padding:3px 6px;font-size:12px;line-height:1.3;
  box-shadow:inset 0 0 0 2px color-mix(in srgb,var(--c) 55%,black),inset 4px 4px 0 rgba(255,255,255,.18),3px 3px 0 rgba(0,0,0,.6)}
.ld-wcal .ev b{font-weight:400;font-size:12px;margin-right:2px}
.ld-wcal .ld-legend{margin:12px 0 0 50px}
.ld-wcal .ev.gone{filter:saturate(.3) brightness(.62)}
.ld-wcal .ev.gone:after{content:"";position:absolute;inset:0;background:conic-gradient(rgba(16,15,13,.45) 25%,transparent 0 50%,rgba(16,15,13,.45) 0 75%,transparent 0) 0 0/4px 4px}
.ld-wcal .nowline{position:absolute;left:0;right:0;height:3px;background:#EA4335;box-shadow:0 2px 0 rgba(0,0,0,.5);z-index:2}
.ld-wcal .nowline .me{position:absolute;left:-2px;bottom:3px;width:14px;height:20px;animation:ldHop 1s steps(1) infinite}
@keyframes ldHop{50%{transform:translateY(-2px)}}
.ld-legend{font-family:var(--px);-webkit-font-smoothing:none}
.ld-mapsec{max-width:1500px;margin:8px auto 0}
.ld-mapsec>.ld-sec{margin:0 0 14px}
.ld-map{position:relative;container-type:inline-size;border:3px solid var(--wink);border-radius:8px;box-shadow:0 0 0 3px var(--win);background:#14130F;overflow:hidden;margin:0 3px 20px}
.ld-map canvas{display:block;width:100%;height:auto;image-rendering:pixelated}
.ld-map-lay{position:absolute;inset:0;pointer-events:none}
.ld-sign{--lift:0px;position:absolute;transform:translate(-50%,calc(-100% - var(--lift)));margin-top:-6px;background:#100F0D;color:#EDE6D8;border:2px solid #E5B450;border-radius:3px;padding:2px 8px 3px;white-space:nowrap;font-size:clamp(10px,1.22cqw,15px);line-height:1.35;text-align:center;box-shadow:3px 3px 0 rgba(0,0,0,.5)}
.ld-sign:before{content:"";position:absolute;left:50%;top:100%;width:2px;margin-left:-1px;height:var(--lift);background:#E5B450}
.ld-sign.today:before{background:#E0805A}.ld-sign.wip:before{background:#A79E8F}
.ld-sign:after{content:"";position:absolute;left:50%;bottom:-7px;margin-left:-5px;border:5px solid transparent;border-top-color:#E5B450;border-bottom:0}
.ld-sign .d{display:block;font-size:.86em;color:#E5B450;letter-spacing:.06em}
.ld-sign .n{display:block;font-weight:700}
.ld-sign.today{border-color:#E0805A;animation:ldBob 1.2s steps(2,end) infinite}
.ld-sign.today:after{border-top-color:#E0805A}
.ld-sign.today .d{color:#E0805A}
@keyframes ldBob{50%{transform:translate(-50%,calc(-100% - var(--lift) - 3px))}}
.ld-sign.wip{border-style:dashed;border-color:#A79E8F;background:rgba(16,15,13,.82)}
.ld-sign.wip:after{border-top-color:#A79E8F}
.ld-sign.wip .d{color:#A79E8F}
.ld-sign.wip .n{font-weight:500;color:#CFC6B6}
.ld-zone{position:absolute;transform:translate(-50%,-50%);font-weight:800;letter-spacing:.4em;font-size:clamp(12px,1.7cqw,22px);color:rgba(237,230,216,.82);text-shadow:2px 2px 0 #14130F,-1px -1px 0 #14130F;white-space:nowrap}
.ld-hud{position:absolute;left:0;top:0;right:0;display:flex;align-items:center;gap:2.2em;padding:.45em 1.1em;background:#2A2118;border-bottom:3px solid #5A4630;box-shadow:inset 0 -2px 0 #3A2E20;font-size:clamp(11px,1.35cqw,17px);color:#EDE6D8}
.ld-hud b{font-weight:400;color:#E5B450;margin-left:.3em}
.ld-hud .s{color:#CFC6B6}
.ld-zone[data-z="Writing"]{transform:translate(-50%,-100%)}.ld-zone[data-z="Social"]{transform:translate(-50%,0)}
.ld-zone[data-z="Work"]{transform:translate(0,-50%)}.ld-zone[data-z="Life"]{transform:translate(-100%,-50%)}
.ld-hud .i{margin-left:auto;color:#EDE6D8;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;min-width:0}
.ld-sign.plate{pointer-events:auto;cursor:pointer;padding:0 5px 1px;font-size:clamp(9px,1.05cqw,13px);line-height:1.3}
.ld-sign.plate:hover{border-color:#EDE6D8}
/* Card that pops up when you tap a building */
.ld-pop{display:none;position:absolute;z-index:3;width:min(330px,calc(100% - 12px));background:#100F0D;color:#EDE6D8;border:3px solid #E5B450;border-radius:4px;padding:10px 14px 12px;
  box-shadow:4px 4px 0 rgba(0,0,0,.6);font-size:13.5px;line-height:1.45;cursor:default}
.ld-pop.on{display:block}
.ld-pop.dock{position:relative;margin:-12px 3px 20px;width:auto}
.ld-pop .x{position:absolute;right:4px;top:2px;background:none;border:0;box-shadow:none;color:#A79E8F;font-size:20px;line-height:1;padding:4px 8px;cursor:pointer}
.ld-pop .k{font-size:13px;color:#E5B450;margin:0 26px 4px 0}
.ld-pop .t{font-weight:700;font-size:15px;margin-bottom:8px}
.ld-pop dl{display:grid;grid-template-columns:auto 1fr;gap:5px 12px;margin:0}
.ld-pop dt{color:#A79E8F;white-space:nowrap}.ld-pop dd{margin:0;min-width:0}
.ld-pop .pb{display:block;height:8px;margin:4px 0 2px;border:2px solid #38332C;background:#2E2A24}.ld-pop .pb>i{display:block;height:100%;background:#6CC08A}
.ld-pop .nw{display:block;color:#CFC6B6;font-size:12.5px}
.ld-pop .go{display:inline-block;margin-top:8px;font-size:12.5px;color:#A79E8F}
`;
// Color for each body part in workouts (the second field of every line in Workout Checklist); parts not listed are gray, add a color here for a new part
const MUSCLE_COLOR = { Chest: "#E0805A", Shoulders: "#E5B450", Glutes: "#D98BA0", Back: "#8DA6E2", Arms: "#B3A1E0", Legs: "#6CC08A", "Full body": "#E86F6F", Core: "#B9C46A",
  "Warm-up": "#5FC4C9", Run: "#5FC4C9", Climbing: "#D58BD9", Stretch: "#C8B593", Cooldown: "#C8B593" };
// ════════ End of the look section ════════

// ==== Put back what was drawn last time first: Dataview clears the block before redrawing, so swap only once the new data is ready; the screen does not flash or jump to the top
const root = dv.container;
const comp = dv.component;
if (comp.__ld) root.append(...comp.__ld.nodes);
// Taking the nodes out and putting them back resets the schedule cell's scroll position to 0 (showing the top part): scroll back to the position saved last time
{ const pin = root.querySelector(".ld-plan-in"), y = window.__ldState && window.__ldState.planY; if (pin && y != null) pin.scrollTop = y; }

// ==== Where the data lives: these folders in the vault (only change these if you rename a folder)
const BASE = window.__ldBase ?? "";   // __ldBase, __ldNow, __ldRead, __ldList, __ldMtime are only for tests: where to read files from, and what time to pretend it is
const LIFE = BASE + "001 Life Log";
const NOTES = BASE + "003 Life Notes";
const WORK = BASE + "004 Work";
const MONEY_DIR = BASE + "005 Spending";

// ==== Small tools for reading files and splitting sections
const pad = n => String(n).padStart(2, "0");
const ymd = d => `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())}`;
const hm = d => `${pad(d.getHours())}:${pad(d.getMinutes())}`;
const addDays = (d, n) => { const x = new Date(d); x.setDate(x.getDate() + n); return x; };
const at = (d, h, m) => { const x = new Date(d); x.setHours(h, m, 0, 0); return x; };
const WD = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];
const md = d => `${d.getMonth() + 1}/${d.getDate()}`;
// 12-hour display; files keep 24-hour HH:MM. "14:05" -> "2:05 PM", "07:40–08:00" -> "7:40–8:00 AM"
const h12 = s => { const m = String(s ?? "").match(/^(\d{1,2}):([\dx]{2})$/); if (!m) return String(s ?? ""); const h = +m[1] % 24; return `${h % 12 || 12}:${m[2]} ${h < 12 ? "AM" : "PM"}`; };
const t12 = s => String(s ?? "").replace(/(\d{1,2}:[\dx]{2})(?:\s*–\s*(\d{1,2}:[\dx]{2}))?/g, (_, a, b) => { if (!b) return h12(a); const x = h12(a), y = h12(b); return x.slice(-2) === y.slice(-2) ? `${x.slice(0, -3)}–${y}` : `${x}–${y}`; });
const hr12 = h => `${h % 12 || 12} ${h < 12 ? "AM" : "PM"}`;
const readF = window.__ldRead || (async p => { const f = app.vault.getAbstractFileByPath(p); return f ? await app.vault.read(f) : null; });
const listF = window.__ldList || (async dir => { const f = app.vault.getAbstractFileByPath(dir); return f && f.children ? f.children.map(x => x.name) : []; });

// ==== Which day is today: if today has no schedule file (for example, right after you download this to look at the example), show the most recent day with data instead (keeping the current time), with "Showing example data" next to the date
let NOW = window.__ldNow ? new Date(window.__ldNow) : new Date();
const WX_NOW = window.__ldWxFetch ? new Date(+NOW) : new Date();   // Weather is always for the real today (even when showing example data); only when a test swaps out the fetch (__ldWxFetch) does it follow the pretend time
let DEMO = false;
if ((await readF(`${LIFE}/Schedule/${ymd(NOW)} Schedule.md`)) == null) {
  const ds = (await listF(`${LIFE}/Schedule`)).map(n => n.match(/^(\d{4})-(\d{2})-(\d{2}) Schedule\.md$/)).filter(Boolean)
    .map(m => new Date(+m[1], +m[2] - 1, +m[3], NOW.getHours(), NOW.getMinutes(), NOW.getSeconds())).sort((a, b) => b - a);
  const pick = ds.find(d => d <= NOW) || ds[0];
  if (pick) { NOW = pick; DEMO = true; }
}
const RT0 = Date.now(), liveNow = () => +NOW + (Date.now() - RT0);   // How long since drawing finished (for the rest-between-sets countdown)
const bodyLines = t => { const ls = t.split("\n"); if (ls[0]?.trim() === "---") { const e = ls.indexOf("---", 1); if (e > 0) return ls.slice(e + 1); } return ls; };
// Lines under "## title" up to the next heading of the same (or higher) level; null if not found. Matching ignores case and treats ’ as '
function section(t, title, level = 2) {
  if (!t) return null;
  const out = []; let on = false;
  for (const l of bodyLines(t)) {
    const m = l.match(/^(#{1,6}) /);
    if (m && m[1].length <= level) { if (on) break; if (m[1].length === level && l.slice(level + 1).toLowerCase().replace(/’/g, "'").includes(String(title).toLowerCase())) on = true; continue; }
    if (on) out.push(l);
  }
  return on ? out : null;
}
const mdPlain = s => String(s ?? "").replace(/\[([^\]]+)\]\([^)\s]+\)/g, "$1").replace(/\[\[(?:[^\]|]+\|)?([^\]]+)\]\]/g, "$1");
const tdText = s => String(s).replace(/^\s*\d{1,2}:\d{2}\s*/, "");
const plainName = s => mdPlain(s).replace(/~~|\*\*|==/g, "").replace(/^\d{1,2}:\d{2}\s*/, "").replace(/\([^)]*\)/g, "").replace(/✅/g, "").trim();
// Split a schedule title into a short title and details: before the first colon that is not inside brackets is the short title, after it is detail; anything after ⏰ is detail too
function splitTitle(s) {
  s = String(s ?? "").trim();
  const det = [];
  const al = s.indexOf("⏰");
  if (al > 0) { det.push(s.slice(al).trim()); s = s.slice(0, al).trim(); }
  let dep = 0;
  for (let i = 0; i < s.length; i++) {
    const c = s[i];
    if ("([".includes(c)) dep++;
    else if (")]".includes(c)) dep = Math.max(0, dep - 1);
    else if (dep === 0 && c === ":" && !/\d/.test(s[i - 1] || "")) {
      const head = s.slice(0, i).trim();
      if (head) { det.unshift(s.slice(i + 1).trim()); s = head; }
      break;
    }
  }
  return { short: s, detail: det.filter(Boolean) };
}
// Are two lines the same thing: linked to the same ticket, or after removing times and parentheses one name contains the other
function sameThing(a, b) {
  for (const n of (a || "").matchAll(/#(\d+)\b/g)) if (new RegExp(`#${n[1]}\\b`).test(b || "")) return true;
  const x = plainName(a), y = plainName(b);
  return !!(x && y && (x.includes(y) || y.includes(x)));
}
const NEAR_STOP = new Set(["the", "and", "for", "with", "from", "into", "onto", "some", "this", "that", "then", "get", "out"]);
function nearThing(todo, line) {
  const words = s => (plainName(s).toLowerCase().replace(/’/g, "'").match(/[a-z0-9']+/g) || []).filter(w => w.length >= 3 && !NEAR_STOP.has(w));
  const g = new Set(words(todo)), b = new Set(words(line));
  if (g.size < 2 || !b.size) return false;
  let hit = 0; for (const x of g) if (b.has(x)) hit++;
  return hit / g.size >= 0.7;
}

// ==== Schedule file
const SCHED = d => `${LIFE}/Schedule/${ymd(d)} Schedule.md`;
const TIME_LINE = /^[-*+]\s+(?:📅\s*)?(\d{1,2}):(\d{2})(?:\s*[–—~-]\s*(\d{1,2}):(\d{2}))?\s*(.*)$/u;
const FUZZY = [["Late morning", 8, 12], ["Early evening", 17, 19], ["Morning", 7, 12], ["Midday", 12, 14], ["Afternoon", 13, 18], ["Evening", 18, 23]];
const FUZZY_LINE = new RegExp(`^[-*+]\\s+(${FUZZY.map(f => f[0]).join("|")})\\s+(.*)$`, "i");
const TODO_LINE = /^[-*+]\s+\[([ xX])\]\s+(.*)$/;
// This counts as done today: the ticket is closed (status "Done" or "Dropped"), or its status is "Waiting" (the ball is in someone else's court)
const WAIT_ST = /^Waiting( on)?$/i;
const tixDone = c => !!(c && (c.closed || WAIT_ST.test(c.status || "")));
let CLOSED = new Set();   // Ticket numbers that count as done (from the status of every ticket in 004 Work/Tickets/, tixDone): checked even if the schedule line is not
// The "Schedule" section: every line with a time becomes {s, e, disp, text, sub[]}. Indented lines and lines without a time hang under the previous item as small text
function scheduleItems(t, day) {
  const out = [];
  for (const l of section(t, "Schedule") || []) {
    if (!l.trim()) continue;
    const last = out[out.length - 1];
    if (/^[\t ]/.test(l)) { if (last) last.sub.push(l.trim().replace(/^[-*+]\s+/, "")); continue; }
    let m = l.trim().match(TIME_LINE);
    if (m) {
      const s = at(day, +m[1] % 24, +m[2]), e = m[3] ? at(day, +m[3] % 24, +m[4]) : null;
      out.push({ s, e, disp: hm(s) + (e ? "–" + hm(e) : ""), text: m[5].trim(), sub: [] }); continue;
    }
    m = l.trim().match(FUZZY_LINE);
    if (m) { const f = FUZZY.find(x => x[0].toLowerCase() === m[1].toLowerCase()); out.push({ s: at(day, f[1], 0), e: at(day, f[2] % 24, 0), disp: f[0], fuzzy: true, text: m[2].trim(), sub: [] }); continue; }
    if (last && /^[-*+]\s+/.test(l.trim())) last.sub.push(l.trim().replace(/^[-*+]\s+/, ""));
  }
  return out.sort((a, b) => a.s - b.s);
}
// Top-level checkboxes in "To do": {raw, nth (which copy of an identical line), text, done}
function dayTodos(t) {
  const out = [], seen = {};
  for (const l of section(t, "To do") || []) {
    if (/^[\t ]/.test(l)) continue;
    const m = l.trim().match(TODO_LINE);
    if (!m) continue;
    const tn = (m[2].match(/#(\d+)/) || [])[1];
    seen[l] = (seen[l] || 0); out.push({ raw: l, nth: seen[l]++, text: m[2], done: m[1] !== " " || (!!tn && CLOSED.has(tn)) });
  }
  return out;
}
// "Top priority: name | Estimate: _ | First step: _" and "Second priority: _"
function pairLine(t, key, todos) {
  const ls = bodyLines(t), seen = {};
  for (const l of ls) {
    seen[l] = (seen[l] || 0) + 1;
    const m = l.match(new RegExp(`^(?:[-*+]\\s+)?${key}:\\s*(.*\\S)\\s*$`, "i"));
    if (!m) continue;
    const parts = m[1].split(/\s+\|\s+/).map(x => x.trim());
    const p = { raw: l, nth: seen[l] - 1, name: parts[0].replace(/✅/g, "").trim(),
      first: (parts.slice(1).find(x => /^First step/i.test(x)) || "").replace(/^First step\s*:\s*/i, "").trim() };
    p.mark = parts.some(x => x.includes("✅") || /^Done\b/i.test(x));
    p.todos = todos.filter(x => sameThing(p.name, x.text));
    p.done = p.mark || p.todos.some(x => x.done);
    return p;
  }
  return null;
}

// Top-level checkboxes under "## 🧹 Today's small stuff": {raw, nth (which copy of an identical line in the section), text, todos (the same item in "To do"), done}; null if there is no such section (the cell is not drawn)
// Counts as checked: this line is checked, the same item in "To do" is checked, or its linked ticket is closed (same as "To do")
function choreItems(t, todos) {
  const sec = section(t, "Today's small stuff");
  if (!sec) return null;
  const out = [], seen = {};
  for (const l of sec) {
    if (/^[\t ]/.test(l)) continue;
    const m = l.trim().match(TODO_LINE);
    if (!m) continue;
    const tn = (m[2].match(/#(\d+)/) || [])[1];
    seen[l] = (seen[l] || 0);
    const c = { raw: l, nth: seen[l]++, text: m[2], box: m[1] !== " ", id: "c" + out.length };
    c.todos = todos.filter(x => sameThing(c.text, x.text));
    c.done = c.box || (!!tn && CLOSED.has(tn)) || c.todos.some(x => x.done);
    out.push(c);
  }
  return out;
}

async function loadToday() {
  const today = at(NOW, 0, 0), text = await readF(SCHED(today));
  const R = { date: `${WD[today.getDay()]} ${md(today)}`, theme: "", hasFile: text != null, main: null, side: null,
              chores: null, now: null, next: null, bring: [], plan: [], loose: [], todos: [] };
  if (text == null) return R;
  const h1 = bodyLines(text).find(l => l.startsWith("# "));
  if (h1 && / \| /.test(h1)) R.theme = h1.split(/\s+\|\s+/).slice(1).join(" | ").trim();
  R.bring = (section(text, "Bring") || []).filter(l => /^[-*+]\s+/.test(l)).map(l => l.replace(/^[-*+]\s+/, "").trim());
  try { const tk = await loadTix(); CLOSED = new Set(Object.keys(tk).filter(k => tixDone(tk[k]))); } catch (e) {}
  const todos = R.todos = dayTodos(text);
  todos.forEach((x, i) => x.id = "t" + i);
  R.main = pairLine(text, "Top priority", todos);
  R.side = pairLine(text, "Second priority", todos);
  R.chores = choreItems(text, todos);

  // Now and next: an item with no end time runs until the next one starts, the last one counts as an hour; exact times win over words like "Afternoon"
  const items = scheduleItems(text, today);
  let cur = -1, nxt = -1, curUntil = null;
  items.forEach((x, i) => {
    const until = x.e || (items[i + 1] ? items[i + 1].s : new Date(+x.s + 3600e3));
    if (x.s <= NOW && NOW < until && (cur < 0 || !x.fuzzy)) { cur = i; curUntil = until; }
    if (x.s > NOW && nxt < 0) nxt = i;
  });
  const short = s => mdPlain(splitTitle(s).short);
  if (cur >= 0) R.now = { time: items[cur].disp, what: short(items[cur].text) };
  if (nxt >= 0) R.next = { time: items[nxt].disp, what: short(items[nxt].text) };
  else {
    const tm = scheduleItems(await readF(SCHED(addDays(today, 1))) || "", addDays(today, 1));
    R.next = tm.length ? { time: "Tomorrow " + tm[0].disp, what: short(tm[0].text) } : { time: "", what: "Nothing else today" };
  }
  const mi = R.main ? items.findIndex(x => sameThing(R.main.name, x.text)) : -1;
  if (R.next && mi >= 0 && mi > cur) R.next.main = items[mi].fuzzy ? items[mi].disp : items[mi].disp.slice(0, 5);

  // Hang checkboxes on the schedule: ones with a time go to the same time (same item first), ones without go to the same item; anything left over is listed separately
  const plan = items.map((x, i) => ({ ...x, todos: [], now: i === cur, past: cur >= 0 ? i < cur : (nxt >= 0 ? i < nxt : true) }));
  for (const td of todos) {
    const tm = mdPlain(td.text).match(/^(\d{1,2}):(\d{2})/);
    let row = null;
    if (tm) {
      const same = plan.filter(p => !p.fuzzy && p.s.getHours() === +tm[1] % 24 && p.s.getMinutes() === +tm[2]);
      row = same.find(p => sameThing(p.text, td.text)) || same[0] || null;
      if (!row) { row = { s: at(today, +tm[1] % 24, +tm[2]), e: null, disp: hm(at(today, +tm[1] % 24, +tm[2])), text: "", sub: [], todos: [], only: true }; plan.push(row); }
    } else {
      row = plan.find(p => sameThing(p.text, td.text)) || null;
      // No time and no name match: hang it on the line that contains at least 70% of its words (e.g. Groceries at Trader Joe's -> 18:00 Trader Joe's near home for groceries)
      if (!row) { row = plan.find(p => nearThing(td.text, [p.text, ...p.sub].join(" "))) || null; if (row) td.near = true; }
      // Still no match: hang it on the last block, marked "not scheduled"
      if (!row && plan.length) { row = plan.reduce((a, b) => b.s > a.s ? b : a); td.noTime = true; }
    }
    if (row) row.todos.push(td); else { td.noTime = true; R.loose.push(td); }   // only reached when the schedule is empty
  }
  plan.sort((a, b) => a.s - b.s);
  // Newly inserted checkbox-only rows: recompute now/past from their time
  plan.forEach(p => { if (p.only) p.past = p.s < NOW && !p.now; });
  R.plan = plan;
  // The current item: the first unchecked to-do in the current block; if the block has no to-dos, the block's short title
  const row = plan.find(p => p.now);
  if (row) {
    const open = row.todos.filter(x => !x.done);
    R.focus = { slot: splitTitle(row.text).short, time: row.disp, left: Math.max(0, Math.ceil((curUntil - NOW) / 60e3)), total: Math.max(1, Math.round((curUntil - row.s) / 60e3)),
                todo: open.length ? open[0].id : null, open: open.length, all: row.todos.length };
  }
  // Unfinished tasks: unchecked items in "To do" (closed, waiting or stuck tickets already count as checked and are not listed); if tomorrow's "To do" has the same item it counts as moved to tomorrow, with tomorrow's time
  // Same item: compare ticket numbers if there are any, otherwise the text without the time
  const tmr = dayTodos(await readF(SCHED(addDays(today, 1))) || "");
  const nums = s => [...String(s).matchAll(/#(\d+)\b/g)].map(m => m[1]);
  const same = (a, b) => { const na = nums(a); return na.length ? na.some(n => nums(b).includes(n)) : mdPlain(tdText(a)).trim() === mdPlain(tdText(b)).trim(); };
  R.undone = todos.filter(x => !x.done).map(x => { const y = tmr.find(t => same(x.text, t.text));
    return { id: x.id, tmr: y ? ((mdPlain(y.text).match(/^(\d{1,2}:\d{2})/) || [])[1] || "") : null }; });
  return R;
}

// ==== Workouts: Workout Checklist has one set per line, "- [ ] Day | Body part | Set # | Exercise reps", read and written together with exercise-coach
const MOVE_FILE = `${LIFE}/Workouts/Workout Checklist.md`;
const SET_LINE = /^- \[( |x)\] (Mon|Tue|Wed|Thu|Fri|Sat|Sun) \| (.+?) \| (\d+) \| (.+)$/;
// Cards hide the note in parentheses at the end of a line ("(skipped: worked late)", "(moved from Tue)" and so on); the file keeps it
const exName = s => String(s).replace(/\s*\((?:skipped|lighter|another day|moved to|moved from)\b[^()]*\)\s*$/i, "").trim();
const mtimeF = window.__ldMtime || (async p => app.vault.getAbstractFileByPath(p)?.stat?.mtime ?? null);
// Rep log: after a set, log how many reps you did, one set per line, newest first
const REPS_FILE = `${LIFE}/Workouts/Rep Log.md`;
const REPS_LINE = /^- (\d{4}-\d{2}-\d{2}) \| (Mon|Tue|Wed|Thu|Fri|Sat|Sun) \| (.+?) \| (\d+) \| (.+?) \| (\d+)\s*$/;
const REPS_HEAD = "This is the rep log for the [[Training Plan]]: when you finish a set, log how many reps you did, one set per line, newest first. The code only adds lines here and never resets anything; editing a number by hand is fine too.\n\nFormat: - Date | Day | Body part | Set # | Exercise | Reps\n\n## Reps\n\n";
async function loadMove(today, pomo, rest) {
  const st = (section(await readF(SCHED(today)), "Today's workout") || []).filter(l => /^[-*+]\s+/.test(l)).map(l => l.replace(/^[-*+]\s+/, "").trim());
  const extra = st;
  const t = await readF(MOVE_FILE);
  if (t == null) return { none: "Can't read Workout Checklist", extra };
  const wk = (t.match(/^this week: *(.+)$/m) || [])[1], stale = wk !== ymd(monday(today)), day = WD[today.getDay()];
  // All of this week's sets (if "this week" is still last week, treat everything as unchecked: the first check switches the week)
  const week = t.split("\n").map(l => l.match(SET_LINE)).filter(Boolean)
    .map((x, i) => ({ id: "m" + i, key: x[2] + x[3] + x[4], done: !stale && x[1] === "x", day: x[2], m: x[3], n: +x[4], ex: exName(x[5]) }));
  const sets = week.filter(s => s.day === day);
  const done = sets.filter(s => s.done).length, left = done < sets.length;
  const reps = ((await readF(REPS_FILE)) || "").split("\n").map(l => l.match(REPS_LINE)).filter(Boolean)
    .map(x => ({ date: x[1], day: x[2], m: x[3], n: +x[4], ex: x[5], r: +x[6] })).sort((a, b) => b.date.localeCompare(a.date));
  const hist = (t.split("## Weekly log")[1] || "").split("\n").filter(l => l.startsWith("- ")).map(l => l.slice(2));
  // Next-set reminder: if the rest countdown is running, wait for it and remind when it ends (started by logging reps yourself, so it fires at any time).
  // Other reminders only inside MOVE_HOURS: the focus timer ran out; or no countdown is running and REST_SEC seconds have passed since the last check (the checklist file's last modified time), counting from the start time if nothing is checked yet today
  const [a, b] = MOVE_HOURS.map(s => { const [h, mi] = s.split(":"); return at(today, +h, +mi); });
  const inWin = NOW >= a && NOW < b;
  let due;
  if (rest && rest.phase === "run") due = false;
  else if (rest && rest.phase === "ring") due = left;
  else if (pomo && pomo.phase === "run") due = false;
  else if (pomo && pomo.phase === "ring") due = left && inWin;
  else {
    const mt = await mtimeF(MOVE_FILE);
    const last = Math.max(+a, done && mt ? mt : 0);
    due = left && inWin && +NOW >= last + REST_SEC * 1e3;
  }
  return { sets, week, done, due, inWin, extra, reps, hist, day, date: ymd(today) };
}

// ==== Focus timer: the time you tapped "Start" is stored on this device (not in the vault; phone and computer keep their own)
const POMO_KEY = "ld-pomo-" + (app.appId || "");
const pomoStore = window.__ldPomo || { get: () => localStorage.getItem(POMO_KEY), set: v => v ? localStorage.setItem(POMO_KEY, v) : localStorage.removeItem(POMO_KEY) };
function loadPomo() {
  let p = null; try { p = JSON.parse(pomoStore.get() || "null"); } catch (e) { }
  if (!p || !p.start || +NOW < p.start) return null;
  const end = p.start + BREAK_MIN * 60e3;
  if (+NOW < end) return { phase: "run", end, left: Math.ceil((end - NOW) / 60e3) };
  if (+NOW < end + 30 * 60e3) return { phase: "ring", end };   // stays for 30 minutes after time is up; if nothing was checked or skipped, it clears itself
  return null;
}
// ==== Rest between sets: logging reps for a set starts a REST_SEC countdown; the start time is also stored on this device
const REST_KEY = "ld-rest-" + (app.appId || "");
const restStore = window.__ldRest || { get: () => localStorage.getItem(REST_KEY), set: v => v ? localStorage.setItem(REST_KEY, v) : localStorage.removeItem(REST_KEY) };
function loadRest() {
  let p = null; try { p = JSON.parse(restStore.get() || "null"); } catch (e) { }
  if (!p || !p.start || +NOW < p.start - 60e3) return null;   // within a minute counts as just tapped (a test's pretend time does not move forward)
  const end = p.start + REST_SEC * 1e3;
  if (+NOW < end) return { phase: "run", start: p.start, end };
  if (ymd(new Date(p.start)) === ymd(NOW)) return { phase: "ring", start: p.start, end };   // stays after time is up until you check the next set or tap Close; clears itself after today
  return null;
}
// Three beeps when time is up: the AudioContext is woken up on the tap that logs reps (a finger on the screen), which is what lets a phone make sound later; each rest beeps only once
// window.__ldBeepGain and __ldBeepLog are only for tests: set the volume to 0 and record whether it beeped
function ldAudio() {
  try {
    const AC = window.AudioContext || window.webkitAudioContext; if (!AC) return null;
    if (!window.__ldAC || window.__ldAC.state === "closed") window.__ldAC = new AC();
    if (window.__ldAC.state === "suspended") window.__ldAC.resume();
    return window.__ldAC;
  } catch (e) { return null; }
}
function ldUnlock() {
  const ac = ldAudio(); if (!ac) return;
  try { const s = ac.createBufferSource(); s.buffer = ac.createBuffer(1, 1, 22050); s.connect(ac.destination); s.start(0); } catch (e) { }
}
function ldBeep(start) {
  if (window.__ldBeeped === start) return false;
  window.__ldBeeped = start;
  const vol = window.__ldBeepGain != null ? window.__ldBeepGain : REST_BEEP, ac = ldAudio();
  if (window.__ldBeepLog) window.__ldBeepLog.push({ start, vol, state: ac ? ac.state : "none" });
  if (!ac || !(vol > 0)) return true;
  try {
    const t0 = ac.currentTime + 0.05;
    for (let i = 0; i < 3; i++) {
      const o = ac.createOscillator(), g = ac.createGain(), t = t0 + i * 0.3;
      o.type = "sine"; o.frequency.value = 880;
      g.gain.setValueAtTime(0, t); g.gain.linearRampToValueAtTime(vol, t + 0.02); g.gain.setValueAtTime(vol, t + 0.16); g.gain.linearRampToValueAtTime(0, t + 0.2);
      o.connect(g); g.connect(ac.destination); o.start(t); o.stop(t + 0.22);
    }
  } catch (e) { }
  return true;
}

// ==== Tables, numbers
function table(lines) {
  const rows = (lines || []).map(l => l.trim()).filter(l => l.startsWith("|"));
  if (!rows.length) return [[], []];
  const split = l => l.replace(/^\|/, "").replace(/\|$/, "").split("|").map(c => c.trim());
  return [split(rows[0]), rows.slice(1).filter(r => !/^\|[\s\-:|]+\|$/.test(r)).map(split)];
}
const num = s => { const m = String(s ?? "").replace(/,/g, "").match(/-?\d+(?:\.\d+)?/); return m ? parseFloat(m[0]) : null; };
function frontmatter(t) {
  const ls = (t || "").split("\n"), fm = {};
  if (ls[0]?.trim() !== "---") return fm;
  for (let i = 1; i < ls.length && ls[i].trim() !== "---"; i++) { const m = ls[i].match(/^([^:]+):\s*(.*)$/); if (m) fm[m[1].trim()] = m[2].trim(); }
  return fm;
}
const monday = d => addDays(at(d, 0, 0), -((d.getDay() + 6) % 7));
// month/day -> date: pick the year closest to today
function mdDate(m, d, ref) { let x = new Date(ref.getFullYear(), m - 1, d); if (x - ref > 180 * 864e5) x.setFullYear(x.getFullYear() - 1); else if (ref - x > 180 * 864e5) x.setFullYear(x.getFullYear() + 1); return x; }

// ==== Food, body: 001 Life Log/Food/<date> Food Log.md (table "What I ate", properties "waist" and "watch burn"), 003 Life Notes/Nutrition Targets.md (targets, deficit ladder)
const FOOD = d => `${LIFE}/Food/${ymd(d)} Food Log.md`;
async function dayFood(d) {
  const t = await readF(FOOD(d));
  if (t == null) return null;
  const fm = frontmatter(t), [head, rows] = table(section(t, "What I ate"));
  const ci = Object.fromEntries(head.map((h, i) => [h, i]));
  const cell = (r, k) => ci[k] != null && ci[k] < r.length ? r[ci[k]] : "";
  const items = rows.map(r => ({ t: (cell(r, "Time").match(/\d{1,2}:\d{2}/) || [""])[0], meal: cell(r, "Meal"), what: cell(r, "Item"),
    kcal: num(cell(r, "Cal")) || 0, p: num(cell(r, "Protein")) || 0 }));
  return { text: t, items, kcal: items.reduce((a, x) => a + x.kcal, 0), prot: items.reduce((a, x) => a + x.p, 0),
           watch: num(fm["watch burn"]), waist: num(fm["waist"]) };
}
async function dietSettings(today) {
  const t = await readF(`${NOTES}/Nutrition Targets.md`);
  if (t == null) return null;
  // "about 1,600 cal a day" and "protein 100 g a day" (also accepts both in one sentence: "1,600 cal a day and protein 100 g a day")
  const nn = s => s.replace(/,/g, "");
  const m1 = t.match(/([\d,]+)\s*cal a day,? and protein\s*([\d,]+)\s*g a day/i), mk = t.match(/about\s*([\d,]+)\s*cal a day/i), mp = t.match(/protein\s*([\d,]+)\s*g a day/i);
  if (m1) { m1[1] = nn(m1[1]); m1[2] = nn(m1[2]); } if (mk) mk[1] = nn(mk[1]); if (mp) mp[1] = nn(mp[1]);
  const m = m1 || (mk && mp ? [null, mk[1], mp[1]] : null);
  const ladder = []; let w1 = null;
  for (const r of table(section(t, "Deficit ladder"))[1]) {
    const wk = (r[0] || "").match(/week\s*(\d+)/i), tg = num(r[2]);
    if (!wk || tg == null) continue;
    ladder.push([+wk[1], tg]);
    const dm = (r[1] || "").match(/(\d+)\/(\d+)/);
    if (+wk[1] === 1 && dm) w1 = mdDate(+dm[1], +dm[2], today);
  }
  ladder.sort((a, b) => a[0] - b[0]);
  // Week one is for observing and has no cap: calories only show what was eaten, protein is still counted
  return { kcal: m ? +m[1] : (m1 ? +m1[1] : (mk ? +mk[1] : null)), prot: m ? +m[2] : (mp ? +mp[1] : null), ladder, w1 };
}
async function loadBody(today) {
  const set = await dietSettings(today);
  const days = [];   // the last 21 days (only days with a file)
  for (let i = 20; i >= 0; i--) { const d = addDays(today, -i), f = await dayFood(d); if (f) days.push({ d, f }); }
  const f0 = days.length && +days[days.length - 1].d === +today ? days[days.length - 1].f : null;
  const R = { set, today: f0 };

  // Food: eaten (table total) / target; next meal = the first meal in "Meal plan" whose time is after the last logged entry and not more than 90 minutes ago
  const plan = [];
  if (f0) for (const l of section(f0.text, "Meal plan") || []) {
    if (/^[\t ]/.test(l)) continue;
    const m = l.trim().match(/^[-*+]\s+(\d{1,2}):(\d{2})\s*(.*)$/);
    if (!m) continue;
    const kp = m[3].match(/about\s*([\d,.]+)\s*cal\s*\/\s*([\d.]+)\s*g\b/i);
    plan.push({ t: `${pad(+m[1])}:${m[2]}`, what: m[3].split(/,\s*about\b/i)[0].trim(), kcal: kp ? +kp[1].replace(/,/g, "") : null, p: kp ? +kp[2] : null, real: /\(actual\)/i.test(m[3]) });
  }
  const lastAte = f0 && f0.items.length ? f0.items.map(x => x.t).filter(Boolean).sort().pop() || "" : "";
  const cut = hm(new Date(+NOW - 90 * 60e3));
  const left = plan.filter(x => !x.real && x.t > lastAte && x.t >= cut);
  R.eat = set && (set.kcal || set.prot) ? { kcal: [Math.round(f0 ? f0.kcal : 0), set.kcal], protein: [Math.round(f0 ? f0.prot : 0), set.prot],
    nextMeal: !f0 ? "Nothing logged for today yet" : left.length ? `${h12(left[0].t)} ${left[0].what.slice(0, 60)}` : (plan.length ? "Everything planned is eaten" : "No meal plan for today yet") } : null;
  R.meals = f0 ? [...f0.items.map(x => ({ t: x.t, what: [x.meal, x.what].filter(Boolean).join(": "), kcal: x.kcal, p: x.p })),
                  ...left.map(x => ({ t: x.t, what: x.what, kcal: x.kcal ?? 0, p: x.p ?? 0, plan: true }))] : [];

  // Body: this week (from Monday up to yesterday; today is not over yet so it does not count), each day's deficit = watch burn - eaten, averaged and compared with that week's target.
  // If no day of this week is settled yet (Monday), look at last week instead. Waist: the latest entry, this week's average and last week's average
  const mon = monday(today);
  const wkOf = d => set && set.w1 ? Math.floor((d - set.w1) / (7 * 864e5)) + 1 : null;
  const tgOf = w => w && set.ladder.length ? (set.ladder.filter(x => x[0] <= w).pop() || [0, null])[1] : null;
  // A week's summary: week number, target, daily average and days on target, all from the same week (so the title, numbers and target never mix two weeks)
  const weekOf = from => {
    const wk = wkOf(from), tg = tgOf(wk);
    const settled = days.filter(x => x.d >= from && x.d < addDays(from, 7) && x.d < today && x.f.watch != null);
    const defs = settled.map(x => x.f.watch - x.f.kcal);
    const avg = defs.length ? defs.reduce((a, b) => a + b, 0) / defs.length : null;
    const hit = settled.filter(x => { const d = x.f.watch - x.f.kcal; return d >= 0 && (tg == null || d >= tg) && (!set?.prot || x.f.prot >= set.prot); }).length;
    return { week: wk, tg, avg, settled: settled.length, hit };
  };
  const W = weekOf(mon), P = W.settled ? null : weekOf(addDays(mon, -7));
  const waist = days.filter(x => x.f.waist != null).map(x => ({ d: x.d, v: x.f.waist }));
  const meanOf = a => a.length ? a.reduce((s, x) => s + x.v, 0) / a.length : null;
  const wThis = meanOf(waist.filter(x => x.d >= mon)), wLast = meanOf(waist.filter(x => x.d >= addDays(mon, -7) && x.d < mon));
  const rnd = w => w && { ...w, avg: w.avg == null ? null : Math.round(w.avg) };
  R.body = { now: rnd(W), prev: P && P.settled ? rnd(P) : null,
             waist: waist.length ? waist[waist.length - 1].v : null, waistThis: wThis, waistLast: wLast };
  // Long-term trend: from the first food log to today, one slot per day. Deficit only for days before today that have a reported burn; waist whenever it was measured
  const first = (await listF(`${LIFE}/Food`)).map(n => n.match(/^(\d{4})-(\d{2})-(\d{2}) Food Log\.md$/)).filter(Boolean)
    .map(m => new Date(+m[1], +m[2] - 1, +m[3])).filter(d => d <= today).sort((a, b) => a - b)[0];
  if (first) {
    const hist = [];
    for (let d = first; d <= today; d = addDays(d, 1)) {
      const f = await foodCached(d);
      hist.push({ d, def: f && f.watch != null && d < today ? Math.round(f.watch - f.kcal) : null, w: f ? f.waist : null });
    }
    R.hist = hist;
  }
  return R;
}
// Past food logs: reuse the last read if the file has not changed (rereading a year of files on every redraw would be slow)
async function foodCached(d) {
  const C = window.__ldFoodCache = window.__ldFoodCache || {}, p = FOOD(d), mt = await mtimeF(p);
  if (mt != null && C[p] && C[p].mt === mt) return C[p].f;
  const f = await dayFood(d), x = f && { watch: f.watch, kcal: f.kcal, waist: f.waist };
  if (mt != null) C[p] = { mt, f: x };
  return x;
}

// ==== Spending: 005 Spending/Spending YYYY-MM.md ("Every purchase" table), 003 Life Notes/Spending Principles.md ("Everyday spending: $N a month" under "Monthly budget")
// Only added up on screen, never written to any file. Rows with "One-time big expense" checked count as big expenses; category "Fixed costs" (rent, monthly plans, subscriptions) is not part of the monthly budget and is skipped; everything else is everyday
const BIG_MARKS = new Set(["✓", "✔", "✔️", "☑", "☑️", "✅", "v", "x", "[x]", "yes", "y", "true", "1"]);
const FIXED = /^Fixed costs$/i;
const usd = v => "$" + Number(v).toLocaleString("en-US", { minimumFractionDigits: Number.isInteger(+v) ? 0 : 2, maximumFractionDigits: 2 });
function parseBudget(line, key) {
  let s = line.split(key).slice(1).join(key);
  s = s.replace(/\([^)]*\)/g, " ").replace(/\d{4}-\d{1,2}-\d{1,2}|\d{1,2}\/\d{1,2}/g, " ").replace(/\ba month\b|\bper month\b|\bmonthly\b|\/\s*month\b/gi, " ");
  const m = s.match(/\$?\s*(\d[\d,]*(?:\.\d+)?)\s*(k)?\b/i);
  if (!m) return null;
  const n = parseFloat(m[1].replace(/,/g, ""));
  const v = m[2] ? n * 1000 : n;

  return v >= 100 ? v : null;
}
const locked = t => t != null && t.slice(0, 12).replace(/^\x00+/, "").startsWith("GITCRYPT");
async function loadMoney(today) {
  const ym = `${today.getFullYear()}-${pad(today.getMonth() + 1)}`;
  const t = await readF(`${MONEY_DIR}/Spending ${ym}.md`);
  if (t == null) return { none: `No spending log for ${today.toLocaleString("en-US", { month: "long" })} yet` };
  if (locked(t)) return { none: "The spending log is encrypted and isn't unlocked on this device" };
  const [head, rows] = table(section(t, "Every purchase"));
  const ci = Object.fromEntries(head.map((h, i) => [h, i]));
  if (ci["Date"] == null || ci["Amount"] == null || ci["Category"] == null) return { none: "The spending log's \"Every purchase\" table headers don't match (needs Date, Amount, Category)" };
  const col = k => { const i = head.findIndex(h => h.includes(k)); return i < 0 ? null : i; };
  const tcol = head.findIndex(h => h.includes("Item") || h.includes("Place")), bcol = col("One-time big expense");
  const cell = (r, i) => i != null && i >= 0 && i < r.length ? r[i].trim() : "";
  let daily = 0, big = 0; const cats = {}, bigList = [];
  for (const r of rows) {
    const dm = cell(r, ci["Date"]).match(/^(\d{4})-(\d{1,2})-(\d{1,2})$/), a = parseFloat(cell(r, ci["Amount"]).replace(/[$,]/g, ""));
    if (!dm || isNaN(a)) continue;
    const d = new Date(+dm[1], +dm[2] - 1, +dm[3]);
    if (d.getMonth() !== today.getMonth() || d > today) continue;
    if (BIG_MARKS.has(cell(r, bcol).replace(/\*\*/g, "").toLowerCase())) { big += a; bigList.push([md(d), cell(r, tcol), a]); }
    else if (FIXED.test(cell(r, ci["Category"]))) continue;
    else { daily += a; const c = cell(r, ci["Category"]) || "Uncategorized"; cats[c] = (cats[c] || 0) + a; }
  }
  let budget = null;
  const bt = await readF(`${NOTES}/Spending Principles.md`);
  if (bt && !locked(bt)) {
    const l = (section(bt, "Monthly budget") || []).find(x => /everyday spending/i.test(x)) || (section(bt, "Principles") || []).find(x => /everyday spending budget/i.test(x));
    if (l) { const key = /everyday spending budget/i.test(l) ? /everyday spending budget/i : /everyday spending/i; budget = parseBudget(l.replace(key, "\u0001"), "\u0001"); }
  }
  // Daily notes: the "### month/day" sections in the spending log, latest three days, first line of each
  const comment = [], ls = bodyLines(t);
  ls.forEach((l, i) => {
    const m = l.match(/^###\s+(\d{1,2})\/(\d{1,2})(?:\D|$)/);
    if (!m) return;
    let first = null;
    for (const x of ls.slice(i + 1)) { if (/^#{1,6}\s/.test(x)) break; if (x.trim()) { first = x; break; } }
    if (first) comment.push([`${+m[1]}/${+m[2]}`, mdPlain(first.trim().replace(/^[-*+]\s+/, "")), mdDate(+m[1], +m[2], today)]);
  });
  comment.sort((a, b) => b[2] - a[2]);
  const dim = new Date(today.getFullYear(), today.getMonth() + 1, 0).getDate();
  const pace = budget ? budget * today.getDate() / dim : null;
  const note = !budget ? "No monthly budget yet" : daily > budget ? "Everyday spending is over this month's budget" : daily > pace ? "Spending ahead of pace" : "Everyday spending is within budget";
  return { daily: [Math.round(daily * 100) / 100, budget], big: Math.round(big * 100) / 100, note, bigList,
           cats: Object.entries(cats).sort((a, b) => b[1] - a[1]).map(([c, a]) => [c, Math.round(a * 100) / 100]),
           comment: comment.slice(0, 3).map(x => [x[0], x[1]]) };
}

// ==== Shopping: the "Shopping list" section of 003 Life Notes/Fridge and Shopping List.md, split into fresh, and frozen + household
async function loadShop() {
  const t = await readF(`${NOTES}/Fridge and Shopping List.md`);
  const ls = section(t, "Shopping list");
  if (!ls) return null;
  const B = [["Household", /household/i], ["Frozen", /frozen|freezer/i], ["Fresh", /fresh|fridge|produce/i]], HOUSE = /paper towel|toilet paper|soap|detergent|dish|sponge|trash bag|foil|plastic wrap|batter(y|ies)|bulb|litter|toothpaste|cleaner|tissue/i;
  const got = { Fresh: [], Frozen: [], Household: [] }; let cat = null;
  for (const l of ls) {
    const s = l.trim(); if (!s) continue;
    const m = s.match(/^[-*+]\s+(?:\[[ xX]\]\s+)?(.*)$/);
    if (m && !/^[\t ]/.test(l)) {
      const item = mdPlain(m[1].split(":")[0].trim());
      const home = cat ? (B.find(b => b[1].test(cat)) || [])[0] : null;
      got[home || (HOUSE.test(item) ? "Household" : /frozen/i.test(item) ? "Frozen" : "Fresh")].push(item);
    } else if (!m) cat = s.length <= 30 ? s : null;
  }
  return { fresh: got["Fresh"], other: [...got["Frozen"], ...got["Household"]] };
}

// ==== Next three weeks: the "Focus for the next few weeks" section of 003 Life Notes/Road Map.md, one block per week "▋ 3/8–3/14 (what this week is called)", one "⇨ " line per item underneath
// If the file can't be read or no block covers today: that cell says "Road Map isn't written yet" and the rest still draws
async function loadWeeks(today) {
  const t = await readF(`${NOTES}/Road Map.md`);
  const ls = section(t, "Focus for the next few weeks");
  if (!ls) return { none: "Road Map isn't written yet" };
  const cols = []; let cur = null;
  for (const l of ls) {
    const s = l.trim();
    const m = s.match(/^▋\s*(\d{1,2})\/(\d{1,2})\s*[–—~-]\s*(\d{1,2})\/(\d{1,2})\s*(?:\(([^)]*)\))?/);
    if (m) {
      const a = mdDate(+m[1], +m[2], today); let b = new Date(a.getFullYear(), +m[3] - 1, +m[4]); if (b < a) b.setFullYear(b.getFullYear() + 1);
      cur = { a, b, name: (m[5] || "").trim(), items: [] }; cols.push(cur); continue;
    }
    if (cur && /^(⇨|[-*+]\s)/.test(s)) cur.items.push(mdPlain(s.replace(/^(⇨|[-*+])\s*/, "")).replace(/\[(#\d+[^\]]*)\]/g, "$1"));
  }
  cols.sort((p, q) => p.a - q.a);
  const st = cols.findIndex(k => k.a <= today && today <= k.b);
  if (st < 0) return { none: "Road Map doesn't cover this week yet" };
  return cols.slice(st, st + 3).map((k, i) => {
    const fl = k.items.find(l => /^Focus:/i.test(l));
    const focus = fl ? fl.split(":").slice(1).join(":").trim() : k.name;
    return { name: ["This week", "Next week", "Week 3"][i], dates: `${md(k.a)}–${md(k.b)}`, projects: k.items.filter(l => l !== fl), focus: /^TBD\b/i.test(focus) ? "" : focus };
  });
}

// ==== This week's calendar: the "Schedule" section of this week's seven schedule files, drawn as a week calendar by time (only time, short title, kind)
// Colors are Google Calendar's standard event colors (Peacock, Sage, Flamingo, Tangerine, Grape); the kind comes from the keywords in CAL_KINDS below, first match from the top wins; no match is gray
const CAL_COLOR = { work: "#039BE5", body: "#33B679", people: "#E67C73", errands: "#F4511E", review: "#8E24AA" };
const CAL_KINDS = [
  ["review", /\b(weekly review|review|reflection|freewriting|weekly plan)\b/i],
  ["errands", /\b(Blue Line|train|CTA|bus|Divvy|bike|drive|commute|Trader Joe'?s|grocer(y|ies)|post office|USPS|mail|oil change|bank|pay)\b/i],
  ["work", /\b(work|overtime|meeting|call|illustration|line art|color|sketch(es)?|portfolio|quote|ticket)\b|#\d+/i],
  ["body", /\b(climb(ing)?|run|jog|bands?|stretch|walk|yoga|workout|doctor|clinic|ENT|dentist|bedtime|bed|sleep)\b/i],
  ["people", /\b(Jake|Priya|Mom|Dad|family|dinner with|friends|coworkers|team dinner|lunch with|Naperville)\b/i],
];
async function loadCal(today) {
  const mon = monday(today), days = [];
  for (let k = 0; k < 7; k++) {
    const dd = addDays(mon, k), items = scheduleItems(await readF(SCHED(dd)) || "", dd);
    days.push({ label: `${WD[dd.getDay()]} ${md(dd)}`, today: +dd === +today, past: dd < today,
      ev: items.map((x, i) => {
        // Start and end become "minute of the day", which sets the height on the calendar; no end time runs until the next item (the last one gets an hour); anything crossing midnight ends at 24:00
        const until = x.e || (items[i + 1] ? items[i + 1].s : new Date(+x.s + 3600e3));
        const s = x.s.getHours() * 60 + x.s.getMinutes();
        let en = until.getHours() * 60 + until.getMinutes();
        if (en <= s) en = 24 * 60;
        if (!x.e && items[i + 1] && en - s > 60) en = s + 60;   // items with only a start time ("23:00 Bed") don't stretch to the next item, they get one hour
        const title = mdPlain(splitTitle(x.text).short);
        const kind = (CAL_KINDS.find(r => r[1].test(title)) || [])[0] || "";
        return { time: x.disp, title, cat: kind, s, e: en, past: until <= NOW };
      }) });
  }
  return { days, age: 0, stale: false };
}

// ==== Today's log: the top DIARY_N entries (newest first) of "Today's log" in Life Log/Journal/<date> Journal.md, with the HH:MM at the start of each split off
const DIARY_N = 8;
async function loadDiary(today) {
  const path = `${LIFE}/Journal/${ymd(today)} Journal.md`, t = await readF(path);
  if (t == null) return { path, has: false, all: 0, rows: [] };   // no file means no "Open the journal" link: openLinkText would create an empty file
  const ls = (section(t, "Today's log") || []).filter(l => /^[-*+]\s+/.test(l)).map(l => mdPlain(l.replace(/^[-*+]\s+/, "")).replace(/\[#(\d+)\b\s*([^\]]*)\]/g, (m, n, x) => `#${n}${x ? " " + x.trim() : ""}`).trim()).filter(Boolean);
  return { path, has: true, all: ls.length, rows: ls.slice(0, DIARY_N).map(l => { const m = l.match(/^(\d{1,2}:[\dx]{2})\s+(.*)$/); return m ? { t: m[1], text: m[2] } : { t: "", text: l }; }) };
}

// ==== Tickets: one file each in 004 Work/Tickets/, named "number name.md" (" - " in the name shows as ": "), with status, category, estimate and due in the properties; the first bullet under "Notes" is the latest progress
const TIX_DIR = `${WORK}/Tickets`, BOARD = `${WORK}/Ticket Board.md`;
let TIXP = null;
const loadTix = () => TIXP || (TIXP = (async () => {
  const out = {};
  for (const name of await listF(TIX_DIR)) {
    const m = name.match(/^(\d+)\s+(.+)\.md$/);
    if (!m) continue;
    const t = await readF(`${TIX_DIR}/${name}`);
    if (t == null) continue;
    const fm = frontmatter(t), st = (fm["status"] || "").trim();
    const say = (section(t, "Notes") || []).map(l => l.trim()).find(l => /^[-*+]\s+/.test(l));
    const now = say ? mdPlain(say.replace(/^[-*+]\s+/, "")).replace(/\[(#\d+[^\]]*)\]/g, "$1") : "";
    out[m[1]] = { title: m[2].trim().replace(" - ", ": "), file: `${TIX_DIR}/${name}`, status: st, closed: /^(Done|Dropped)$/i.test(st),
      est: num(fm["estimate"]), due: fm["due"] || "", who: fm["category"] || "", now: now.length > 80 ? now.slice(0, 80) + "…" : now, next: "", progress: null };
  }
  return out;
})());

// ==== Today's map: every ticket mentioned in today's schedule file gets a building (not the ones in "🔧" adjustment lines, those are tickets moved to another day)
// Size comes from the ticket's "estimate"; if blank, from how long its block is in the schedule (split evenly if a block has several tickets)
// Up to half an hour is small (1 tile), up to 2 hours medium (2 tiles), bigger is large (3 tiles)
// The kind comes from keywords in the ticket name, first match from the top wins, otherwise a cottage; the zone comes from the kind: Work, Writing, Life, Social
// ==== Waiting on: the "Waiting" section of Ticket Board (tickets where the ball is in someone else's court), each with the latest note from the ticket
async function loadWait() {
  const t = await readF(BOARD);
  if (t == null) return { err: "Can't read Ticket Board" };
  const rows = table(section(t, "Waiting"))[1];
  let tk = {}; try { tk = await loadTix(); } catch (e) { }
  const list = rows.map(r => {
    const c = r[0] || "", n = (c.match(/#(\d+)/) || [])[1];
    if (!n) return null;
    const x = tk[n] || {}, wl = (c.match(/\[\[([^\]|]+)/) || [])[1];
    return { n: +n, title: x.title || mdPlain(c).replace(/^#\d+\s*/, "").replace(/^\d+\s+/, "").replace(" - ", ": "), now: x.now || "", file: x.file || (wl ? `${TIX_DIR}/${wl}.md` : "") };
  }).filter(Boolean);
  return { list, old: 0 };
}
const TOWN_KINDS = [
  ["hospital", "Life", /\b(doctor|clinic|checkup|dentist|ENT|vet|vaccine|copay)\b/i],
  ["workshop", "Work", /\b(illustration|line art|color|sketch(es)?|menu|design|assets|draw(ing)?)\b/i],
  ["restaurant", "Social", /\b(restaurant|date|dinner|lunch|brunch|coffee|cafe)\b/i],
  ["post", "Social", /\b(message|letter|mail|reply|quote|email|contact|DM|text)\b/i],
  ["school", "Work", /\b(exam|study|class|course|lecture|lesson)\b/i],
  ["website", "Work", /\b(website|site|web page|portfolio|IG|Instagram|social|blog)\b/i],
  ["books", "Writing", /\b(writing|article|draft|read(ing)?|book)\b/i],
  ["factory", "Life", /\b(car|oil|repair|maintenance|move|organize)\b/i],
  ["bank", "Work", /\b(contract|spending|tax|pay|bill|money|insurance|fund|save)\b/i],
  ["castle", "Work", /\b(review|Road Map|annual|plan|Lisbon|trip|travel)\b/i],
];
// Sign text: the word in the ticket name that best tells you which ticket it is. First drop a leading "Project name:" and anything in parentheses, then look for the words below in order; the first match wins;
// otherwise take the first chunk (before a comma or |), drop leading verbs, use it if it is 14 characters or less, else the project name, else its first two words. To pick it yourself, use KW_FIX at the top
const KW_ROLE = /^([^:]{2,40})\s*:/;
const KW_WORDS = ["Color", "Line art", "Sketches", "Quote", "Contract", "Portfolio", "Website", "Oil change", "Menu", "Illustration", "Climbing", "Run", "Bands", "Doctor", "Dentist", "Trader Joe's", "Groceries",
  "Lisbon", "Flights", "Hotel", "Review", "Reflection", "Spending", "Rent", "Cat litter", "Vet", "Instagram", "Copy", "Assets", "Resume", "Checkup"];
const kwRx = w => new RegExp("\\b" + w.replace(/[.*+?^${}()|[\]\\]/g, "\\$&").replace(/(es|s)$/i, ""), "i");
const KW_STOP = /^(the|a|an|and|or|of|to|for|with|on|in|at|my|her|his|their|from)$/i;
const KW_LEAD = /^((find out|figure out|confirm|message|next week|tomorrow|today|this week|go to|go|do|open|find|write|give|call|help|read|edit|decide|research|evaluate|look at|check|update|reply to|post|put|make|get|send|the|a|an|my)\s+)+/i;
function keyword(n, title) {
  if (KW_FIX[n]) return KW_FIX[n];
  const t = (title || "").replace(/\([^)]*\)|["“”]/g, "").trim(), role = t.match(KW_ROLE), core = role ? t.slice(role[0].length) : t;
  const w = KW_WORDS.find(x => kwRx(x).test(core)) || KW_WORDS.find(x => kwRx(x).test(t));
  if (w) return w;
  const c = core.split(/[:,|;]/)[0].trim().replace(KW_LEAD, "").trim(), cap = s => s.charAt(0).toUpperCase() + s.slice(1);
  if (c.length <= 14) return c ? cap(c) : (role ? role[1].trim() : `#${n}`);
  if (role && role[1].trim().length <= 14) return role[1].trim();
  return cap(c.split(/\s+/).filter(x => !KW_STOP.test(x)).slice(0, 2).join(" ")).slice(0, 14);
}
const ZONE4 = { Writing: [0, 6, 0, 6], Work: [8, 15, 0, 6], Life: [0, 6, 8, 15], Social: [8, 15, 8, 15] };   // i and j ranges for each zone; 7 is the road
const ZONE_SIGN = { Writing: [6, 6], Work: [8, 6], Life: [6, 8], Social: [8, 8] };   // the zone name stands on the tile next to the crossroads, no building there
const townWater = (i, j) => (j === 15 && i < 6) || (j === 14 && i < 3) || (i === 0 && j > 11);
async function loadTown(today) {
  const t = await readF(SCHED(today));
  if (t == null) return { none: "No schedule file for today yet" };
  let cache = {};
  try { cache = await loadTix(); } catch (e) { cache = {}; }
  const todos = dayTodos(t), main = pairLine(t, "Top priority", todos), side = pairLine(t, "Second priority", todos), items = scheduleItems(t, today);
  const list = [], seen = new Map();
  for (const l of bodyLines(t)) {
    if (l.includes("🔧")) continue;
    for (const m of l.matchAll(/\[#(\d+)\b\s*([^\]]*)\]/g)) {
      const n = +m[1], title = m[2].trim();
      if (!seen.has(n)) { const x = { n, title }; seen.set(n, x); list.push(x); } else if (!seen.get(n).title) seen.get(n).title = title;
    }
  }
  const has = n => s => new RegExp(`#${n}(?!\\d)`).test(s || "");
  const slotText = x => [x.text, ...x.sub.filter(s => !s.includes("🔧"))].join(" ");
  const slotH = n => { const it = items.find(x => has(n)(slotText(x))); if (!it || !it.e) return null;
    const k = new Set([...slotText(it).matchAll(/#(\d+)(?!\d)/g)].map(m => m[1])).size || 1; return (it.e - it.s) / 36e5 / k; };
  const B = list.map((x, order) => {
    const c = cache[x.n] || {}, title = x.title || c.title || "", tds = todos.filter(td => has(x.n)(td.text));
    const hours = c.est ?? c.hours ?? slotH(x.n) ?? 0.25;
    const [k, zone] = TOWN_KINDS.find(r => r[2].test(title)) || ["cottage", "Life"];
    // Built = the ticket is closed, or its status is Waiting (tixDone); only if the ticket file can't be read, use the checkboxes in the schedule file
    const done = c.closed != null ? tixDone(c) : tds.length ? tds.every(td => td.done) : [main, side].some(p => p && p.done && has(x.n)(p.name));
    const info = { full: c.title || title, est: c.est ?? null, status: c.status || "", progress: c.progress ?? null, now: c.now || "", next: c.next || "", who: c.who || "", known: c.closed != null, file: c.file || "" };
    return { n: x.n, title, hours, s: hours <= 0.5 ? 1 : hours <= 2 ? 2 : 3, k, zone, done, order, kw: keyword(x.n, c.title || title), info };
  });
  const cnt = {}; for (const b of B) b.v = cnt[b.k] = (cnt[b.k] ?? -1) + 1;   // which building of this kind it is, used to pick colors
  B.sort((a, b) => b.s - a.s || a.order - b.order);
  // Laying out: big ones first; within a zone from back to front, every other tile, with one empty tile around each; if the zone is full, go to another zone
  const occ = new Set();
  const free = (i, j) => i >= 0 && j >= 0 && i < 16 && j < 16 && i !== 7 && j !== 7 && !townWater(i, j) && !Object.values(ZONE_SIGN).some(([a, c]) => a === i && c === j);
  const fits = (z, i, j, s) => { const [i0, i1, j0, j1] = ZONE4[z];
    for (let a = 0; a < s; a++) for (let c = 0; c < s; c++) { const x = i + a, y = j + c; if (x < i0 || x > i1 || y < j0 || y > j1 || !free(x, y)) return false; }
    for (let a = -1; a <= s; a++) for (let c = -1; c <= s; c++) if (occ.has(`${i + a},${j + c}`)) return false;
    return true; };
  for (const b of B) for (const z of [b.zone, ...Object.keys(ZONE4).filter(z => z !== b.zone)]) {
    const [i0, i1, j0, j1] = ZONE4[z], cand = [];
    for (let j = j0; j <= j1; j++) for (let i = i0; i <= i1; i++) cand.push([i, j]);
    cand.sort((p, q) => ((p[0] - i0) % 2 + (p[1] - j0) % 2) - ((q[0] - i0) % 2 + (q[1] - j0) % 2));
    const hit = cand.find(([i, j]) => fits(z, i, j, b.s));
    if (!hit) continue;
    [b.i, b.j] = hit;
    for (let a = 0; a < b.s; a++) for (let c = 0; c < b.s; c++) occ.add(`${b.i + a},${b.j + c}`);
    break;
  }
  const placed = B.filter(b => b.i != null);
  return { list: placed, lost: B.length - placed.length, total: B.length, done: B.filter(b => b.done).length };
}

// ==== Weather: Open-Meteo (no key, no account); the only thing sent out is the WX_AT coordinates.
// The forecast is stored on this device and not refetched within 30 minutes; every minute the reminders are recalculated for the current time. Fetching doesn't block; when it finishes it redraws once on its own
const WX_KEY = "ld-wx-1";
const WX_URL = `https://api.open-meteo.com/v1/forecast?latitude=${WX_AT.lat}&longitude=${WX_AT.lon}&timezone=America%2FChicago&forecast_days=2`
  + "&temperature_unit=fahrenheit&wind_speed_unit=mph&precipitation_unit=inch"
  + "&current=temperature_2m,weather_code,precipitation"
  + "&hourly=temperature_2m,apparent_temperature,precipitation_probability,precipitation,weather_code,uv_index,wind_speed_10m"
  + "&daily=weather_code,temperature_2m_max,temperature_2m_min";
const wxGet = window.__ldWxFetch || (url => {   // __ldWxFetch is only for tests: swaps out the weather fetch
  let rq = null; try { rq = require("obsidian").requestUrl; } catch (e) { }
  const go = rq ? rq({ url, throw: true }).then(r => r.json) : fetch(url).then(r => { if (!r.ok) throw new Error("HTTP " + r.status); return r.json(); });
  return Promise.race([go, new Promise((_, no) => setTimeout(() => no(new Error("No answer after 15 seconds")), 15e3))]);
});
const wxOk = j => !!(j && j.current && j.hourly && Array.isArray(j.hourly.time) && j.daily && Array.isArray(j.daily.time));
async function loadWx() {
  if (window.__ldWxFetch) { try { const j = await wxGet(WX_URL); return wxOk(j) ? { j, t: Date.now() } : { err: "The weather data came back wrong" }; } catch (e) { return { err: String(e && e.message || e) }; } }
  const C = window.__ldWxC || (window.__ldWxC = {}), where = `${WX_AT.lat},${WX_AT.lon}`;
  if (!C.d) { try { const s = JSON.parse(localStorage.getItem(WX_KEY) || "null"); if (s && wxOk(s.j)) C.d = s; } catch (e) { } }
  if (C.d && C.d.where !== where) C.d = null;
  const age = C.d ? Date.now() - C.d.t : Infinity;
  if (age > 30 * 60e3 && !C.busy && !(C.fail && Date.now() - C.fail < 5 * 60e3)) {
    C.busy = true;
    wxGet(WX_URL).then(j => {
      if (!wxOk(j)) throw new Error("The weather data came back wrong");
      C.d = { where, t: Date.now(), j }; C.fail = 0; C.err = null;
      try { localStorage.setItem(WX_KEY, JSON.stringify(C.d)); } catch (e) { }
    }).catch(e => { C.fail = Date.now(); C.err = String(e && e.message || e); })
      .finally(() => { C.busy = false; if (root.isConnected && typeof comp.render === "function") comp.render(); });
  }
  if (C.d && age < 6 * 3600e3) return { j: C.d.j, t: C.d.t };
  return C.busy ? { wait: true } : { err: C.err || "Not fetched yet" };
}
const WXC = { 0: "Clear", 1: "Mostly clear", 2: "Partly cloudy", 3: "Overcast", 45: "Fog", 48: "Fog", 51: "Drizzle", 53: "Drizzle", 55: "Drizzle", 56: "Freezing drizzle", 57: "Freezing drizzle",
  61: "Light rain", 63: "Rain", 65: "Heavy rain", 66: "Freezing rain", 67: "Freezing rain", 71: "Light snow", 73: "Snow", 75: "Heavy snow", 77: "Snow grains", 80: "Showers", 81: "Showers", 82: "Heavy showers",
  85: "Snow showers", 86: "Snow showers", 95: "Thunderstorm", 96: "Thunderstorm with hail", 99: "Thunderstorm with hail" };
const wxWet = c => (c >= 51 && c <= 67) || (c >= 80 && c <= 82) || c >= 95;
// Reminders use the hourly forecast from this hour to the end of today; after 21:00 they look at tomorrow from 06:00. Even when showing example data, the weather is for the real today
function wxView(W) {
  if (!W || W.wait) return { wait: true };
  if (W.err) return { err: W.err };
  const j = W.j, H = j.hourly, late = WX_NOW.getHours() >= 21, day = ymd(late ? addDays(WX_NOW, 1) : WX_NOW);
  const from = late ? `${day}T06:00` : `${day}T${pad(WX_NOW.getHours())}:00`;
  const hs = H.time.map((t, i) => ({ t, h: +t.slice(11, 13), feel: H.apparent_temperature[i], pp: H.precipitation_probability[i] ?? 0,
    pr: H.precipitation[i] ?? 0, uv: H.uv_index[i] ?? 0, ws: H.wind_speed_10m[i] ?? 0 })).filter(x => x.t.slice(0, 10) === day && x.t >= from && x.feel != null);
  const di = j.daily.time.indexOf(day);
  if (!hs.length || di < 0) return { err: "The forecast has no data for today" };
  const r0 = v => Math.round(v), when = late ? "Tomorrow: " : "", c = j.current;
  const pmax = Math.max(...hs.map(x => x.pp)), first = hs.find(x => x.pp >= 50 || x.pr >= 0.01);
  let rain, lv;
  if (!late && (c.precipitation > 0 || wxWet(c.weather_code))) { rain = "It's raining now, bring an umbrella"; lv = 2; }
  else if (first) { rain = `${when}Bring an umbrella: rain likely from ${hr12(first.h)} (${Math.max(...hs.filter(x => x.t >= first.t).map(x => x.pp))}%)`; lv = 2; }
  else if (pmax >= 30) { rain = `${when}Bring a compact umbrella: rain chance up to ${pmax}%`; lv = 1; }
  else { rain = `${when}No umbrella needed: rain chance up to ${pmax}%`; lv = 0; }
  const fmin = r0(Math.min(...hs.map(x => x.feel))), fmax = r0(Math.max(...hs.map(x => x.feel)));
  const uv = Math.max(...hs.map(x => x.uv)), ws = r0(Math.max(...hs.map(x => x.ws))), more = [];
  more.push(fmin <= 54 ? `Cold, wear a warm coat (feels like ${fmin}° at the lowest)` : fmin <= 63 ? `Wear a jacket (feels like ${fmin}° at the lowest)` : fmin <= 70 ? `Bring a light jacket (feels like ${fmin}° at the lowest)`
    : fmax >= 90 ? `Hot, drink plenty of water (feels like up to ${fmax}°)` : `No jacket needed (feels like ${fmin}–${fmax}°)`);
  if (uv >= 6) more.push("Strong UV, wear sunscreen"); else if (uv >= 3) more.push("Put on sunscreen before heading out");
  if (ws >= 20) more.push(`Windy (${ws} mph)`);
  return { temp: r0(c.temperature_2m), nowS: WXC[c.weather_code] || "", lv, rain, more,
    day: `${late ? "Tomorrow" : "Today"} ${WXC[j.daily.weather_code[di]] || ""} ${r0(j.daily.temperature_2m_min[di])}–${r0(j.daily.temperature_2m_max[di])}°`,
    old: Date.now() - W.t > 90 * 60e3 ? h12(hm(new Date(W.t))) : null };
}

const T = await loadToday();
const TODAY0 = at(NOW, 0, 0);
const POMO = loadPomo(), REST = loadRest();
const [BD, MONEY, SHOP, WEEKS, CAL, DIARY, TOWN, MOVE] = await Promise.all([loadBody(TODAY0), loadMoney(TODAY0), loadShop(), loadWeeks(TODAY0), loadCal(TODAY0), loadDiary(TODAY0), loadTown(TODAY0), loadMove(TODAY0, POMO, REST)]);
const D = {
  date: T.date, theme: T.theme, hasFile: T.hasFile, updated: hm(window.__ldNow ? NOW : new Date()),
  main: T.main, side: T.side, chores: T.chores, now: T.now, next: T.next, focus: T.focus, pomo: POMO, rest: REST, move: MOVE, bring: T.bring, plan: T.plan, loose: T.loose, undone: T.undone || [],
  eat: BD.eat, body: BD.body, money: MONEY, meals: BD.eat ? BD.meals : null, shop: SHOP,
  weeks: WEEKS, cal: CAL, hist: BD.hist, diary: DIARY, town: TOWN, wx: wxView(await loadWx()), wait: await loadWait(),
};
const SRC = DEMO ? "Example data (no schedule file for today yet, so this is the most recent day with data)" : BASE ? "Test data" : "Files in this vault";

// ==== If the data is the same as last time, don't redraw (only the data counts, not the update time)
const SIG = JSON.stringify({ ...D, updated: 0 });
if (comp.__ld && comp.__ld.sig === SIG && root.contains(comp.__ld.nodes[0])) return;
root.replaceChildren();

// ── Everything below is only about the look ──
const LD_FONT = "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";
const esc = s => String(s).replace(/[&<>"]/g, c => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" }[c]));
// 12-hour time with a smaller AM/PM, for narrow time columns
const h12h = s => esc(h12(s)).replace(/ (AM|PM)$/, '<span class="ap"> $1</span>');
const n0 = v => Number(v).toLocaleString("en-US");
const ST = window.__ldState || (window.__ldState = { open: {} });

root.classList.add("ld-root");
const style = document.createElement("style");
style.textContent = `@font-face{font-family:"LD Cubic";src:url(data:font/woff;base64,${LD_FONT}) format("woff");font-display:block}` + LOOK;
root.appendChild(style);
dv.component.register(() => style.remove());

// ── Parts ──
const bar = (v, max, kind = "") => {
  const on = Math.round(Math.min(1, v / max) * 10);
  return `<div class="ld-bar ${kind}">${Array.from({ length: 10 }, (_, i) => `<i class="${i < on ? "on" : ""}"></i>`).join("")}</div>`;
};
const cur = `<span class="ld-cur"></span>`;
// Pixel icon (you): a 5×8 grid, a little sprout in a pot. To make it look like you, edit these two lines ("." is empty, other letters map to the colors below)
const ME_PX = [".l.l.", "ll.ll", ".lgl.", "..g..", "..g..", "ppppp", ".ppp.", ".ppp."];
const KC = { l: "#7CC36A", g: "#4E8F3A", p: "#C06A3E" };
const sprite = (x0, y0) => ME_PX.map((r, y) => [...r].map((c, x) => c === "." ? "" :
  `<rect x="${x0 + x}" y="${y0 + y}" width="1" height="1" fill="${KC[c]}"/>`).join("")).join("");

// [text](url) in the schedule file becomes a tappable link, [[note]] keeps only the name, a ticket ref [#N name] shows as #N name
const mdHtml = s => esc(String(s ?? "").replace(/\[\[(?:[^\]|]+\|)?([^\]]+)\]\]/g, "$1"))
  .replace(/\[([^\]]+)\]\(([^)\s]+)\)/g, `<a class="external-link" href="$2" target="_blank" rel="noopener">$1</a>`)
  .replace(/\[#(\d+)\b\s*([^\]]*)\]/g, (m, n, t) => `#${n}${t ? " " + t.trim() : ""}`)
  .replace(/~~(.+?)~~/g, "<s>$1</s>").replace(/\*\*(.+?)\*\*/g, "$1").replace(/==(.+?)==/g, "$1");
const notYet = (name, cls = "", msg = "Not connected yet") => `<div class="ld-stat ${cls}"><h4>${name}</h4><div class="ld-sub">${esc(msg)}</div></div>`;

// ── Header ──
// Each block is wrapped in a cell; where it goes is set by grid-template-areas in the "Look" section at the top
const cell = (area, html) => `<div class="ld-cell ld-a-${area}">${html}</div>`;
let h = cell("top", `<div class="ld-top"><svg viewBox="0 0 7 10">${`<rect x="0" y="0" width="7" height="10" fill="#E6DECF"/>` + sprite(1, 1)}</svg>
  <span class="ld-px who">${esc(D.date)}</span>${DEMO ? `<span class="ld-px" style="font-size:14px;color:var(--gold)">Showing example data</span>` : ""}<span class="ld-px when">Updated ${esc(h12(D.updated))}</span></div>
  ${D.theme ? `<div class="ld-theme">${mdHtml(D.theme)}</div>` : ""}`);

// ── Weather ── current temperature, today's weather, umbrella or not, what to wear; if it can't be fetched it says so and the other cells still draw
const WX = D.wx;
h += cell("wx", `<div class="ld-win ld-wx${WX.lv === 2 ? " rain" : ""}"><div class="ld-tab ld-px">Weather • ${esc(WX_AT.name)}</div>
  ${WX.wait ? `<div class="ld-sub">Loading weather…</div>` : WX.err ? `<div class="ld-sub">Can't get the weather (${esc(WX.err)}), it'll try again in a few minutes</div>`
    : `<div class="wx-now"><span class="wx-t ld-px">${WX.temp}°</span><span class="wx-s">${esc(WX.nowS)}</span><span class="wx-d">${esc(WX.day)}</span></div>
  <div class="wx-tip">${esc(WX.rain)}</div><div class="wx-more">${WX.more.map(esc).join(" • ")}</div>
  ${WX.old ? `<div class="ld-sub">Offline, this forecast is from ${WX.old}</div>` : ""}`}</div>`);

// ── 1️⃣ 2️⃣ ── tapping "Done" writes back to that line in the schedule file (appending " | ✅ Done HH:MM"), and the same item in "To do" gets checked too
const quest = (q, key, cls, tab) => q ? `<div class="ld-win ld-quest ${cls}${q.done ? " done" : ""}" data-q="${key}">
  <div class="ld-tab ld-px">${tab}</div>
  <div class="nm">${mdHtml(q.name)}</div>
  ${q.first ? `<div class="first"><span class="ld-px k">First step</span><span>${mdHtml(q.first)}</span></div>` : ""}
  <div class="act"><span class="ld-btn ld-px">${q.done ? "✓ Done" : `${cur}Done`}</span></div></div>`
  : key === "main" ? `<div class="ld-win ${cls}"><div class="ld-tab ld-px">${tab}</div>
  <div class="ld-sub">${D.hasFile ? "Today's schedule file doesn't have a \"Top priority:\" line yet" : "No schedule file for today yet"}</div></div>` : "";
// When 1️⃣ or 2️⃣ is the current item, that card shrinks to one line (its first step moves into the Now cell) so the same thing isn't written twice
const questSlim = (q, key, cls, tab) => `<div class="ld-win ld-quest ld-slim ${cls}${q.done ? " done" : ""}" data-q="${key}">
  <div class="ld-tab ld-px">${tab}</div><span class="cm">Same as Now above</span><span class="ld-btn ld-px">${q.done ? "✓ Done" : `${cur}Done`}</span></div>`;

// ── Current item ── the first unchecked to-do in the current block, in the biggest text; checking it writes back to the schedule file and the screen moves to the next one
const ck = td => `<span class="ld-ck${td.done ? " on" : ""}" data-k="${td.id}"></span>`;
const nx = D.next, F = D.focus, FT = F && F.todo ? T.todos.find(x => x.id === F.todo) : null, MV = D.move;
const mvNext = MV && MV.sets ? MV.sets.find(s => !s.done) : null;
// Block titles that chain several steps with → are split into one step per line (the → is dropped)
const slotLines = s => String(s ?? "").split(/\s*→\s*/).filter(Boolean).map(x => `<span class="ln">${mdHtml(x)}</span>`).join("");
let nowBig, nowSteps = "", nowLeft = "";
if (F) {
  nowBig = FT ? `<span class="ld-tap" data-k="${FT.id}">${ck(FT)}<span>${mdHtml(tdText(FT.text))}</span></span>` : slotLines(F.slot);
  if (FT) nowSteps = slotLines(F.slot);
  nowLeft = FT ? (F.open > 1 ? `${F.open - 1} more in this block` : "Last one in this block") : (F.all ? "Everything in this block is checked off" : "");
} else {
  nowBig = `<span class="dim">${D.hasFile ? "Nothing scheduled right now" : "No schedule file for today yet"}</span>`;
}
// Focus timer: the countdown bar lives inside the current item
const PO = D.pomo, setName = s => `${esc(s.ex)} (${esc(s.m)} set ${s.n})`;
let pomo;
if (PO && PO.phase === "run") {
  const sec = Math.max(0, (PO.end - NOW) / 1000);
  pomo = `<div class="ld-pomo run"><div class="pb"><i style="--w:${(sec / (BREAK_MIN * 60) * 100).toFixed(1)}%;--sec:${sec.toFixed(0)}s"></i></div>
    <div class="pl"><span>Focus: <span class="ld-px">${PO.left}</span> min left, break at <span class="ld-px">${h12(hm(new Date(PO.end)))}</span></span><span class="ld-pbtn ld-px" data-pomo="stop">Stop</span></div></div>`;
} else if (PO && PO.phase === "ring") {
  pomo = `<div class="ld-pomo ring"><div class="pb"><i style="--w:100%"></i></div>
    <div class="pl"><span>Time's up, take a break: ${mvNext && MV.inWin ? "do the next set " + setName(mvNext) : "stand up and walk around"}</span><span class="ld-pbtn ld-px" data-pomo="skip">Skip</span></div></div>`;
} else {
  pomo = `<div class="ld-pomo${F && F.left < 60 ? " low" : ""}">${F ? `<div class="pb"><i style="--w:${(F.left / F.total * 100).toFixed(1)}%"></i></div>` : ""}
    <div class="pl"><span>${F ? `This block <span class="ld-px">${esc(t12(F.time))}</span>, <span class="nw"><span class="ld-px">${F.left}</span> min left</span>` : ""}</span><span class="ld-pbtn ld-px" data-pomo="start">${cur}Start ${BREAK_MIN} min</span></div></div>`;
}
// Small text: one line per step of the block, then a line "N more in this block". The block time and minutes left go in the sentence under the bar; only while the focus timer runs (that sentence becomes the focus countdown) do they go here
const pomoBusy = PO && (PO.phase === "run" || PO.phase === "ring");
const nowTail = [pomoBusy && F ? `This block <span class="ld-px">${esc(t12(F.time))}</span>, <span class="nw"><span class="ld-px">${F.left}</span> min left</span>` : "", nowLeft].filter(Boolean).join(" • ");
const nowMeta = nowSteps || nowTail ? `${nowSteps ? `<div class="steps">${nowSteps}</div>` : ""}${nowTail ? `<div class="tail">${nowTail}</div>` : ""}` : "";
const nowIs = q => !!(q && F && sameThing(q.name, FT ? FT.text : F.slot));
const QN = nowIs(D.main) ? [D.main, "1 Top priority"] : nowIs(D.side) ? [D.side, "2 Second priority"] : null;
h += cell("quest", `<div class="ld-pair">${QN && QN[0] === D.main ? questSlim(D.main, "main", "ld-main", "1 Top priority") : quest(D.main, "main", "ld-main", "1 Top priority")}${
  QN && QN[0] === D.side ? questSlim(D.side, "side", "ld-side", "2 Second priority") : quest(D.side, "side", "ld-side", "2 Second priority")}</div>`);

// ── Today's small stuff ── the checkboxes under "## 🧹 Today's small stuff" in the schedule file; checking writes back to that line (the same item in "To do" gets checked too); a due date after ⏰ is in small text; not drawn if the schedule file has no such section
const CH = D.chores;
const choreLine = c => {
  const t = String(c.text), al = t.indexOf("⏰"), what = al > 0 ? t.slice(0, al).trim() : t, due = al > 0 ? t.slice(al).trim() : "";
  return `<div class="ld-td" data-chore="${c.id}" title="${esc(mdPlain(t))}"><span class="ld-ck${c.done ? " on" : ""}"></span><span class="${c.done ? "done" : ""}">${mdHtml(what)}${due ? `<i class="ch-due">${esc(due)}</i>` : ""}</span></div>`;
};
if (CH) h += cell("chore", `<div class="ld-win ld-chore"><div class="ld-tab ld-px">Today's small stuff</div>${CH.length
  ? `<span class="ch-n ld-px">${CH.filter(c => c.done).length}/${CH.length}</span><div class="ch-list">${CH.map(choreLine).join("")}</div>`
  : `<div class="ch-none">Nothing on the small stuff list today</div>`}</div>`);
h += cell("now", `<div class="ld-win ld-nowbig"><div class="ld-tab ld-px">Now</div>
  <div class="task">${nowBig}</div>
  ${QN ? `<div class="qn"><span class="ld-px">${QN[1]}</span>${QN[0].first ? `  First step: ${mdHtml(QN[0].first)}` : ""}</div>` : ""}
  ${pomo}
  ${nowMeta ? `<div class="meta">${nowMeta}</div>` : ""}
  ${MV && MV.due && mvNext && !(PO && PO.phase === "ring") ? `<div class="mv">${D.rest && D.rest.phase === "ring" ? "Rest's over, next set" : "Take a break, do the next set"}: ${setName(mvNext)}</div>` : ""}
  ${nx ? `<div class="nx"><span class="ld-px">Next ${esc(t12(nx.time))}</span>${esc(nx.what)}${nx.main ? `, <span class="ld-px">${esc(h12(nx.main))}</span> starts 1️⃣` : ""}</div>` : ""}</div>`);

// ── Workout ── a big card for the next set, after checking it asks how many reps, cards for each round today; this week's log is folded away
// Checks go into Workout Checklist (key "Day | Body part | Set # | "), reps go into Rep Log
const CHECK = `<svg viewBox="0 0 9 7" shape-rendering="crispEdges"><path d="M8 0h1v1h-1zM7 1h1v1h-1zM8 1h1v1h-1zM6 2h1v1h-1zM7 2h1v1h-1zM0 3h1v1h-1zM5 3h1v1h-1zM6 3h1v1h-1zM0 4h1v1h-1zM1 4h1v1h-1zM4 4h1v1h-1zM5 4h1v1h-1zM1 5h1v1h-1zM2 5h1v1h-1zM3 5h1v1h-1zM4 5h1v1h-1zM2 6h1v1h-1zM3 6h1v1h-1z"/></svg>`;
const paint = m => `style="--cd:${MUSCLE_COLOR[m] || "#A79E8F"}"`;
const chip = m => `<i class="lm-sq"></i>${esc(m)}`;
const mdS = d => `${+d.slice(5, 7)}/${+d.slice(8, 10)}`;
const todayRep = s => MV.reps.find(x => x.date === MV.date && x.day === s.day && x.m === s.m && x.n === s.n) || null;
const lastRep = s => { const p = MV.reps.filter(x => x.ex === s.ex && x.date < MV.date); return p.find(x => x.n === s.n) || p[0] || null; };
// The set currently asking "how many reps": stored on the window so it survives a Dataview redraw (valid for two minutes)
const askNow = () => { const a = window.__lmAsk; return a && Date.now() - a.t < 120e3 ? a : null; };
function askPanel(s) {
  const a = askNow(), cr = todayRep(s), lr = lastRep(s);
  if (a.mid == null) a.mid = cr ? cr.r : lr ? lr.r : 10;
  const nums = [`<span class="step" data-step="-5">-5</span>`];
  for (let v = a.mid - 2; v <= a.mid + 2; v++) nums.push(`<span class="num${cr && cr.r === v ? " on" : ""}" data-rep="${v}">${v}</span>`);
  nums.push(`<span class="step" data-step="5">+5</span>`);
  return `<div class="lm-ask" ${paint(s.m)}><div class="q"><span class="nm">${esc(s.ex)}</span><span class="ld-px">How many reps?</span></div>
    <div class="hint">${[lr ? `Last time ${lr.r} (${mdS(lr.date)})` : "", cr ? `Logged ${cr.r} today` : ""].filter(Boolean).join(" • ") || "Tap a number to log it, or skip"}</div>
    <div class="nums">${nums.join("")}</div>
    <div class="foot"><span data-askx="1">Skip</span>${cr ? `<span data-repclr="1">Clear this entry</span>` : ""}</div></div>`;
}
// Skip: sets you are not doing today, stored on this device (not written to the checklist; the weekly count still treats them as not done); expires after today
const SKIP_KEY = "ld-skip-" + (app.appId || "") + "-" + ymd(NOW);
function skipped() { try { return JSON.parse(localStorage.getItem(SKIP_KEY) || "[]"); } catch (e) { return []; } }
function skipSet(k) { const a = skipped(); if (!a.includes(k)) a.push(k); try { localStorage.setItem(SKIP_KEY, JSON.stringify(a)); } catch (e) { } }
// Rest countdown: while counting it shows minutes and seconds left (the number updates every 0.25 s below); when time is up it turns gold and says "next set"
const mmss = s => `${Math.floor(s / 60)}:${pad(s % 60)}`;
function restHtml(R) {
  if (R.phase === "run") {
    const sec = Math.max(0, Math.ceil((R.end - NOW) / 1000));
    return `<div class="lm-timer run"><div class="tl"><span class="k ld-px">Rest between sets</span><span class="t">${mmss(sec)}</span><span class="x ld-px" data-mrest="stop">Skip</span></div>
      <div class="pb"><i style="--w:${(sec / REST_SEC * 100).toFixed(1)}%;--sec:${sec}s"></i></div></div>`;
  }
  return `<div class="lm-timer ring"><div class="tl"><span class="k ld-px">Time's up, next set</span><span class="x ld-px" data-mrest="stop">Close</span></div></div>`;
}
// Which day to show: switch with Mon to Sun below, stored on the window (survives a Dataview redraw), back to today once today is over
const viewDay = () => { const v = window.__lmDay; return v && v.date === MV.date ? v.d : MV.day; };
function moveHtml() {
  if (!MV || MV.none) return `<div class="ld-sub">${esc(MV ? MV.none : "")}</div>`;
  const SK = skipped(), VD = viewDay(), look = VD !== MV.day;
  const W = MV.week, sets = look ? W.filter(s => s.day === VD) : MV.sets;
  const nxt = look ? null : MV.sets.find(s => !s.done && !SK.includes(s.key));
  const vDone = sets.filter(s => s.done).length;
  let o = look ? `<div class="lm-other"><span>Looking at ${esc(VD)}'s plan, today is ${esc(MV.day)}</span><span class="ld-px" data-mday="${esc(MV.day)}">Back to today</span></div>` : "";
  if (!sets.length) o += `<div class="lm-head"><div class="lm-title">${esc(VD)}</div></div><div class="lm-rest ld-px">${look ? "No training this day" : "Rest day today"}</div>`;
  else {
    const muscles = [...new Set(sets.map(s => s.m))];
    o += `<div class="lm-head"><div><div class="lm-title">${esc(VD)} • Training</div><div class="lm-sub">${muscles.map(m => `<span class="lm-tag lm-p" ${paint(m)}>${chip(m)}</span>`).join("")}</div></div>
      <div class="lm-count"><span class="ld-px">${vDone}/${sets.length}</span><small>sets</small></div></div>
      <div class="lm-bar">${sets.map((s, i) => `<i class="${i < vDone ? "on" : ""}"></i>`).join("")}</div>`;
    const R = D.rest;
    if (!look && nxt && R) o += restHtml(R);
    else if (!look && nxt && MV.due) o += `<div class="lm-msg">${cur}Take a break, do this set</div>`;
    const a = look ? null : askNow(), as = a ? MV.sets.find(s => s.key === a.k && s.done) : null;
    if (as) o += askPanel(as);
    if (nxt) {
      const lr = lastRep(nxt);
      o += `<div class="lm-next" data-s="${nxt.id}" ${paint(nxt.m)}><div class="k ld-px">${R && R.phase === "run" ? "Rest's over, next set" : "Stand up, next set"}</div><div class="ex">${esc(nxt.ex)}</div>
        <div class="meta">${chip(nxt.m)} • Set ${nxt.n}</div>
        <div class="act">${lr ? `<span class="last">Last time <b>${lr.r}</b> reps (${mdS(lr.date)})</span>` : "<span></span>"}<span class="lm-acts"><span class="lm-skip ld-px" data-skip="${nxt.id}">Skip</span><span class="btn ld-px">${cur}Done</span></span></div></div>`;
    } else if (!look) o += `<div class="lm-rest ld-px">${MV.sets.some(s => !s.done) ? "You skipped the rest of the sets; tap a card below if you want to do one" : "All of today's sets are done"}</div>`;
    for (const n of [...new Set(sets.map(s => s.n))]) {
      o += `<div class="lm-round">Round ${n}</div><div class="lm-grid">` + sets.filter(s => s.n === n).map(s => {
        // Cards for other days are view-only, no checking
        if (look) return `<div class="lm-card lm-p look${s.done ? " done" : ""}" ${paint(s.m)}><div class="m">${chip(s.m)}</div><div class="e">${esc(s.ex)}</div><div class="ck">${s.done ? CHECK : ""}</div></div>`;
        const tr = s.done ? todayRep(s) : null;
        return `<div class="lm-card lm-p${s.done ? " done" : ""}${!s.done && SK.includes(s.key) ? " skip" : ""}${s === nxt ? " is-next" : ""}" data-s="${s.id}" ${paint(s.m)}><div class="m">${chip(s.m)}</div><div class="e">${esc(s.ex)}</div><div class="ck">${s.done ? CHECK : ""}</div>
          ${s.done ? `<span class="lm-rp${tr ? " has" : ""}" data-rp="${s.id}">${tr ? `${tr.r} reps` : "+ log"}</span>` : ""}</div>`;
      }).join("") + `</div>`;
    }
  }
  // Every day this week: always visible, tapping one switches the view above to that day
  o += `<div class="lm-days">` + ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"].map(d => {
    const a = W.filter(s => s.day === d), n = a.filter(s => s.done).length;
    return `<div class="lm-day${d === MV.day ? " today" : ""}${d === VD ? " sel" : ""}${a.length && n === a.length ? " full" : ""}" data-mday="${d}"><b>${d}</b>${a.length ? `${n}/${a.length}` : "Rest"}</div>`;
  }).join("") + `</div>`;
  if (MV.extra && MV.extra.length) o += `<div class="also">${MV.extra.map(mdHtml).join("<br>")}</div>`;
  // Folded away: this week by body part, recent reps for each exercise, past weeks
  const wDone = W.filter(s => s.done).length;
  let fold = `<div class="lm-sec">This week by body part</div><div class="lm-mus">` + [...new Set(W.map(s => s.m))].map(m => {
    const a = W.filter(s => s.m === m), d = a.filter(s => s.done).length;
    return `<div class="row lm-p" ${paint(m)}><span class="nm">${chip(m)}</span><span class="tr"><i style="width:${a.length ? d / a.length * 100 : 0}%"></i></span><span class="v">${d}/${a.length}</span></div>`;
  }).join("") + `</div>`;
  if (MV.reps.length) {
    const order = [...new Set(W.map(s => s.ex))], oi = e => { const i = order.indexOf(e); return i < 0 ? 999 : i; };
    fold += `<div class="lm-sec">Recent reps by exercise</div><div class="lm-log">` + [...new Set(MV.reps.map(x => x.ex))].sort((a, b) => oi(a) - oi(b)).map(ex => {
      const mine = MV.reps.filter(x => x.ex === ex), dates = [...new Set(mine.map(x => x.date))].slice(0, 4).reverse();
      const vals = dates.map((d, i) => { const v = mine.filter(x => x.date === d).sort((a, b) => a.n - b.n).map(x => x.r).join(" • "); return i === dates.length - 1 ? `${mdS(d)} <b>${v}</b>` : `${mdS(d)} ${v}`; }).join("  ");
      return `<div class="row lm-p" ${paint(mine[0].m)}><span class="nm">${chip(ex)}</span><span class="vals">${vals}</span></div>`;
    }).join("") + `</div>`;
  }
  o += `<details class="ld-fold" data-f="mweek"${ST.open.mweek ? " open" : ""}><summary>This week ${wDone}/${W.length} sets</summary><div class="in" style="padding-left:0">${fold}</div></details>`;
  return o;
}
h += cell("move", `<div class="ld-win ld-move${MV && MV.due ? " due" : ""}"><div class="ld-tab ld-px">Workout</div><div class="lm-in">${moveHtml()}</div></div>`);
// ── ⏳ Waiting on: the "Waiting" section of Ticket Board, title + that ticket's latest note; tap the number to open the ticket file ──
{ const W = D.wait;
  h += cell("wait", `<div class="ld-win ld-wait"><div class="ld-tab ld-px">⏳ Waiting on${W.list && W.list.length ? ` ${W.list.length}` : ""}</div>
    ${W.err ? `<div class="wt-none">${esc(W.err)}</div>` : !W.list.length ? `<div class="wt-none">Nothing waiting on anyone right now</div>`
      : W.list.map(x => `<div class="wt-r"><div class="ti">${mdHtml(x.title)} <span class="no"${x.file ? ` data-open="${esc(x.file)}" style="cursor:pointer"` : ""}>#${x.n}</span></div>${x.now ? `<div class="nw">${mdHtml(x.now)}</div>` : ""}</div>`).join("")}
    </div>`); }
// ── Unfinished tasks: unchecked items in today's "To do" (checking writes back to the schedule file); ones also in tomorrow's "To do" are listed as moved to tomorrow ──
{ const U = D.undone, byId = id => T.todos.find(x => x.id === id), tm = s => (mdPlain(s).match(/^(\d{1,2}:\d{2})/) || [])[1] || "";
  const open = U.filter(x => x.tmr == null), moved = U.filter(x => x.tmr != null);
  h += cell("undone", `<div class="ld-win ld-undone"><div class="ld-tab ld-px">Unfinished${U.length ? ` ${U.length}` : ""}</div>
    ${!D.hasFile ? `<div class="ud-none">No schedule file for today yet</div>` : !U.length ? `<div class="ud-none">Everything for today is checked off</div>` : ""}
    ${open.length ? `<div class="ud-h">Still open ${open.length}</div>` + open.map(x => { const td = byId(x.id), t = tm(td.text);
      return `<div class="ld-td" data-k="${td.id}" title="${esc(mdPlain(tdText(td.text)))}">${ck(td)}<span>${t ? `<i class="ud-t ld-px">${h12h(t)}</i>` : ""}${mdHtml(tdText(td.text))}</span></div>`; }).join("") : ""}
    ${moved.length ? `<div class="ud-h">Moved to tomorrow ${moved.length}</div>` + moved.map(x => { const td = byId(x.id);
      return `<div class="ud-m" title="${esc(mdPlain(tdText(td.text)))}"><span class="t ld-px">${x.tmr ? `Tomorrow<br>${h12h(x.tmr)}` : "Tomorrow"}</span><span class="x">${mdHtml(tdText(td.text))}</span></div>`; }).join("") : ""}</div>`); }

// ── What I ate today, shopping: in the left column of Today's numbers, under the food numbers ──
const cmd = (key, name, st, inner) => `<details class="ld-cmd" data-f="${key}"${ST.open[key] ? " open" : ""}>
  <summary>${cur}<span class="nm ld-px">${name}</span><span class="st">${st}</span></summary><div class="in">${inner}</div></details>`;
const r1 = v => Math.round(v * 10) / 10;
const shopList = a => a.length ? a.map(x => `<div class="ld-item">${esc(x)}</div>`).join("") : `<div class="ld-sub">Nothing to buy this time</div>`;
const ML = D.meals, ate = (ML || []).filter(x => !x.plan), left = (ML || []).length - ate.length;
const tot = (ML || []).reduce((a, x) => [a[0] + x.kcal, a[1] + x.p], [0, 0]);
const shopN = D.shop ? D.shop.fresh.length + D.shop.other.length : 0;
const eatMenu = `<div class="ld-eatmenu">
  ${!ML ? cmd("meals", "What I ate today", "Can't read Nutrition Targets", "")
    : cmd("meals", "What I ate today", ML.length ? `${ate.length} logged, ${left} more ${left === 1 ? "meal" : "meals"} planned` : "Nothing logged yet",
    ML.map(x => `<div class="ld-meal${x.plan ? " plan" : ""}"><span class="t ld-px">${h12h(x.t)}</span><span>${esc(x.what)}${x.plan ? " (planned)" : ""}</span>
      <span class="n"><span class="ld-px">${n0(Math.round(x.kcal))}</span> cal · <span class="ld-px">${r1(x.p)}</span> g</span></div>`).join("") +
    `<div class="ld-meal sum"><span></span><span>Total${left ? " (with planned)" : ""}</span><span class="n"><span class="ld-px">${n0(Math.round(tot[0]))}</span> cal · <span class="ld-px">${r1(tot[1])}</span> g</span></div>
     <div class="ld-goal">Goal ${n0(D.eat.kcal[1])} cal, protein ${D.eat.protein[1]} g</div>`)}
  ${!D.shop ? cmd("shop", "Shopping list", "Can't read the shopping list", "") : cmd("shop", "Shopping list", shopN ? `${shopN} ${shopN === 1 ? "item" : "items"}` : "Nothing to buy",
    `<div class="ld-bag"><div><h5>Fresh</h5>${shopList(D.shop.fresh)}</div>
     <div><h5>Frozen • Household</h5>${shopList(D.shop.other)}</div></div>`)}
</div>`;

// ── Today's numbers ──
const m = D.money, e = D.eat, b = D.body;
const f1 = v => String(Math.round(v * 10) / 10);
// Deficit and waist chart: at the bottom of "Today's numbers", full card width (drawn later in drawTrend)
const HIST = D.hist || [];
const trendCell = `<div class="ld-stat wide ld-tr"><h4>Deficit and waist</h4>${HIST.length ? `<div class="ld-tr-read ld-px"></div><div class="ld-tr-plot"></div>` : `<div class="ld-sub">No food logs found</div>`}</div>`;
// Food: small text on top "Ate X/goal", big text below "N left"; if over, "Over N" (calories red, protein green)
const eatLeft = (name, [ate, goal], unit, overCls) => { if (goal == null) return `<div class="ld-row">${name}<span class="hint">Ate ${n0(ate)}, no cap this week</span></div><div class="ld-left">Ate <b>${n0(ate)}</b>${unit}</div>`; const left = goal - ate;
  return `<div class="ld-row">${name}<span class="hint">Ate ${n0(ate)}/${n0(goal)}</span></div>
    <div class="ld-left${left < 0 ? " " + overCls : ""}">${left === 0 ? "Right at your goal" : `${left > 0 ? "" : "Over "}<b>${n0(Math.abs(left))}</b>${unit}${left > 0 ? " left" : ""}`}</div>`; };
h += cell("stats", `<div class="ld-win ld-stats"><div class="ld-tab ld-px">Today's numbers</div>
  <div class="ld-st-l">${!e ? notYet("Food", "", "Can't find \"about X cal a day\" or \"protein Y g a day\" in Nutrition Targets") : `<div class="ld-stat"><h4>Food</h4>
    ${eatLeft("Calories", e.kcal, " cal", "warn")}${e.kcal[1] == null ? "" : bar(e.kcal[0], e.kcal[1], e.kcal[0] > e.kcal[1] ? "warn" : "")}
    ${eatLeft("Protein", e.protein, " g protein", "ok")}${e.protein[1] == null ? "" : bar(e.protein[0], e.protein[1], e.protein[0] >= e.protein[1] ? "ok" : "")}
    <div class="ld-sub">Next meal ${esc(e.nextMeal)}</div></div>`}${eatMenu}</div>
  <div class="ld-st-r">${!b ? notYet("Body") : `<div class="ld-stat"><h4>Body${b.now.week ? ` <small>deficit week ${b.now.week}</small>` : ""}</h4>
    <div class="ld-row">Deficit<b>${b.now.avg != null ? n0(b.now.avg) : "—"}${b.now.tg != null ? `<small>/${n0(b.now.tg)}</small>` : ""}</b></div>${b.now.tg ? bar(Math.max(0, b.now.avg || 0), b.now.tg, b.now.avg != null && b.now.avg >= b.now.tg ? "ok" : "") : ""}
    <div class="ld-sub">${b.now.settled ? `Daily average this week, hit target ${b.now.hit}/${b.now.settled} days`
      : `No full day this week yet${b.prev ? ` | Last week${b.prev.week ? ` (week ${b.prev.week})` : ""} ${n0(b.prev.avg)}${b.prev.tg != null ? `/${n0(b.prev.tg)}` : ""}, hit ${b.prev.hit}/${b.prev.settled} days` : ""}`}</div>
    ${b.waist != null ? `<div class="ld-row">Waist<b>${b.waist}<small> in</small></b></div>
      <div class="ld-sub">${b.waistThis != null && b.waistLast != null
        ? (Math.abs(b.waistThis - b.waistLast) < 0.05 ? "Same weekly average as last week"
          : `Weekly average vs last week <span class="${b.waistThis < b.waistLast ? "ld-down" : "ld-up"}">${b.waistThis < b.waistLast ? "down" : "up"} ${f1(Math.abs(b.waistThis - b.waistLast))}</span>`)
        : b.waistThis != null ? `Weekly average ${f1(b.waistThis)}` : "Not measured this week"}</div>`
      : `<div class="ld-row">Waist<b>—</b></div><div class="ld-sub">Not measured in the last three weeks</div>`}</div>`}
  ${!m ? notYet("Spending", "wide") : m.none ? `<div class="ld-stat wide"><h4>Spending</h4><div class="ld-sub">${esc(m.none)}</div></div>`
    : `<div class="ld-stat wide"><h4><span style="flex:none">Spending</span> <small>${esc(m.note)}</small></h4>
    <div class="ld-row">Everyday this month<b>${usd(m.daily[0])}${m.daily[1] ? `<small>/${usd(m.daily[1])}</small>` : ""}</b></div>${m.daily[1] ? bar(m.daily[0], m.daily[1], m.daily[0] > m.daily[1] ? "warn" : "") : ""}
    <div class="ld-row">Big expenses this month<b>${usd(m.big)}</b></div>
    ${m.bigList.map(x => `<div class="ld-sub">${esc(x[0])}  ${esc(x[1])}  ${usd(x[2])}</div>`).join("")}
    ${m.cats.length || m.comment.length ? `<details class="ld-fold" data-f="cats"${ST.open.cats ? " open" : ""}><summary>Everyday categories and daily notes</summary><div class="in">
      ${m.cats.map(c => `<div class="ld-li"><span>${esc(c[0])}</span><span class="ld-px">${usd(c[1])}</span></div>`).join("")}
      ${m.comment.map(c => `<div class="ld-li"><span><span class="d ld-px">${esc(c[0])}</span>${esc(c[1])}</span></div>`).join("")}
    </div></details>` : ""}</div>`}</div>
  ${trendCell}</div>`);

// ── Today's schedule ── checkboxes from "To do" hang on the matching schedule item; checking writes back to the schedule file. Titles keep only the short title, details open on tap
const todoLine = td => `<div class="ld-td" data-k="${td.id}" title="${esc(mdPlain(tdText(td.text)))}">${ck(td)}${td.noTime ? `<i class="ld-notime ld-px">No time</i>` : ""}<span class="${td.done ? "done" : ""}">${mdHtml(tdText(td.text))}</span></div>`;
const planRow = p => {
  const one = p.todos.length === 1 && (p.only || p.todos[0].near || sameThing(p.text, p.todos[0].text)) ? p.todos[0] : null;
  const cls = p.now ? "now" : p.past ? "past" : "";
  const tt = splitTitle(p.text), more = [...tt.detail, ...p.sub];
  const what = p.only ? (one ? mdHtml(tdText(one.text)) : "") : mdHtml(tt.short);   // a checkbox-only block that also got unscheduled to-dos (two or more): the block has no name, the to-dos are listed one per line below
  const tcol = p.fuzzy ? esc(p.disp) : `${h12h(hm(p.s))}${p.e ? `<small>${h12h(hm(p.e))}</small>` : ""}`;
  const fk = "p" + p.disp;
  const det = more.length ? `<details class="ld-more" data-f="${esc(fk)}"${ST.open[fk] ? " open" : ""}><summary>… details</summary><div class="in">${more.map(s => `<small>${mdHtml(s)}</small>`).join("")}</div></details>` : "";
  return `<div class="ld-p ${cls}"><span class="mk">${p.now ? cur : ""}</span><span class="t ld-px">${tcol}</span>
    <span class="w">${one ? `<span class="ld-tap" data-k="${one.id}">${ck(one)}<span class="${one.done ? "done" : ""}">${what}</span></span>` : `<span>${what}</span>`}${p.now ? `<span class="tag ld-px">Now</span>` : ""}${det}${one ? "" : p.todos.map(todoLine).join("")}</span></div>`;
};
// The whole day in time order, nothing folded: past blocks are dimmed (.past); "Bring" goes at the very bottom
// On wide screens this cell is as tall as the middle and right columns; overflow scrolls inside .ld-plan-in, and on open it scrolls to the block before the current one
h += cell("plan", `<div class="ld-win ld-plan"><div class="ld-tab ld-px">Today's schedule</div><div class="ld-plan-in">
  ${!D.hasFile ? `<div class="ld-bring">No schedule file for today yet</div>`
    : D.plan.map(planRow).join("") + D.loose.map(todoLine).join("")}
  ${D.bring.length ? `<div class="ld-bring ld-bring-end">Bring <b>${D.bring.map(mdHtml).join(", ")}</b></div>` : ""}</div></div>`);

// ── Second screen: the next three weeks (one timeline card per week), this week's calendar (a week view drawn to time) ──
const weeksHtml = !D.weeks || D.weeks.none ? `<div class="ld-sub">${esc(D.weeks ? D.weeks.none : "Road Map isn't written yet")}</div>` : `<div class="ld-weeks">${D.weeks.map((w, i) => `<div class="ld-win ld-wk${i ? "" : " cur"}">
    <div class="ld-tab ld-px">${esc(w.name)}</div><div class="dt ld-px">${esc(w.dates)}</div>
    ${w.projects.length ? `<ol>${w.projects.map(p => `<li>${esc(p)}</li>`).join("")}</ol>` : `<div class="ld-sub">Not set yet</div>`}
    ${w.focus ? `<div class="fc">Focus: ${esc(w.focus)}</div>` : ""}</div>`).join("")}</div>`;
// Week view: seven columns Mon to Sun, 7 AM to midnight drawn to scale, Google's standard colors; today's column is lit with a line for now; past events fade
const C = D.cal, CAL_H0 = 7, CAL_PX = 32;
const legend = `<div class="ld-legend">${Object.entries({ work: "Work", body: "Workout & health", people: "People", errands: "Errands & travel", review: "Review" })
  .map(([k, v]) => `<span style="--c:${CAL_COLOR[k]}">${v}</span>`).join("")}</div>`;
let calHtml;
if (C.none) calHtml = `<div class="ld-sub">${esc(C.none)}</div>`;
else {
  // Draw to time first (CAL_PX per hour); after insertion layCal measures how tall each event's text needs to be and stretches that time span in all seven columns; events at the same time sit side by side
  const y = mins => (Math.max(mins, CAL_H0 * 60) - CAL_H0 * 60) / 60 * CAL_PX;
  const nowM = NOW.getHours() * 60 + NOW.getMinutes();
  const hours = Array.from({ length: 24 - CAL_H0 }, (_, i) => CAL_H0 + i);
  const lanes = evs => {   // Overlapping events go into lanes: lane is which lane, of is how many lanes this cluster has
    const L = evs.map(x => ({ x, s: Math.max(x.s, CAL_H0 * 60), e: Math.max(x.e, x.s + 15) })).sort((a, b) => a.s - b.s || b.e - a.e);
    let grp = [], end = -1, ends = [];
    const flush = () => { for (const g of grp) g.of = ends.length; grp = []; ends = []; };
    for (const r of L) {
      if (r.s >= end) flush();
      let k = ends.findIndex(e => e <= r.s); if (k < 0) k = ends.length;
      ends[k] = r.e; r.lane = k; grp.push(r); end = Math.max(end, r.e);
    }
    flush();
    return L;
  };
  calHtml = `<div class="ld-wcal">
    <div class="hd"><span></span>${C.days.map(d => `<span class="${d.today ? "today" : ""}">${esc(d.label)}</span>`).join("")}</div>
    ${C.days.some(d => d.ev.some(x => x.s == null)) ? `<div class="ad"><span class="t">All day</span>${C.days.map(d => `<span>${d.ev.filter(x => x.s == null).map(x => `<i style="--c:${CAL_COLOR[x.cat] || "#7A7266"}">${esc(x.title)}</i>`).join("")}</span>`).join("")}</div>` : ""}
    <div class="bd" style="height:${(24 - CAL_H0) * CAL_PX}px">${hours.map(h => `<i class="hl" data-cm="${h * 60}" style="top:${(h - CAL_H0) * CAL_PX}px"></i>`).join("")}<div class="gut">${hours.map(h => `<span data-cm="${h * 60}" style="top:${(h - CAL_H0) * CAL_PX}px">${hr12(h)}</span>`).join("")}</div>
    ${C.days.map(d => `<div class="col${d.today ? " today" : ""}">${lanes(d.ev.filter(x => x.s != null && x.e > CAL_H0 * 60)).map(({ x, s, e, lane, of }) => {
      const top = y(s), hgt = Math.max(16, y(e) - top - 2), side = of > 1 ? `left:calc(${lane}*100%/${of} + 2px);right:auto;width:calc(100%/${of} - 6px);` : "";
      return `<div class="ev${x.past ? " gone" : ""}" data-cs="${s}" data-ce="${e}" style="top:${top}px;height:${hgt}px;${side}--c:${CAL_COLOR[x.cat] || "#7A7266"}" title="${esc(t12(x.time) + " " + x.title)}"><b class="ld-px">${esc(h12(x.time.slice(0, 5)))}</b> ${esc(x.title)}</div>`;
    }).join("")}${d.today && nowM >= CAL_H0 * 60 ? `<i class="nowline" data-cm="${nowM}" style="top:${y(nowM)}px"><svg class="me" viewBox="0 0 7 10" shape-rendering="crispEdges">${sprite(0, 0)}</svg></i>` : ""}</div>`).join("")}</div>
    ${legend}</div>`;
}
// Stretching the week view: the time axis is cut at every hour and every event start and end; each piece first gets "CAL_PX per hour" of height;
// each event measures the height its text needs (wrapping included); pieces that fall short grow in proportion to their length; all seven columns share one time axis, so no event covers the next
function layCal(wc, force) {
  const evs = [...wc.querySelectorAll(".bd .ev")], bd = wc.querySelector(".bd");
  if (!bd || !bd.clientWidth || (!force && bd.clientWidth === +wc.dataset.w)) return;
  wc.dataset.w = bd.clientWidth;
  const hours = Array.from({ length: 24 - CAL_H0 }, (_, i) => CAL_H0 + i);
  const need = evs.map(el => { el.style.height = "auto"; return el.offsetHeight + 2; });
  const cuts = [...new Set([CAL_H0 * 60, 24 * 60, ...hours.map(h => h * 60), ...evs.flatMap(el => [+el.dataset.cs, Math.min(24 * 60, +el.dataset.ce)])])].sort((a, b) => a - b);
  const seg = cuts.slice(1).map((m, k) => ({ a: cuts[k], b: m, h: (m - cuts[k]) / 60 * CAL_PX }));
  const span = el => seg.filter(g => g.a >= +el.dataset.cs && g.b <= Math.min(24 * 60, +el.dataset.ce));
  const order = evs.map((el, k) => k).sort((p, q) => (evs[p].dataset.ce - evs[p].dataset.cs) - (evs[q].dataset.ce - evs[q].dataset.cs));
  for (let pass = 0; pass < 2; pass++) for (const k of order) {
    const sg = span(evs[k]), have = sg.reduce((a, g) => a + g.h, 0), mins = sg.reduce((a, g) => a + g.b - g.a, 0);
    if (have < need[k] && mins) for (const g of sg) g.h += (need[k] - have) * (g.b - g.a) / mins;
  }
  let acc = 0; for (const g of seg) { g.y = acc; acc += g.h; }
  const Y = m => { const g = seg.find(g => m >= g.a && m <= g.b) || seg[seg.length - 1]; return Math.round(g.y + (Math.min(m, g.b) - g.a) / (g.b - g.a) * g.h); };
  evs.forEach(el => { const t = Y(+el.dataset.cs); el.style.top = t + "px"; el.style.height = (Y(Math.min(24 * 60, +el.dataset.ce)) - t - 2) + "px"; });
  wc.querySelectorAll(".bd [data-cm]").forEach(el => { el.style.top = Y(+el.dataset.cm) + "px"; });
  bd.style.height = Math.ceil(acc) + "px";
}
const cToday = C && C.days ? C.days.find(d => d.today) : null, nowMin = NOW.getHours() * 60 + NOW.getMinutes();
const cNext = cToday ? cToday.ev.find(x => x.s != null && x.s > nowMin) : null;
const calSec = `<div class="ld-calsec"><div class="ld-sec ld-px">Next three weeks</div>${weeksHtml}
  <div class="ld-sec ld-px">This week's calendar${cToday ? `<small>Today ${cToday.ev.length} ${cToday.ev.length === 1 ? "event" : "events"}${cNext ? `, next at ${esc(h12(cNext.time.slice(0, 5)))}` : ""}</small>` : ""}</div>${calHtml}</div>`;

// ── Deficit and waist chart (drawn inside the Today's numbers cell) ──
// Big chart: waist line on top (in), deficit bars below (cal); both share the date axis, each labels its unit on the left.
// Drawn after measuring the width: if each day gets less than 4 px, draw weekly averages instead
function trendSeries(week) {
  if (!week) return HIST.map(x => ({ ...x, lab: md(x.d) }));
  const g = new Map();
  for (const x of HIST) { const k = +monday(x.d); if (!g.has(k)) g.set(k, []); g.get(k).push(x); }
  const avg = a => a.length ? a.reduce((s, v) => s + v, 0) / a.length : null;
  return [...g].map(([k, a]) => { const dv = avg(a.filter(x => x.def != null).map(x => x.def)), wv = avg(a.filter(x => x.w != null).map(x => x.w));
    return { d: new Date(k), def: dv == null ? null : Math.round(dv), w: wv == null ? null : r1(wv), lab: `Week of ${md(new Date(k))}` }; });
}
function drawTrend(box) {
  const plot = box.querySelector(".ld-tr-plot"), read = box.querySelector(".ld-tr-read"), W = Math.floor(plot.clientWidth);
  if (!W || W === +plot.dataset.w) return;
  plot.dataset.w = W;
  const L = 50, R = 12, PW = W - L - R, week = PW / HIST.length < 4, S = trendSeries(week), slot = PW / S.length;
  const H = 262, wT = 28, wB = 108, bT = 150, bB = 234, xY = 254;
  const X = i => L + slot * i, CX = i => X(i) + slot / 2, f = v => v.toFixed(1);
  let s = "";
  // Dates: a dashed line on every Monday with its date (skip some if crowded); with weekly averages, label the first week of each month
  let lastLab = -99;
  S.forEach((x, i) => {
    const mark = week ? (i === 0 || x.d.getMonth() !== S[i - 1].d.getMonth()) : x.d.getDay() === 1;
    if (!mark) return;
    s += `<line class="mon" x1="${f(X(i))}" x2="${f(X(i))}" y1="${wT - 6}" y2="${bB}"/>`;
    if (X(i) - lastLab >= 40) { s += `<text x="${f(X(i))}" y="${xY}" text-anchor="middle">${week ? x.d.toLocaleString("en-US", { month: "short" }) : md(x.d)}</text>`; lastLab = X(i); }
  });
  // Waist
  const wv = S.map((x, i) => [i, x.w]).filter(x => x[1] != null);
  s += `<rect class="sw" x="${L}" y="${wT - 21}" width="12" height="3"/><text class="bl" x="${L + 18}" y="${wT - 15}">Waist in</text>`;
  if (wv.length) {
    const vs = wv.map(x => x[1]), lo = Math.floor(Math.min(...vs) - 0.5), hi = Math.max(Math.ceil(Math.max(...vs) + 0.5), lo + 2);
    const Y = v => wT + (hi - v) / (hi - lo) * (wB - wT), st = hi - lo <= 6 ? 1 : 2;
    for (let v = Math.ceil(lo / st) * st; v <= hi; v += st) s += `<line class="grid" x1="${L}" x2="${W - R}" y1="${f(Y(v))}" y2="${f(Y(v))}"/><text x="${L - 8}" y="${f(Y(v) + 4)}" text-anchor="end">${v}</text>`;
    s += `<polyline points="${wv.map(([i, v]) => `${f(CX(i))},${f(Y(v))}`).join(" ")}"/>`;
    const ds = Math.min(6, Math.max(3, Math.floor(slot)));
    s += wv.map(([i, v]) => `<rect class="dot" x="${f(CX(i) - ds / 2)}" y="${f(Y(v) - ds / 2)}" width="${ds}" height="${ds}"/>`).join("");
    const mn = Math.min(...vs), first = wv[0], last = wv[wv.length - 1], low = wv[vs.lastIndexOf(mn)];
    // The lowest reading is labeled below its dot so it doesn't collide with the latest; if the reading before the latest is higher (line coming down), the latest is labeled below too, off the line
    const prevW = wv.length > 1 ? wv[wv.length - 2][1] : null;
    const below = (cls, i, v) => (cls === "lo" && CX(i) > L + 110) || (cls === "last" && prevW != null && prevW > v);
    const lab = ([i, v], cls) => `<text class="wl ${cls}" x="${f(CX(i))}" y="${f(below(cls, i, v) ? Y(v) + 19 : Y(v) - 9)}" text-anchor="${CX(i) - L < 30 ? "start" : W - R - CX(i) < 30 ? "end" : "middle"}">${v}</text>`;
    s += lab(first, "") + (low !== first && low !== last ? lab(low, "lo") : "") + (last !== first ? lab(last, "last") : "");
  }
  // Deficit
  const dv = S.map((x, i) => [i, x.def]).filter(x => x[1] != null);
  s += `<rect class="sw pos" x="${L}" y="${bT - 24}" width="8" height="8"/><text class="bl" x="${L + 14}" y="${bT - 16}">Deficit cal</text>`;
  if (dv.length) {
    const vs = dv.map(x => x[1]), top = Math.max(500, Math.ceil(Math.max(0, ...vs) / 500) * 500), bot = Math.min(0, Math.floor(Math.min(0, ...vs) / 500) * 500);
    const Y = v => bT + (top - v) / (top - bot) * (bB - bT), st = (top - bot) / 500 > 4 ? 1000 : 500;
    for (let v = bot; v <= top; v += st) s += `<line class="${v === 0 ? "zero" : "grid"}" x1="${L}" x2="${W - R}" y1="${f(Y(v))}" y2="${f(Y(v))}"/><text x="${L - 8}" y="${f(Y(v) + 4)}" text-anchor="end">${n0(v)}</text>`;
    if (bot === 0) s += `<line class="zero" x1="${L}" x2="${W - R}" y1="${f(Y(0))}" y2="${f(Y(0))}"/>`;
    const bw = Math.max(1, Math.floor(slot * 0.7));
    s += dv.map(([i, v]) => { const y0 = Y(0), y1 = Y(v), hh = Math.max(1, Math.abs(y1 - y0));
      return `<rect class="${v < 0 ? "neg" : "pos"}" x="${Math.round(CX(i) - bw / 2)}" y="${Math.round(v < 0 ? y0 : y0 - hh)}" width="${bw}" height="${Math.round(hh)}"/>`; }).join("");
  }
  s += `<rect class="hl" x="0" y="${wT - 6}" width="0" height="${bB - wT + 6}"/><rect class="hit" x="${L}" y="0" width="${PW}" height="${H}"/>`;
  plot.innerHTML = `<svg viewBox="0 0 ${W} ${H}" width="${W}" height="${H}" shape-rendering="crispEdges" role="img" aria-label="Deficit and waist, ${esc(S[0].lab)} to ${esc(S[S.length - 1].lab)}">${s}</svg>`;
  // Pointing at a day writes that day's numbers in the line above; with nothing pointed at, it shows the latest
  const say = i => { const x = S[i]; read.innerHTML = `${week ? "<small>Weekly average</small> " : ""}${esc(x.lab)}  Deficit <b>${x.def == null ? "—" : n0(x.def)}</b> cal  Waist <b>${x.w == null ? "—" : x.w}</b> in`; };
  const hl = plot.querySelector(".hl"), latest = Math.max(0, ...S.map((x, i) => x.def != null || x.w != null ? i : -1));
  const pick = e => { const r = plot.getBoundingClientRect(), i = Math.max(0, Math.min(S.length - 1, Math.floor((e.clientX - r.left - L) / slot)));
    say(i); hl.setAttribute("x", f(X(i))); hl.setAttribute("width", f(slot)); };
  const svg = plot.querySelector("svg");
  svg.addEventListener("pointermove", pick); svg.addEventListener("pointerdown", pick);
  svg.addEventListener("pointerleave", () => { say(latest); hl.setAttribute("width", "0"); });
  say(latest);
}
// ── Today's log: laid out, not folded, newest on top, time on the left; for the rest, "N more" opens the log file ──
{ const DY = D.diary, more = DY.all - DY.rows.length;
  h += cell("diary", `<div class="ld-win ld-diary"><div class="ld-tab ld-px">Today's log</div>
    ${DY.rows.length ? `<div class="dy-list">${DY.rows.map(r => `<div class="dy-r"><span class="t ld-px">${h12h(r.t)}</span><span class="x">${esc(r.text)}</span></div>`).join("")}</div>`
      : `<div class="dy-none">Nothing written today yet</div>`}
    ${DY.has ? `<div class="dy-foot" data-open="${esc(DY.path)}">${cur}${more > 0 ? `${more} more, open the log` : "Open the log"}</div>` : ""}</div>`); }

const box = document.createElement("div");
box.innerHTML = `<div class="ld-dash">${h}</div>${calSec}`;
root.appendChild(box);
// Wide screens: the middle column (Today's numbers) and right column (weather, workout) each stack downward without lining up with the neighbor or leaving gaps, and the last card stretches to match the longest column; on narrow screens .ld-col is display:contents and everything stays in one column
{ const dash = box.querySelector(".ld-dash");
  const wrap = (cls, names) => { const w = document.createElement("div"); w.className = "ld-col " + cls;
    names.forEach(n => { const c = dash.querySelector(":scope > .ld-a-" + n); if (c) w.appendChild(c); }); dash.appendChild(w); };
  wrap("ld-a-mid", ["stats"]); wrap("ld-a-side", ["wx", "move", "wait", "undone"]); }
const trBox = box.querySelector(".ld-tr");
if (trBox && HIST.length) { drawTrend(trBox); new ResizeObserver(() => drawTrend(trBox)).observe(trBox); }
// The schedule cell scrolls inside itself: if scrolled by hand in the last 10 minutes, it stays put after a redraw; otherwise it scrolls to the block before the current one (or the first block not yet past, if none is current)
// It scrolls the moment it is inserted (not on the next frame), so the once-a-minute redraw doesn't jump; it only scrolls down again when "now" moves to the next block
{ const pin = box.querySelector(".ld-plan-in");
  if (pin) {
    const toNow = () => {
      if (pin.scrollHeight <= pin.clientHeight + 1) return;
      let y;
      if (ST.planAt && Date.now() - ST.planAt < 10 * 60e3) y = ST.planY || 0;
      else {
        const rows = [...pin.querySelectorAll(":scope > .ld-p")], i = rows.findIndex(r => r.classList.contains("now") || !r.classList.contains("past"));
        y = i < 0 ? pin.scrollHeight : rows[Math.max(0, i - 1)].getBoundingClientRect().top - pin.getBoundingClientRect().top + pin.scrollTop;
      }
      if (Math.abs(pin.scrollTop - y) > 1) pin.scrollTop = y;
      ST.planY = pin.scrollTop;
    };
    // Only record scrolls made by a person (within 1.5 s of a wheel, touch or scrollbar drag); the reset to 0 when the node is put back and late scrolls from replaced cells don't count
    let touchAt = 0;
    const mine = () => { touchAt = Date.now(); };
    ["wheel", "touchstart", "touchmove", "pointerdown"].forEach(ev => pin.addEventListener(ev, mine, { passive: true }));
    pin.addEventListener("scroll", () => { if (pin.isConnected && Date.now() - touchAt < 1500) { ST.planAt = Date.now(); ST.planY = pin.scrollTop; } }, { passive: true });
    toNow();
    requestAnimationFrame(toNow);   // After fonts and charts render, heights can shift a few px; check again on the next frame (does nothing if the position is the same)
  } }
const wcal = box.querySelector(".ld-wcal");
// Text height in a cell differs before and after the pixel font loads: lay out again once it has loaded
if (wcal) { layCal(wcal); new ResizeObserver(() => layCal(wcal)).observe(wcal); document.fonts?.ready.then(() => layCal(wcal, true)); }

// ── Interaction: checking writes back to that day's schedule file ──
// How lines are matched: the whole line must be identical (if several lines are the same, by which one it is). If nothing matches (the file was just edited), nothing is written and a notice pops up
const TODO = Object.fromEntries(T.todos.map(x => [x.id, x]));
const setBox = (l, on) => l.replace(/\[[ xX]\]/, on ? "[x]" : "[ ]");
function findLine(ls, raw, nth, from = 0) { let c = 0; for (let i = from; i < ls.length; i++) if (ls[i] === raw && c++ === nth) return i; return -1; }
async function writeBack(changes) {
  const f = app.vault.getAbstractFileByPath(SCHED(at(NOW, 0, 0)));
  if (!f) { new Notice("Can't find today's schedule file, nothing was saved"); return false; }
  let ok = false;
  await app.vault.process(f, data => {
    const ls = data.split("\n");
    const todoAt = Math.max(0, ls.findIndex(l => /^## .*To do/i.test(l)));
    // Today's small stuff: only search inside that section (up to the next # or ## heading); the same line outside it doesn't count
    const choreAt = ls.findIndex(l => /^## .*Today['’]s small stuff/i.test(l));
    const choreEnd = choreAt < 0 ? -1 : (i => i < 0 ? ls.length : i)(ls.findIndex((l, i) => i > choreAt && /^#{1,2} /.test(l)));
    const idx = changes.map(c => {
      if (!c.chore) return findLine(ls, c.raw, c.nth, c.todo ? todoAt : 0);
      const i = choreAt < 0 ? -1 : findLine(ls, c.raw, c.nth, choreAt + 1);
      return i < choreEnd ? i : -1;
    });
    if (idx.some(i => i < 0)) return data;
    changes.forEach((c, k) => { ls[idx[k]] = c.fn(ls[idx[k]]); });
    ok = true;
    return ls.join("\n");
  });
  if (!ok) new Notice("The schedule file was just changed, so that tap wasn't saved; wait for the redraw and tap again");
  return ok;
}
const pairFn = on => l => {
  if (on) return l.replace(/\s+$/, "") + ` | ✅ Done ${hm(new Date())}`;
  const [hd, ...rest] = l.split(" | ");
  return [hd.replace(/\s*✅\s*/g, ""), ...rest.filter(x => !(x.includes("✅") || /^Done\b/i.test(x.trim())))].join(" | ");
};
// Workout checks: edit that line in Workout Checklist, matched with the same key as the workout page ("Day | Body part | Set # | ").
// If "this week" is still last week (nobody has opened the workout page today), switch weeks the way the workout page does first: last week's results go into "Weekly log", every line goes back to [ ]
async function moveTick(s, on) {
  const f = app.vault.getAbstractFileByPath(MOVE_FILE);
  if (!f) { new Notice("Can't find Workout Checklist, nothing was saved"); return false; }
  const thisWk = ymd(monday(TODAY0)), key = `${s.day} | ${s.m} | ${s.n} | `;
  let ok = false;
  await app.vault.process(f, t => {
    const wk = (t.match(/^this week: *(.+)$/m) || [])[1];
    if (wk !== thisWk) {
      if (t.search(/^## This week['’]s sets/m) < 0 || t.indexOf("## Weekly log") < 0) return t;
      const old = t.split("\n").map(l => l.match(SET_LINE)).filter(Boolean);
      const sum = [...new Set(old.map(x => x[3]))].map(m => { const a = old.filter(x => x[3] === m); return `${m} ${a.filter(x => x[1] === "x").length}/${a.length}`; }).join(", ");
      t = t.replace(/^this week: *.*$/m, `this week: ${thisWk}`);
      let rec = t.slice(t.indexOf("## Weekly log"));
      if (wk && old.length) rec = rec.replace("## Weekly log\n\n", `## Weekly log\n\n- Week of ${wk}: ${sum}\n`);
      t = t.slice(0, t.search(/^## This week['’]s sets/m)) + "## This week's sets (the dashboard reads and writes this; no need to edit by hand)\n\n" +
        old.map(x => `- [ ] ${x[2]} | ${x[3]} | ${x[4]} | ${x[5]}`).join("\n") + "\n\n" + rec;
    }
    let hit = 0;
    const out = t.split("\n").map(l => SET_LINE.test(l) && l.includes(key) ? (hit++, on ? l.replace("- [ ]", "- [x]") : l.replace("- [x]", "- [ ]")) : l);
    if (!hit) return t;
    ok = true;
    return out.join("\n");
  });
  if (!ok) new Notice("Can't find this set in Workout Checklist, nothing was saved");
  return ok;
}

// Write reps to Rep Log the same way the workout page does: one line per set per day, new lines go right under "## Reps"; if r is null, delete today's reps for this set
async function saveRep(s, r) {
  if (window.__ldRead) { new Notice("Test mode reads files from elsewhere, reps not saved"); return; }
  const key = `- ${MV.date} | ${s.day} | ${s.m} | ${s.n} | `;
  MV.reps = MV.reps.filter(x => !(x.date === MV.date && x.day === s.day && x.m === s.m && x.n === s.n));
  if (r !== null) MV.reps.unshift({ date: MV.date, day: s.day, m: s.m, n: s.n, ex: s.ex, r });
  refreshMove();
  let f = app.vault.getAbstractFileByPath(REPS_FILE);
  if (!f && r !== null) f = await app.vault.create(REPS_FILE, REPS_HEAD);
  if (!f) return;
  await app.vault.process(f, t => {
    const lines = t.split("\n").filter(l => !l.startsWith(key));
    if (r !== null) {
      let i = lines.findIndex(l => l.startsWith("## Reps"));
      if (i < 0) { lines.push("", "## Reps", ""); i = lines.length - 2; }
      let j = i + 1; while (j < lines.length && lines[j].trim() === "") j++;
      const row = `${key}${s.ex} | ${r}`;
      if (j === lines.length) { lines.splice(i + 1); lines.push("", row); }
      else { if (j === i + 1) lines.splice(j++, 0, ""); lines.splice(j, 0, row); }
    }
    return lines.join("\n");
  });
}
function refreshMove() {
  const w = box.querySelector(".ld-move");
  if (!w) return;
  w.classList.toggle("due", !!MV.due);
  w.querySelector(".lm-in").innerHTML = moveHtml();
}
// Start the rest between sets: only if today still has sets left
function restStart() {
  const SK = skipped();
  if (!MV.sets.some(x => !x.done && !SK.includes(x.key))) return;
  restStore.set(JSON.stringify({ start: liveNow() }));
  if (typeof comp.render === "function") comp.render();
}
const pomoAct = act => {
  pomoStore.set(act === "start" ? JSON.stringify({ start: +NOW }) : null);
  if (typeof comp.render === "function") comp.render();
};

box.addEventListener("click", async ev => {
  if (ev.target.closest("a")) return;
  const op = ev.target.closest("[data-open]");
  if (op) { app.workspace.openLinkText(op.dataset.open, "", "tab"); return; }
  const po = ev.target.closest("[data-pomo]");
  if (po) { pomoAct(po.dataset.pomo); return; }
  // Workout: the "how many reps" panel
  const byId = id => MV.week.find(x => x.id === id);
  const askSet = () => { const a = askNow(); return a ? MV.sets.find(s => s.key === a.k) : null; };
  const rv = ev.target.closest("[data-rep]"), sp = ev.target.closest("[data-step]");
  // Reps logged (or Skip tapped): this set is done; if there is another set, the rest countdown starts on its own
  if (rv || ev.target.closest("[data-repclr]")) { const s = askSet(); window.__lmAsk = null; if (s) await saveRep(s, rv ? +rv.dataset.rep : null); else refreshMove(); if (rv && s) restStart(); return; }
  if (sp) { const a = askNow(); if (a) { a.mid = Math.max(3, a.mid + +sp.dataset.step); a.t = Date.now(); } refreshMove(); return; }
  if (ev.target.closest("[data-askx]")) { const s = askSet(); window.__lmAsk = null; refreshMove(); if (s) restStart(); return; }
  const rs = ev.target.closest("[data-mrest]");
  if (rs) { restStore.set(null); if (typeof comp.render === "function") comp.render(); return; }
  const md = ev.target.closest("[data-mday]");
  if (md && MV && MV.week) { window.__lmDay = { d: md.dataset.mday, date: MV.date }; refreshMove(); return; }
  const rp = ev.target.closest("[data-rp]");
  if (rp) { window.__lmAsk = { k: byId(rp.dataset.rp).key, mid: null, t: Date.now() }; refreshMove(); return; }
  // Workout: tap a card to check it; checking asks for reps and clears the focus timer (the break is done); unchecking also deletes today's reps for it
  const sk = ev.target.closest("[data-skip]");
  if (sk && MV && MV.sets) { skipSet(byId(sk.dataset.skip).key); refreshMove(); return; }
  const se = ev.target.closest("[data-s]");
  if (se && MV && MV.sets) {
    const s = byId(se.dataset.s), on = !s.done;
    if (!(await moveTick(s, on))) return;
    s.done = on;
    MV.done = MV.sets.filter(x => x.done).length;
    if (on) {
      window.__lmAsk = { k: s.key, mid: null, t: Date.now() };
      MV.due = false;
      if (D.rest) { restStore.set(null); D.rest = null; }   // starting the next set, so clear the rest countdown
      if (D.pomo && D.pomo.phase === "ring") pomoStore.set(null);   // the break after the focus timer rang is done; if the timer is still running, leave it alone
    } else {
      const a = askNow(); if (a && a.k === s.key) window.__lmAsk = null;
      if (todayRep(s)) await saveRep(s, null);
    }
    refreshMove();
    return;
  }
  // Today's small stuff: check that line, and the same item in "To do" gets checked too
  const chr = ev.target.closest("[data-chore]");
  if (chr && D.chores) {
    const c = D.chores.find(x => x.id === chr.dataset.chore);
    if (!c) return;
    const cb = chr.querySelector(".ld-ck"), on = !cb.classList.contains("on");
    const ok = await writeBack([{ raw: c.raw, nth: c.nth, chore: true, fn: l => setBox(l, on) },
      ...c.todos.map(td => ({ raw: td.raw, nth: td.nth, todo: true, fn: l => setBox(l, on) }))]);
    if (!ok) return;
    cb.classList.toggle("on", on);
    cb.nextElementSibling?.classList.toggle("done", on);
    const w = chr.closest(".ld-chore"), cn = w && w.querySelector(".ch-n");
    if (cn) cn.textContent = `${w.querySelectorAll(".ch-list .ld-ck.on").length}/${D.chores.length}`;
    return;
  }
  const q = ev.target.closest(".ld-quest");
  const k = ev.target.closest("[data-k]");
  if (q) {
    const p = q.dataset.q === "main" ? D.main : D.side, on = !q.classList.contains("done");
    const ok = await writeBack([{ raw: p.raw, nth: p.nth, fn: pairFn(on) },
      ...p.todos.map(td => ({ raw: td.raw, nth: td.nth, todo: true, fn: l => setBox(l, on) }))]);
    if (!ok) return;
    q.classList.toggle("done", on);
    q.querySelector(".ld-btn").innerHTML = on ? "✓ Done" : `${cur}Done`;
  } else if (k && TODO[k.dataset.k]) {
    const td = TODO[k.dataset.k], c = k.querySelector(".ld-ck") || k, on = !c.classList.contains("on");
    const ok = await writeBack([{ raw: td.raw, nth: td.nth, todo: true, fn: l => setBox(l, on) }]);
    if (!ok) return;
    c.classList.toggle("on", on);
    c.nextElementSibling?.classList.toggle("done", on);
  }
});
// Fold state is kept in ST (toggle doesn't bubble, so catch it in capture; this also covers a redrawn workout cell)
box.addEventListener("toggle", ev => { const d = ev.target; if (d.matches && d.matches("details[data-f]")) ST.open[d.dataset.f] = d.open; }, true);
// When the focus timer rings, redraw right away instead of waiting for the next minute
if (comp.__ldPomoT) clearTimeout(comp.__ldPomoT);
if (D.pomo && D.pomo.phase === "run" && typeof comp.render === "function") comp.__ldPomoT = setTimeout(() => { if (root.isConnected) comp.render(); }, D.pomo.end - NOW + 500);
// Rest between sets: the number counts down every 0.25 s on its own; at 0 it redraws once into "next set" and pops a small notice inside Obsidian
if (comp.__lmRestI) clearInterval(comp.__lmRestI);
if (comp.__lmRestT) clearTimeout(comp.__lmRestT);
if (D.rest && D.rest.phase === "run") {
  const end = D.rest.end;
  comp.__lmRestI = setInterval(() => {
    if (!root.isConnected) return;
    const t = box.querySelector(".lm-timer.run .t");
    if (t) t.textContent = mmss(Math.max(0, Math.ceil((end - liveNow()) / 1000)));
  }, 250);
  if (typeof comp.render === "function") comp.__lmRestT = setTimeout(() => {
    clearInterval(comp.__lmRestI);
    if (!root.isConnected) return;
    if (ldBeep(D.rest.start)) new Notice("Rest's over, next set");
    comp.render();
  }, end - liveNow() + 300);
} else if (D.rest && D.rest.phase === "ring" && liveNow() - D.rest.end < 15e3 && ldBeep(D.rest.start)) new Notice("Rest's over, next set");   // if the redraw lands right when it rings, the timer above was cleared, so ring here instead

// Recompute "Now / Next" every minute (Dataview's render reruns this whole block; nothing redraws if the data hasn't changed)
if (!comp.__ldTick && typeof comp.render === "function") {
  comp.__ldTick = setInterval(() => { if (root.isConnected) comp.render(); }, 60e3);
  comp.register(() => clearInterval(comp.__ldTick));
}

// ══ Today's map (Age of Empires style) ══
// One building = one ticket in today's schedule file: size by hours, look by what the ticket is about; finished ones fly a flag with lights on, unfinished ones are wrapped in scaffolding. The sign shows the ticket number; tap to see its name
if (D.town && !D.town.none && D.town.list.length) {
const E = D.town;
const LW = 560, LH = 336, OX = 280, OY = 66, TW = 16, TH = 8, N = 16;
const P = (i, j) => [OX + (i - j) * TW, OY + (i + j) * TH];
const hash = (a, b) => { let x = (a * 374761393 + b * 668265263) ^ 0x5bd1e995; x = (x ^ (x >>> 13)) * 1274126177; return ((x ^ (x >>> 16)) >>> 0) / 4294967296; };

const wrap = document.createElement("div");
wrap.className = "ld-map";
const cv = document.createElement("canvas");
cv.width = LW; cv.height = LH;
wrap.appendChild(cv);
const g = cv.getContext("2d");

// Scanline polygon fill: edges cell by cell, no blur
function poly(pts, c) {
  g.fillStyle = c;
  const ys = pts.map(p => p[1]);
  const y0 = Math.ceil(Math.min(...ys)), y1 = Math.floor(Math.max(...ys));
  for (let y = y0; y <= y1; y++) {
    const xs = [];
    for (let k = 0; k < pts.length; k++) {
      const [ax, ay] = pts[k], [bx, by] = pts[(k + 1) % pts.length];
      if ((y >= ay && y < by) || (y >= by && y < ay)) xs.push(ax + (y - ay) * (bx - ax) / (by - ay));
    }
    xs.sort((a, b) => a - b);
    for (let k = 0; k + 1 < xs.length; k += 2) g.fillRect(Math.round(xs[k]), y, Math.round(xs[k + 1]) - Math.round(xs[k]), 1);
  }
}
const px = (x, y, c, w = 1, h = 1) => { g.fillStyle = c; g.fillRect(Math.round(x), Math.round(y), w, h); };
const up = (p, h) => [p[0], p[1] - h];
const mid = (a, b, t = .5) => [a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t];

// Terrain: roads, river, districts
const road = (i, j) => i === 7 || j === 7;
const water = townWater;
const used = {};
for (const b of E.list) for (let a = -1; a <= b.s; a++) for (let c = -1; c <= b.s; c++) used[(b.i + a) + "," + (b.j + c)] = 1;
for (const [i, j] of Object.values(ZONE_SIGN)) used[i + "," + j] = 1;

function tile(i, j) {
  const [x, y] = P(i, j);
  const pts = [[x, y], [x + TW, y + TH], [x, y + 2 * TH], [x - TW, y + TH]];
  const n = hash(i, j);
  let c = n < .33 ? "#5B7A3A" : n < .66 ? "#62823F" : "#557336";
  if (road(i, j)) c = (i + j) % 2 ? "#A08458" : "#9A7E52";
  if (water(i, j)) c = "#2F5470";
  poly(pts, c);
  if (!road(i, j) && !water(i, j) && n > .82) { px(x - 4, y + 7, "#7A9A4E", 2); px(x + 5, y + 10, "#4C6A30", 2); }
  if (water(i, j) && n > .5) px(x - 3, y + 8, "#5F86A3", 4);
}
function edge() { // side of the island
  const L = P(0, N), B = P(N, N), R = P(N, 0);
  poly([L, B, up(B, -10), up(L, -10)], "#5A4630");
  poly([B, R, up(R, -10), up(B, -10)], "#47371F");
  for (let k = 0; k < 30; k++) { const t = hash(k, 99); const p = mid(L, B, t); px(p[0], p[1] + 3 + (k % 3) * 2, "#6E583C", 2); }
}
function tree(i, j, t) {
  const [x, y] = P(i, j);
  const cx = x + (hash(i, j + 50) - .5) * 10, cy = y + 9;
  px(cx, cy - 1, "#4A3420", 1, 3);
  const sway = (t >> 3) % 2 && hash(i, j) > .7 ? 1 : 0;
  poly([[cx + .5 + sway, cy - 12], [cx + 5, cy - 1], [cx - 4, cy - 1]], "#2F4F27");
  poly([[cx + .5 + sway, cy - 12], [cx + 1, cy - 1], [cx - 4, cy - 1]], "#3C6330");
}

// Building parts
function cube(i, j, s, h, cl, cr, ct) {
  h = Math.round(h * 1.4);
  const Np = P(i, j), Ep = P(i + s, j), Sp = P(i + s, j + s), Wp = P(i, j + s);
  poly([Wp, Sp, up(Sp, h), up(Wp, h)], cl);
  poly([Sp, Ep, up(Ep, h), up(Sp, h)], cr);
  poly([up(Np, h), up(Ep, h), up(Sp, h), up(Wp, h)], ct);
  if (h > 4) { px(Sp[0], Sp[1] - h, "rgba(255,255,255,.28)", 1, h); px(Sp[0] - 1, Sp[1] - h, "rgba(0,0,0,.18)", 1, h); }   // a highlight along the front corner
  return { Np, Ep, Sp, Wp, h, top: [(Np[0] + Sp[0]) / 2, (Np[1] + Sp[1]) / 2 - h] };
}
function windows(b, c, rows = 1, gap = 5, lit = null) {
  for (let r = 0; r < rows; r++) {
    const hy = 4 + r * 7;
    if (hy + 3 > b.h) break;
    for (let t = .2; t < .95; t += gap / 20) {
      const pr = mid(b.Sp, b.Ep, t), pl = mid(b.Wp, b.Sp, t);
      px(pr[0], pr[1] - hy - 3, lit && hash(r, t * 10) > .5 ? lit : c, 1, 2);
      px(pl[0], pl[1] - hy - 3, c, 1, 2);
    }
  }
}
function pyramid(b, r, cl, cr) {
  const a = up(b.top, r), W = up(b.Wp, b.h), S = up(b.Sp, b.h), Ep = up(b.Ep, b.h);
  poly([W, S, a], cl); poly([S, Ep, a], cr);
  return a;
}
function flag(p, t, c) {
  px(p[0], p[1] - 11, "#2A2118", 1, 11);
  const w = (t >> 2) % 2;
  px(p[0] + 1, p[1] - 11, c, 5, 2); px(p[0] + 1, p[1] - 9, c, 4 + w, 2);
}
function person(x, y, shirt) {
  px(x, y - 5, "#1A1815", 2); px(x, y - 4, "#E8B98F", 2); px(x, y - 3, shirt, 2, 2); px(x, y - 1, "#2E2A24", 1); px(x + 1, y - 1, "#2E2A24", 1);
}

// A point on a wall: L is the left front face (Wp→Sp), R is the right front face (Sp→Ep), t is the left-to-right fraction, hh is height above ground
const onL = (x, t, hh) => up(mid(x.Wp, x.Sp, t), hh), onR = (x, t, hh) => up(mid(x.Sp, x.Ep, t), hh);
const quad = (on, x, t0, t1, h0, h1, c) => poly([on(x, t0, h0), on(x, t1, h0), on(x, t1, h1), on(x, t0, h1)], c);
const line = (a, b, c) => { const n = Math.max(1, Math.round(Math.hypot(b[0] - a[0], b[1] - a[1]))); for (let k = 0; k <= n; k++) { const p = mid(a, b, k / n); px(p[0], p[1], c); } };
// Pick a palette: the Nth building of a kind (b.v) rotates colors so the same kind never clashes; without v, random by number
const pick = (b, k, a) => a[(b.v != null ? b.v + Math.floor(hash(k, 77) * a.length) : Math.floor(hash(b.n, k) * a.length)) % a.length];
// Windows on one wall: cols columns, a row every step going up from h0; which ones are lit is random by ticket number and time
function wins(x, cols, h0, step, c, lit, b, t) {
  for (let r = 0, hh = h0; hh + 3 < x.h; r++, hh += step)
    for (let k = 0; k < cols; k++) {
      const tt = (k + .5) / cols, on = lit && hash(b.n * 7 + r, k + ((t >> 5) % 3)) > .45;
      const a = onR(x, tt, hh), p = onL(x, tt, hh);
      px(a[0] - 1, a[1] - 3, on ? lit : c, 2, 3); px(p[0] - 1, p[1] - 3, on ? lit : c, 2, 3);
    }
}
const rise = (s, a) => a[s];   // height for sizes 1, 2, 3
// Smoke: drifts up from p, three puffs in turn
function smoke(p, t, c) { for (let k = 0; k < 3; k++) { const ph = (t * .6 + k * 7) % 21, sz = ph < 7 ? 2 : 3; px(p[0] + ph / 5, p[1] - 2 - ph, c, sz, sz); } }

// Each building returns x (the four wall corners) and top (where the sign hangs). lit means done (windows lit)
const K = {
  factory(b, t, lit) { // Server factory: flat roof, roll-up door, blinking light, smoking chimney
    const [cl, cr, ct] = pick(b, 1, [["#8D97A3", "#6F7884", "#A9B2BC"], ["#A8584A", "#87463B", "#BD7060"], ["#5F8A86", "#4A6E6A", "#7AA5A0"], ["#B8A47A", "#998760", "#CDBB92"]]);
    const x = cube(b.i, b.j, b.s, rise(b.s, [0, 9, 14, 18]) + Math.floor(hash(b.n, 2) * 3), cl, cr, ct);
    line(up(x.Wp, x.h), up(x.Sp, x.h), "#4A5058"); line(up(x.Sp, x.h), up(x.Ep, x.h), "#4A5058");
    quad(onL, x, .25, .75, 0, Math.min(8, x.h - 3), "#4B4F55");
    for (let hh = 2; hh < Math.min(8, x.h - 3); hh += 2) line(onL(x, .25, hh), onL(x, .75, hh), "#3A3E44");
    for (let r = 0, hh = 5; hh + 2 < x.h; r++, hh += 5) for (let k = 0; k < 2 + b.s * 2; k++) {
      const p = onR(x, (k + .5) / (2 + b.s * 2), hh), z = hash(b.n + r, k + (t >> 2));
      px(p[0], p[1] - 2, !lit ? "#2A3238" : z > .8 ? "#FF5A4A" : z > .3 ? "#7CFF8A" : "#2A3238", 1, 2);
    }
    for (let v = 0; v < b.s; v++) { const c = mid(up(x.Np, x.h), up(x.Sp, x.h), .3 + v * .25); px(c[0] - 2, c[1] - 2, "#5E646C", 4, 2); }
    const c = mid(up(x.Np, x.h), up(x.Sp, x.h), .25), ch = 8 + b.s * 3;
    px(c[0] + 3, c[1] - ch, "#6A5A4C", 3, ch); px(c[0] + 3, c[1] - ch, "#3A332D", 3, 1);
    smoke([c[0] + 3, c[1] - ch], t, "#A8A39A");
    // One more thing on the roof so buildings of the same kind don't look alike: a second chimney, a satellite dish, a water tower
    const f = mid(up(x.Np, x.h), up(x.Sp, x.h), .7), kind = (b.v ?? 0) % 3;
    if (kind === 0) { px(f[0] - 6, f[1] - 6, "#6A5A4C", 3, 6); smoke([f[0] - 6, f[1] - 6], t + 9, "#C9C2B4"); }
    else if (kind === 1) { px(f[0] - 3, f[1] - 6, "#E6E6E2", 6, 2); px(f[0] - 2, f[1] - 7, "#E6E6E2", 4, 1); px(f[0], f[1] - 4, "#8A8A86", 1, 4); px(f[0] + 2, f[1] - 8, (t >> 2) % 2 ? "#FF5A4A" : "#6A2A20"); }
    else { px(f[0] - 3, f[1] - 9, "#8A6A3A", 6, 5); px(f[0] - 3, f[1] - 9, "#A8854E", 6, 1); px(f[0] - 3, f[1] - 4, "#5A4630", 1, 4); px(f[0] + 2, f[1] - 4, "#5A4630", 1, 4); }
    return { x, top: [x.top[0], x.top[1] - 4] };
  },
  school(b, t, lit) { // School: pitched roof, bell tower, flag
    const [cl, cr, ct] = pick(b, 1, [["#E8D9B0", "#CDBE95", "#F0E5C6"], ["#E3C9A8", "#C7AD8C", "#EEDBC0"]]);
    const [ra, rb] = pick(b, 3, [["#B9532C", "#8F3E20"], ["#3F6FA0", "#2F5680"], ["#4E7F45", "#3B6234"]]);
    const x = cube(b.i, b.j, b.s, rise(b.s, [0, 8, 12, 16]), cl, cr, ct);
    wins(x, 2 + b.s, 4, 6, "#4A5A6A", lit && "#F2D27A", b, t);
    quad(onR, x, .42, .58, 0, 5, "#5A3A22");
    const a = pyramid(x, 6 + 2 * b.s, ra, rb);
    px(a[0] - 2, a[1] - 7, cl, 5, 7); px(a[0] - 2, a[1] - 7, "#FBF6EA", 1, 7);
    px(a[0] - 1, a[1] - 6, "#F7F3E8", 3, 3); px(a[0], a[1] - 5, "#2A2118"); px(a[0] + 1, a[1] - 6 + ((t >> 3) % 2), "#2A2118");
    poly([[a[0] - 4, a[1] - 7], [a[0] + 4, a[1] - 7], [a[0], a[1] - 12]], ra);
    return { x, top: [a[0], a[1] - 12] };
  },
  hospital(b, t, lit) { // Hospital: white walls, blue windows, red crosses on the wall and roof
    const x = cube(b.i, b.j, b.s, rise(b.s, [0, 10, 15, 20]), "#EEEDE8", "#D2D1CB", "#F6F6F2");
    wins(x, 2 + b.s, 4, 5, "#7FB2DE", lit && "#CFEAFF", b, t);
    const c = onR(x, .5, x.h * .62);
    px(c[0] - 1, c[1] - 4, "#D33A31", 3, 8); px(c[0] - 4, c[1] - 1, "#D33A31", 9, 3);
    const r = x.top; px(r[0] - 1, r[1] - 3, "#D33A31", 3, 7); px(r[0] - 4, r[1] - 1, "#D33A31", 9, 3);
    quad(onL, x, .4, .62, 0, 5, "#6E9BC4");
    return { x, top: [r[0], r[1] - 5] };
  },
  restaurant(b, t, lit) { // Restaurant: striped awning, big warm windows, chimney steaming, an umbrella by the door
    const [cl, cr, ct] = pick(b, 1, [["#E2C9A0", "#C6AD84", "#EFDDBC"], ["#D9B79A", "#BD9B7E", "#E8CDB4"], ["#C9D2B4", "#ADB698", "#DCE3CA"]]);
    const aw = pick(b, 2, ["#C8443A", "#3E8A5A", "#2F6FA8", "#D08A2A"]);
    const x = cube(b.i, b.j, b.s, rise(b.s, [0, 8, 12, 15]), cl, cr, ct);
    quad(onR, x, .1, .9, 1, 5, lit ? "#F2C46B" : "#6A5A44"); quad(onL, x, .15, .85, 1, 5, lit ? "#E8B65A" : "#5E503C");
    const ah = Math.min(x.h - 2, 8);
    for (let k = 0; k < 12; k++) { const tt = k / 12, c = k % 2 ? "#F4EEE2" : aw, p = onR(x, tt, ah), q = onL(x, tt, ah); px(p[0], p[1], c, 2, 3); px(q[0], q[1], c, 2, 3); }
    const a = pyramid(x, 5 + b.s * 2, "#7A4A30", "#5E3824");
    const ch = mid(up(x.Np, x.h), up(x.Ep, x.h), .5); px(ch[0], ch[1] - 7, "#7A4A30", 2, 7); smoke([ch[0], ch[1] - 7], t, "#EDE6D8");
    const u = mid(x.Sp, x.Ep, .5); px(u[0] + 2, u[1] - 1, "#5A4630", 1, 6); poly([[u[0] - 2, u[1] - 5], [u[0] + 7, u[1] - 5], [u[0] + 2.5, u[1] - 9]], aw);
    return { x, top: a };
  },
  post(b, t, lit) { // Post office: a letter on the wall, a red mailbox by the door
    const [cl, cr, ct] = pick(b, 1, [["#C9563F", "#A8452F", "#D96B53"], ["#4F79A8", "#3E628A", "#6A90BA"]]);
    const [ra, rb] = pick(b, 3, [["#3E4A5A", "#2E3846"], ["#6B4A35", "#53382A"]]);
    const x = cube(b.i, b.j, b.s, rise(b.s, [0, 8, 12, 16]), cl, cr, ct);
    wins(x, 2 + b.s, 4, 6, "#2E2A24", lit && "#F2D27A", b, t);
    const e = onR(x, .5, x.h * .62);
    px(e[0] - 4, e[1] - 3, "#F4F0E6", 9, 6); for (let k = 0; k < 4; k++) { px(e[0] - 4 + k, e[1] - 3 + k, "#8A7A5A"); px(e[0] + 4 - k, e[1] - 3 + k, "#8A7A5A"); }
    quad(onL, x, .55, .75, 0, 5, "#2E2A24");
    const m = mid(x.Wp, x.Sp, .2); px(m[0] - 1, m[1] - 5, "#D23B2E", 3, 6); px(m[0] - 1, m[1] - 6, "#F06A55", 3, 1); px(m[0], m[1] - 3, "#2A2118");
    return { x, top: pyramid(x, 5 + b.s * 2, ra, rb) };
  },
  website(b, t, lit) { // Website: glass tower with a moving big screen on the roof
    const [cl, cr, ct] = pick(b, 1, [["#5D6B7A", "#4A5664", "#71808F"], ["#3F5D6E", "#304A58", "#567585"]]);
    const x = cube(b.i, b.j, b.s, rise(b.s, [0, 10, 16, 22]), cl, cr, ct);
    for (let hh = 3; hh + 2 < x.h; hh += 3) for (let k = 0; k < 3 + b.s * 2; k++) {
      const tt = (k + .5) / (3 + b.s * 2), a = onR(x, tt, hh), p = onL(x, tt, hh);
      px(a[0], a[1] - 2, lit && hash(k, hh) > .5 ? "#C8F4FA" : "#7FD3E0", 1, 2); px(p[0], p[1] - 2, "#5FB3C0", 1, 2);
    }
    const c = x.top, w = 12 + 4 * b.s, hh = 7 + 2 * b.s, x0 = Math.round(c[0] - w / 2), y0 = Math.round(c[1] - hh - 4);
    px(x0 + 2, y0 + hh, "#2A2118", 1, 4); px(x0 + w - 3, y0 + hh, "#2A2118", 1, 4);
    px(x0 - 1, y0 - 1, "#2A2118", w + 2, hh + 2);
    for (let k = 0; k < w; k++) { const v = Math.floor(hash(k + (t >> 1), 5) * hh); px(x0 + k, y0 + hh - v, (k + (t >> 1)) % 5 < 2 ? "#E07AD0" : "#5FE0F0", 1, v); }
    return { x, top: [c[0], y0 - 1] };
  },
  books(b, t, lit) { // Bookstore: wooden walls, a window full of book spines, an open book on the roof
    const [cl, cr, ct] = pick(b, 1, [["#8A5A3A", "#6E472E", "#A06B48"], ["#7A6A4A", "#61543A", "#91805C"]]);
    const [ra, rb] = pick(b, 3, [["#4E7F45", "#3B6234"], ["#8F3E20", "#6F2F18"]]);
    const x = cube(b.i, b.j, b.s, rise(b.s, [0, 8, 12, 16]), cl, cr, ct);
    quad(onR, x, .1, .9, 1, 6, lit ? "#F2D9A0" : "#5E4A34");
    for (let k = 0; k < 10; k++) { const p = onR(x, .12 + k * .077, 1); px(p[0], p[1] - 3 - (k % 3), pick({ n: b.n + k }, 4, ["#C8443A", "#E5B450", "#3F6FA0", "#4E7F45", "#EDE6D8"]), 1, 3 + (k % 3)); }
    quad(onL, x, .4, .6, 0, 5, "#3A2A1C");
    const a = pyramid(x, 5 + b.s * 2, ra, rb);
    px(a[0] - 5, a[1] - 5, "#F4F0E6", 4, 4); px(a[0] + 1, a[1] - 5, "#F4F0E6", 4, 4); px(a[0], a[1] - 5, "#8A7A5A", 1, 4);
    return { x, top: [a[0], a[1] - 6] };
  },
  bank(b, t, lit) { // Bank: marble columns, triangular pediment, gold coin sign; big ones are glass office towers
    if (b.s >= 2) {
      const x = cube(b.i, b.j, b.s, rise(b.s, [0, 0, 26, 32]), "#4A5A6E", "#3A485A", "#5E7088");
      for (let hh = 3; hh + 2 < x.h; hh += 3) for (let k = 0; k < 6; k++) { const tt = (k + .5) / 6, a = onR(x, tt, hh), p = onL(x, tt, hh);
        px(a[0], a[1] - 2, lit && hash(k + b.n, hh) > .55 ? "#F2D27A" : "#8FB0CC", 1, 2); px(p[0], p[1] - 2, "#7896B0", 1, 2); }
      const c = x.top; px(c[0] - 3, c[1] - 6, "#E5B450", 6, 6); px(c[0] - 1, c[1] - 5, "#8A6420", 2, 4);
      return { x, top: [c[0], c[1] - 7] };
    }
    const [cl, cr, ct, ra, rb] = pick(b, 1, [["#E8E2D4", "#CFC8B8", "#F2EDE2", "#D8D0BE", "#BDB4A2"], ["#D9C6A0", "#BEAB86", "#E8D8B8", "#8F3E20", "#6F2F18"], ["#C9D6CF", "#AEBBB4", "#DCE6E0", "#4E7F6A", "#3B6252"]]);
    const x = cube(b.i, b.j, 1, 11, cl, cr, ct);
    for (let k = 0; k < 4; k++) { const p = onR(x, .15 + k * .23, 1); px(p[0], p[1] - x.h + 3, "#FBF8F0", 1, x.h - 3); px(p[0] + 1, p[1] - x.h + 3, "#B8B0A0", 1, x.h - 3); }
    quad(onL, x, .4, .6, 0, 6, "#6A6052");
    const a = pyramid(x, 6, ra, rb);
    px(a[0] - 2, a[1] - 6, "#E5B450", 5, 5); px(a[0] - 2, a[1] - 6, "#B8862E", 1, 1); px(a[0] + 2, a[1] - 2, "#B8862E", 1, 1);
    px(a[0], a[1] - 5, "#8A6420", 1, 3); if ((t >> 3) % 4 === 0) px(a[0] + 1, a[1] - 5, "#FFF6D0");
    return { x, top: [a[0], a[1] - 7] };
  },
  workshop(b, t, lit) { // Workshop: sawtooth roof, big wooden door, gold gear on the wall, crates by the door
    const [cl, cr, ct] = pick(b, 1, [["#9A6A4A", "#7D553B", "#B07E5C"], ["#7D7F83", "#64666A", "#95979B"]]);
    const x = cube(b.i, b.j, b.s, rise(b.s, [0, 8, 11, 15]), cl, cr, ct);
    // Gable roof with the ridge running from back left to front right; the triangular gable shows on the right front, and the gear hangs on it
    const Wt = up(x.Wp, x.h), St = up(x.Sp, x.h), Et = up(x.Ep, x.h), Nt = up(x.Np, x.h), r = 7 + b.s * 2;
    const R1 = up(mid(Wt, Nt), r), R2 = up(mid(St, Et), r);
    poly([Wt, St, R2, R1], pick(b, 3, ["#5E646C", "#7A4A30", "#4E6A5A"])); poly([St, Et, R2], cr); line(R1, R2, "#C9C2B4");
    quad(onR, x, .25, .75, 0, Math.min(x.h - 2, 9), "#4A3A2A");
    for (let k = 1; k < 4; k++) line(onR(x, .25 + k * .125, 0), onR(x, .25 + k * .125, Math.min(x.h - 2, 9)), "#3A2C1E");
    const g0 = [R2[0], R2[1] + r * .55];
    px(g0[0] - 2, g0[1] - 2, "#E5B450", 5, 5); px(g0[0] - 3, g0[1], "#E5B450", 7, 1); px(g0[0], g0[1] - 3, "#E5B450", 1, 7); px(g0[0], g0[1], "#5A4630");
    const cr0 = mid(x.Wp, x.Sp, .2); px(cr0[0] - 6, cr0[1] - 3, "#B08A5A", 4, 4); px(cr0[0] - 6, cr0[1] - 3, "#8A6A3A", 4, 1);
    return { x, top: [R1[0] / 2 + R2[0] / 2, Math.min(R1[1], R2[1]) - 2] };
  },
  castle(b, t, lit) { // Castle: walls, four corner towers, a flag on the central keep
    const [cl, cr, ct] = pick(b, 1, [["#9A968C", "#7C786F", "#B3AFA5"], ["#A8957A", "#8A7A62", "#C0AD90"]]);
    const ban = pick(b, 2, ["#C8443A", "#3F6FA0", "#E0805A", "#6E4FA0"]), s = b.s, w = Math.min(.8, s * .3);
    const H = rise(s, [0, 8, 11, 13]);
    const tower = (i, j) => { const y = cube(i, j, w, H + 9, cl, cr, ct);
      for (let k = 0; k < 3; k++) { px(mid(up(y.Wp, y.h), up(y.Sp, y.h), k / 2)[0] - 1, mid(up(y.Wp, y.h), up(y.Sp, y.h), k / 2)[1] - 2, cl, 2, 2); }
      const a = up(y.top, 2); poly([[a[0] - 6, a[1] + 2], [a[0] + 6, a[1] + 2], [a[0], a[1] - 7]], ban); return y; };
    tower(b.i, b.j);
    const x = cube(b.i, b.j, s, H, cl, cr, ct);
    for (const [A, B] of [[x.Wp, x.Sp], [x.Sp, x.Ep]]) for (let k = 0; k <= 8; k++) if (k % 2 === 0) { const p = up(mid(A, B, k / 8), x.h); px(p[0] - 1, p[1] - 2, ct, 3, 2); }
    const keep = cube(b.i + s * .3, b.j + s * .3, s * .4, H + 14, cl, cr, ct);
    wins(keep, 2, 6, 6, "#2E2A24", lit && "#F2D27A", b, t);
    tower(b.i + s - w, b.j); tower(b.i, b.j + s - w);
    tower(b.i + s - w, b.j + s - w);
    quad(onR, x, .38, .62, 0, Math.min(7, x.h - 2), "#3A2E22");
    return { x, top: [keep.top[0], keep.top[1] - 2] };
  },
  cottage(b, t, lit) { // Cottage: tickets whose kind can't be recognized
    const [cl, cr, ct] = pick(b, 1, [["#CFC4A8", "#B3A88E", "#DDD3BA"], ["#C9D2B4", "#ADB698", "#DCE3CA"], ["#D9B79A", "#BD9B7E", "#E8CDB4"]]);
    const [ra, rb] = pick(b, 3, [["#B9532C", "#8F3E20"], ["#3F6FA0", "#2F5680"], ["#6B4A35", "#53382A"]]);
    const x = cube(b.i, b.j, b.s, rise(b.s, [0, 7, 11, 14]), cl, cr, ct);
    wins(x, 2 + b.s, 3, 6, "#3A2E22", lit && "#F2D27A", b, t);
    quad(onR, x, .45, .6, 0, 5, "#5A3A22");
    return { x, top: pyramid(x, 6 + b.s * 2, ra, rb) };
  },
};
// Not closed yet: a construction site, the same for every ticket, only the size follows the hours. Turned soil, half-poured concrete, rebar, scaffolding, a yellow crane, a fence, a pile of lumber
function site(b, t) {
  const s = b.s, N0 = P(b.i, b.j), E0 = P(b.i + s, b.j), S0 = P(b.i + s, b.j + s), W0 = P(b.i, b.j + s);
  poly([N0, E0, S0, W0], "#7A5C3A");
  for (let k = 0; k < 10 * s * s; k++) { const p = mid(mid(N0, E0, hash(b.n + k, 3)), mid(W0, S0, hash(b.n + k, 3)), hash(k, b.n + 5)); px(p[0], p[1], k % 3 ? "#6A4E30" : "#94744C", 2, 1); }
  const x = cube(b.i + .18 * s, b.j + .18 * s, s * .64, rise(s, [0, 3, 5, 7]), "#8C877D", "#6F6B62", "#A8A397");
  for (const tt of [.2, .5, .8]) for (const on of [onL, onR]) { const p = on(x, tt, x.h); px(p[0], p[1] - 5, "#5A3A2A", 1, 5); }
  // Crane: a tower on the left, an arm reaching right, a hook swinging side to side
  const base = P(b.i + .12, b.j + s - .12), Hc = 10 + s * 11, top = [base[0], base[1] - Hc], arm = 8 + s * 8;
  for (let y = 0; y < Hc; y++) px(base[0] - 1, base[1] - y, y % 4 < 2 ? "#E5B450" : "#B88A2E", 3, 1);
  px(top[0] - 7, top[1] - 1, "#3A352E", 6, 3); px(top[0] - 1, top[1] - 1, "#E5B450", arm + 2, 2);
  for (let k = 2; k < arm; k += 3) px(top[0] + k, top[1] + 1, "#B88A2E");
  const hx = top[0] + Math.round(arm * (.55 + .25 * Math.sin(t / 6 + b.n))), hy = top[1] + 10 + s * 4;
  px(hx, top[1] + 1, "#2A2118", 1, hy - top[1] - 1); px(hx - 4, hy, "#8A6A3A", 9, 2);
  scaffold(x, t);
  // Fence: along the two front sides, orange and white
  for (const [A, B] of [[W0, S0], [S0, E0]]) { const n = Math.round(Math.hypot(B[0] - A[0], B[1] - A[1]) / 3);
    for (let k = 0; k <= n; k++) { const p = mid(A, B, k / n); px(p[0], p[1] - 3, k % 2 ? "#EDE6D8" : "#E0805A", 2, 3); } }
  const pile = mid(S0, E0, .75); px(pile[0] - 3, pile[1] - 6, "#B08A5A", 6, 2); px(pile[0] - 2, pile[1] - 8, "#8A6A3A", 5, 2);
  return { x: { Np: N0, Ep: E0, Sp: S0, Wp: W0, h: x.h }, top: [(N0[0] + S0[0]) / 2, x.top[1] - 4], hi: top[1] - 3 };
}
// Scaffolding: three wooden poles, planks level by level, a worker beside it
// Planks are dashed and only two levels, so you can see what the building behind looks like
function scaffold(x, t) {
  const H = x.h + 5;
  for (const p of [x.Wp, x.Sp, x.Ep]) px(p[0] + 1, p[1] - H, "#7A5A34", 1, H);
  for (const hh of [Math.round(x.h / 2), H]) for (const [A, B] of [[x.Wp, x.Sp], [x.Sp, x.Ep]]) {
    const a = up(A, hh), c = up(B, hh), n = Math.round(Math.hypot(c[0] - a[0], c[1] - a[1]));
    for (let k = 0; k <= n; k += 1) if (k % 4 < 2) { const p = mid(a, c, k / n); px(p[0], p[1], "#B08850"); }
  }
  const p = up(mid(x.Sp, x.Ep, .3 + ((t >> 3) % 2) * .1), 0); person(p[0], p[1] + 3, "#E5B450");
}

// Text over the picture: name signs, district names, the status bar on top
const lay = document.createElement("div");
lay.className = "ld-map-lay";
wrap.appendChild(lay);
const at = (el, x, y) => { el.style.left = (x / LW * 100) + "%"; el.style.top = (y / LH * 100) + "%"; lay.appendChild(el); return el; };
const mk = (cls, html) => { const d = document.createElement("div"); d.className = cls; d.innerHTML = html; return d; };

const tops = new Map(), hits = new Map();
function frame(t) {
  g.fillStyle = "#14130F"; g.fillRect(0, 0, LW, LH);
  for (let k = 0; k < 60; k++) px(hash(k, 1) * LW, hash(k, 2) * LH, "#1E1C17", 2);
  edge();
  for (let s = 0; s < 2 * N; s++) for (let i = 0; i < N; i++) { const j = s - i; if (j >= 0 && j < N) tile(i, j); }
  const items = [...E.list];
  for (let i = 0; i < N; i++) for (let j = 0; j < N; j++)
    if (!road(i, j) && !water(i, j) && !used[i + "," + j] && hash(i + 7, j + 3) > .72) items.push({ i, j, k: "tree" });
  items.sort((a, b) => (a.i + a.j + (a.s || 1)) - (b.i + b.j + (b.s || 1)));
  for (const b of items) {
    if (b.k === "tree") { tree(b.i, b.j, t); continue; }
    const r = b.done ? K[b.k](b, t, true) : site(b, t + b.n);
    if (b.done) flag(r.top, t + b.n, "#E0805A");
    if (t === 0) { tops.set(b, r.top); hits.set(b, { l: r.x.Wp[0] - 2, r: r.x.Ep[0] + 2, t: Math.min(r.hi ?? r.top[1], r.top[1]) - 12, b: r.x.Sp[1] + 2 }); }
  }
  // People walking around on the roads
  for (let v = 0; v < 4; v++) {
    const k = ((t * .15 + v * 4) % N);
    const [x, y] = v % 2 ? P(7.5, k) : P(k, 7.5);
    person(x, y + 2, ["#C08A3A", "#6A8FB0", "#B05A4A", "#8A7A5A"][v]);
  }
}
frame(0);

// Signs: ticket number, checked when done; hover or tap and the bar on top shows the ticket name and hours
const hud = mk("ld-hud", `<span class="ld-px w">Today <b>${E.total}</b> ${E.total === 1 ? "building" : "buildings"}</span><span class="ld-px s">Built <b>${E.done}</b></span><span class="ld-px s">Under construction <b>${E.total - E.done}</b></span>${E.lost ? `<span class="ld-px s">No room to build <b>${E.lost}</b></span>` : ""}`);
const hm2 = h => h < 1 ? `${Math.round(h * 60)} min` : `${r1(h)} hr`;
// Tap a building (building, site or its sign): pop up that ticket's key points; tap again, tap empty ground or × to close
const pop = document.createElement("div");
pop.className = "ld-pop";
wrap.appendChild(pop);
let popB = null;
function closePop() { pop.classList.remove("on"); popB = null; }
function openPop(b) {
  if (popB === b) return closePop();
  popB = b;
  const f = b.info, pg = f.progress;
  const where = f.known ? [f.status, pg != null ? `${Math.round(pg)}%` : ""].filter(Boolean).join(" • ") || "—" : b.done ? "Schedule all checked off" : "Schedule not all checked off yet";
  pop.innerHTML = `<button class="x" aria-label="Close">×</button>
    <div class="k ld-px">${b.done ? "Built" : "Under construction"} | ${esc(b.kw)}</div>
    <div class="t">${esc(f.full || b.title)}</div>
    <dl><dt>Time needed</dt><dd>${f.est != null ? `Planned ${hm2(f.est)}` : `About ${hm2(b.hours)}`}</dd>
      <dt>Progress</dt><dd>${esc(where)}${pg != null ? `<i class="pb"><i style="width:${Math.max(0, Math.min(100, pg))}%"></i></i>` : ""}${f.now ? `<span class="nw">${esc(f.now)}</span>` : ""}</dd>
      <dt>Next step</dt><dd>${f.next ? esc(f.next) : "—"}</dd></dl>
    <span class="go"${f.file ? ` style="cursor:pointer"` : ""}>#${b.n}${f.who ? ` • ${esc(f.who)}` : ""}${f.file ? " ↗" : ""}</span>`;
  pop.querySelector(".x").addEventListener("click", e => { e.stopPropagation(); closePop(); });
  if (f.file) pop.querySelector(".go").addEventListener("click", () => app.workspace.openLinkText(f.file, "", "tab"));
  pop.classList.add("on");
  placePop();
}
// Wide map: the card sits on that building (or below it if there's no room) and stays inside the map; narrow (phone, map too short): it runs full width right under the map
function placePop() {
  if (!popB) return;
  const W = wrap.clientWidth, H = wrap.clientHeight, k = W / LW, h = hits.get(popB), narrow = W < 520;
  pop.classList.toggle("dock", narrow);
  if (narrow) { if (pop.parentNode !== wrap.parentNode) wrap.after(pop); pop.style.left = pop.style.top = ""; return; }
  if (pop.parentNode !== wrap) wrap.appendChild(pop);
  // Candidate spots: left, right, above, below that building, and the four map corners; pick the one covering the fewest signs and district names, ties go to the closest; never cover the building itself
  const pw = pop.offsetWidth, ph = pop.offsetHeight, cx = (h.l + h.r) / 2 * k, cy = (h.t + h.b) / 2 * k, T = 46;
  const me = { l: h.l * k, r: h.r * k, t: h.t * k, b: h.b * k }, wr = wrap.getBoundingClientRect();
  const marks = [...lay.querySelectorAll(".ld-sign,.ld-zone")].map(e => { const r = e.getBoundingClientRect(); return { l: r.left - wr.left, r: r.right - wr.left, t: r.top - wr.top, b: r.bottom - wr.top }; });
  const fit = (x, y) => [Math.max(6, Math.min(W - pw - 6, x)), Math.max(T, Math.min(H - ph - 6, y))];
  const cand = [fit(me.l - pw - 10, cy - ph / 2), fit(me.r + 10, cy - ph / 2), fit(cx - pw / 2, me.t - ph - 8), fit(cx - pw / 2, me.b + 8),
                fit(6, T), fit(W - pw - 6, T), fit(6, H - ph - 6), fit(W - pw - 6, H - ph - 6)];
  const hitR = (x, y, q) => x < q.r && q.l < x + pw && y < q.b && q.t < y + ph;
  const score = ([x, y]) => (hitR(x, y, me) ? 1e6 : 0) + marks.filter(q => hitR(x, y, q)).length * 1e3 + Math.hypot(x + pw / 2 - cx, y + ph / 2 - cy);
  const [bx, by] = cand.sort((a, b) => score(a) - score(b))[0];
  pop.style.left = bx + "px"; pop.style.top = by + "px";
}
pop.addEventListener("click", e => e.stopPropagation());
// Which building was tapped: the frontmost one in range (closest to the bottom edge)
cv.addEventListener("click", e => {
  const r = cv.getBoundingClientRect(), x = (e.clientX - r.left) / r.width * LW, y = (e.clientY - r.top) / r.height * LH;
  const on = [...hits].filter(([, h]) => x >= h.l && x <= h.r && y >= h.t && y <= h.b).sort((a, b) => b[1].b - a[1].b);
  if (on.length) openPop(on[0][0]); else closePop();
});
cv.addEventListener("mousemove", e => {
  const r = cv.getBoundingClientRect(), x = (e.clientX - r.left) / r.width * LW, y = (e.clientY - r.top) / r.height * LH;
  cv.style.cursor = [...hits.values()].some(h => x >= h.l && x <= h.r && y >= h.t && y <= h.b) ? "pointer" : "";
});
for (const [b, p] of tops) {
  const s = mk("ld-sign plate" + (b.done ? " today" : " wip"), `<span class="ld-px">${esc(b.kw)}</span>`);
  s.title = b.info.full || b.title; s.dataset.kind = b.k; s.dataset.size = b.s; s.dataset.at = `${b.i},${b.j}`; s.dataset.n = b.n;   // not data-k or data-s: those are what checkboxes and workout cards look for
  s.addEventListener("click", e => { e.stopPropagation(); openPop(b); });
  at(s, p[0], p[1] - 2);
}
// District names stand in the cell next to the crossroads, leaning toward their own district (Writing up, Work right, Life left, Social down), so on narrow screens the four don't crowd together
const zoneEls = Object.entries(ZONE_SIGN).map(([name, [i, j]]) => { const el = at(mk("ld-zone", esc(name)), ...P(i + .5, j + .5)); el.dataset.z = name; return el; });

// Overlapping signs (or a sign hitting a district name): the later one lifts up, with a post added below to reach the building
function settle() {
  const signs = [...lay.querySelectorAll(".ld-sign")];
  if (!signs.length || !signs[0].offsetWidth) return;
  signs.forEach(s => s.style.setProperty("--lift", "0px"));
  const R = el => el.getBoundingClientRect();
  const hit = (a, b, pad = 3) => a.left < b.right + pad && b.left < a.right + pad && a.top < b.bottom + pad && b.top < a.bottom + pad;
  const placed = zoneEls.map(R);   // district names are placed first (fixed in their district); signs that hit them lift up
  for (const s of signs.sort((a, b) => R(b).bottom - R(a).bottom)) {
    let lift = 0;
    for (let k = 0; k < 12; k++) {
      const r = R(s), o = placed.find(p => hit(r, p));
      if (!o) break;
      lift += r.bottom - o.top + 4;
      s.style.setProperty("--lift", lift + "px");
    }
    placed.push(R(s));
  }
}
const ro = new ResizeObserver(() => { settle(); placePop(); });
ro.observe(wrap);
dv.component.register(() => ro.disconnect());
lay.appendChild(hud);

const sec = document.createElement("div");
sec.className = "ld-mapsec";
sec.innerHTML = `<div class="ld-sec ld-px">Today's map</div>`;
sec.appendChild(wrap);
box.appendChild(sec);

let tk = 0;
const timer = setInterval(() => { if (!cv.isConnected) return clearInterval(timer); frame(++tk); }, 160);
dv.component.register(() => clearInterval(timer));
}

box.insertAdjacentHTML("beforeend", `<div class="ld-foot ld-px">Data: ${esc(SRC)}</div>`);
// Remember what was drawn this time, put it back first on the next redraw
comp.__ld = { sig: SIG, nodes: [...root.childNodes] };
```
