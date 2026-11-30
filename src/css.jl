# Component CSS. Colors, font and viewer tokens come from CSS variables set by the active
# AtelierTheme (see `css_vars`), so switching themes needs no reload.

const KIT_CSS = """
:root { --radius-sm: 2px; --radius-md: 4px; --radius-lg: 8px; --head-h: 116px;
  --shadow: 0 1px 2px rgba(14,31,41,.06), 0 4px 12px rgba(14,31,41,.06); }

* { box-sizing: border-box; }
html, body { margin: 0; height: 100%; overflow: hidden; background: var(--surface);
  font-family: var(--font); font-size: 16px; line-height: 24px; color: var(--text);
  -webkit-font-smoothing: antialiased; user-select: none; -webkit-user-select: none; }
input, select, textarea, button { font-family: var(--font); }
/* Layouts. --chrome-h is the height of the frame around the content; heights of figures and
   workspaces that fill the window subtract it. */
.app { height: 100vh; --chrome-h: 144px; }
.app.layout-sidebar { display: grid; grid-template-columns: 240px 1fr; grid-template-rows: 1fr 28px; }
.app.layout-topnav, .app.layout-menubar, .app.layout-single { display: flex; flex-direction: column; }
.app.layout-topnav > .main, .app.layout-menubar > .main, .app.layout-single > .main { flex: 1; min-height: 0; }
.app.layout-topnav { --chrome-h: 168px; }
.app.layout-menubar { --chrome-h: 150px; }
.app.layout-single { --chrome-h: 112px; }
.app:not(.layout-sidebar) > .statusbar { flex: none; height: 28px; }
/* Sidebar */
.sidebar { grid-row: 1 / 3; background: var(--sidebar-bg); color: var(--sidebar-fg); display: flex;
  flex-direction: column; padding: 0 0 12px; overflow-y: auto; }
/* Logos are the positive versions on their own background and are never recoloured. */
.logo-box { background: var(--logo-bg); height: var(--head-h); padding: 0 20px; display: flex; align-items: center;
  border-right: 1px solid var(--border); border-bottom: 1px solid var(--border); flex: none; }
.logo { display: block; width: 100%; max-width: 200px; max-height: 80px; height: auto; object-fit: contain; object-position: left center; }
.brand { padding: 16px 20px 2px; }
.brand-title { font-size: 20px; font-weight: 600; line-height: 28px; }
.brand-sub { font-size: 14px; opacity: .8; }
.nav-section { padding: 14px 20px 2px; font-size: 12px; font-weight: 600; letter-spacing: .08em;
  text-transform: uppercase; opacity: .6; }
.nav-item { display: flex; align-items: center; gap: 12px; padding: 6px 20px; cursor: pointer;
  border-left: 3px solid transparent; color: rgba(255,255,255,.88); font-size: 15px; }
.nav-item:hover { background: var(--sidebar-hover); color: #fff; }
.nav-item.active { background: var(--sidebar-hover); border-left-color: var(--sidebar-mark); color: #fff;
  font-weight: 500; }
.nav-item svg, .ico svg { width: 18px; height: 18px; flex: none; }
.sidebar .spacer { flex: 1; min-height: 16px; }
.device { margin: 0 20px; padding: 10px 12px; border-radius: var(--radius-md);
  background: var(--sidebar-hover); font-size: 14px; line-height: 20px; }
.dot { display: inline-block; width: 8px; height: 8px; border-radius: 50%;
  background: var(--accent); margin-right: 8px; vertical-align: 1px; }
.dot.warn { background: var(--warn); }
 .dot.err { background: var(--danger); }
.dot.off { background: var(--neutral); }
.dot.pulse { animation: pulse 1.2s ease-in-out infinite; }
@keyframes pulse { 50% { opacity: .35; } }
/* Main area */
.main { overflow: auto; background: var(--surface-2); display: flex; flex-direction: column; }
.header { background: var(--surface); border-bottom: 1px solid var(--border); padding: 14px 32px 12px;
  display: flex; align-items: center; gap: 24px; height: var(--head-h); flex: none; }
.header .titles { flex: 1; min-width: 260px; }
.crumbs { font-size: 14px; color: var(--primary); }
.crumbs span { color: var(--muted); margin: 0 6px; }
.header h1 { margin: 2px 0 0; font-size: 28px; line-height: 36px; font-weight: 600;
  color: var(--heading); }
.lede { margin: 2px 0 0; font-size: 15px; color: var(--muted); max-width: 900px; }
.content { padding: 24px 32px 32px; flex: 1; position: relative; }
/* Pages not shown keep their full size, so figures inside measure real dimensions. */
.at-page-hidden { position: absolute; inset: 0; padding: inherit; box-sizing: border-box;
  visibility: hidden; pointer-events: none; overflow: hidden; }
/* Layouts */
.cols { display: grid; gap: 24px; align-items: start; }
.cols-side { grid-template-columns: 300px minmax(0, 1fr); }
.cols-3 { grid-template-columns: 240px minmax(0, 1fr) 300px; }
/* Workspace: side column scrolls on its own, the main area stays in view. */
.workspace { display: grid; grid-template-columns: 300px minmax(0, 1fr); gap: 24px;
  height: calc(100vh - var(--chrome-h) - 62px); min-height: 560px; }
.workspace > .side { overflow-y: auto; padding-right: 6px; margin-right: -6px; }
.workspace > .side > * + * { margin-top: 16px; }
.workspace > .area { min-width: 0; display: flex; flex-direction: column; gap: 16px; }
.stack > * + * { margin-top: 24px; }
.stack-sm > * + * { margin-top: 12px; }
.row { display: flex; gap: 12px; align-items: center; }
.row.wrap { flex-wrap: wrap; }
.grow { flex: 1; min-width: 0; }
.muted { color: var(--muted); }
.small { font-size: 13px; line-height: 18px; }
.mono { font-variant-numeric: tabular-nums; }
/* Panels */
.panel { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-md); }
.panel-head { padding: 12px 20px; border-bottom: 1px solid var(--divider);
  font-size: 12px; font-weight: 600; letter-spacing: .08em; text-transform: uppercase;
  color: var(--text-2); display: flex; justify-content: space-between; align-items: center;
  gap: 12px; min-height: 48px; }
.panel-head .extra { text-transform: none; letter-spacing: 0; font-weight: 500; font-size: 13px;
  color: var(--muted); }
.panel-body { padding: 20px; }
.panel-body.flush { padding: 0; }
.panel-body.tight { padding: 12px; }
/* Form fields */
.field { margin-bottom: 18px; }
.field:last-child { margin-bottom: 0; }
.field-label { display: flex; justify-content: space-between; font-size: 14px; font-weight: 500;
  color: var(--heading); margin-bottom: 6px; }
.field-value { font-variant-numeric: tabular-nums; color: var(--primary); font-weight: 600; }
.field-hint { font-size: 12px; line-height: 16px; color: var(--muted); margin-top: 4px; }
.readonly { padding: 8px 12px; border: 1px solid var(--border); border-radius: var(--radius-sm);
  background: var(--surface-2); font-size: 14px; }
.input, select.input, textarea.input { width: 100%; padding: 7px 12px; font-size: 15px;
  border: 1px solid var(--border); border-radius: var(--radius-sm); background: var(--surface);
  color: var(--text); outline: none; user-select: text; -webkit-user-select: text; }
.input:focus { border-color: var(--primary); box-shadow: 0 0 0 3px var(--primary-lightest); }
textarea.input { resize: vertical; min-height: 72px; line-height: 22px; }
select.input { appearance: none; -webkit-appearance: none; padding-right: 32px;
  background-image: linear-gradient(45deg, transparent 50%, var(--primary) 50%),
    linear-gradient(135deg, var(--primary) 50%, transparent 50%);
  background-position: calc(100% - 19px) 55%, calc(100% - 14px) 55%; background-size: 5px 5px;
  background-repeat: no-repeat; }
input[type=range] { -webkit-appearance: none; appearance: none; width: 100%; height: 4px;
  border-radius: 2px; background: var(--border); outline: none; margin: 10px 0; }
input[type=range]::-webkit-slider-thumb { -webkit-appearance: none; width: 18px; height: 18px;
  border-radius: 50%; background: var(--surface); border: 2px solid var(--primary); cursor: pointer; }
input[type=range]:focus-visible::-webkit-slider-thumb { box-shadow: 0 0 0 3px var(--highlight); }
/* Double range slider: two stacked inputs, only the thumbs take pointer events. */
.range2 { position: relative; height: 24px; margin: 4px 0; }
.range2 .track, .range2 .fill { position: absolute; top: 10px; height: 4px; border-radius: 2px; }
.range2 .track { left: 0; right: 0; background: var(--border); }
.range2 .fill { background: var(--primary); }
.range2 input[type=range] { position: absolute; left: 0; top: 0; margin: 10px 0; background: none;
  pointer-events: none; }
.range2 input[type=range]::-webkit-slider-thumb { pointer-events: auto; position: relative; z-index: 2; }
/* Buttons */
.btn-row { display: flex; gap: 12px; }
.btn { height: 40px; border-radius: var(--radius-sm); font: 500 16px/24px var(--font);
  cursor: pointer; border: 1px solid var(--primary); background: var(--surface); color: var(--primary);
  padding: 7px 14px; white-space: nowrap; display: inline-flex; align-items: center;
  justify-content: center; gap: 8px; }
.btn svg { width: 18px; height: 18px; }
.btn:hover { background: var(--primary-lightest); }
.btn.primary { background: var(--accent); border-color: var(--accent); color: var(--on-accent); }
.btn.primary:hover { background: var(--accent-dark); border-color: var(--accent-dark); }
.btn.action { background: var(--primary); border-color: var(--primary); color: var(--on-primary); }
.btn.action:hover { background: var(--primary-dark); }
.btn.ghost { border-color: transparent; }
.btn.danger { border-color: var(--danger); color: var(--danger); }
.btn.danger.on { background: var(--danger); color: #fff; }
.btn.small { height: 32px; font-size: 14px; padding: 4px 10px; }
.btn.block { width: 100%; }
.btn-row .btn.primary, .btn-row .btn.busy { flex: 1 1 auto; }
.btn-row .btn:not(.primary):not(.busy) { flex: 0 0 auto; }
.btn:focus-visible { outline: 2px solid var(--highlight); outline-offset: 2px; }
.btn.busy, .btn[disabled] { background: var(--divider); border-color: var(--divider);
  color: var(--muted); cursor: default; }
/* Segmented control */
.seg { display: inline-flex; border: 1px solid var(--primary); border-radius: var(--radius-sm);
  overflow: hidden; }
.seg.block { display: flex; }
.seg button { flex: 1; border: 0; background: var(--surface); color: var(--primary); font: 500 14px/20px var(--font);
  padding: 6px 12px; cursor: pointer; white-space: nowrap; }
.seg button + button { border-left: 1px solid var(--primary); }
.seg button.active { background: var(--primary); color: var(--on-primary); }
/* Switch */
.switch { display: flex; align-items: center; justify-content: space-between; gap: 12px;
  font-size: 14px; font-weight: 500; color: var(--heading); cursor: pointer; padding: 4px 0; }
.switch .knob { width: 36px; height: 20px; border-radius: 10px; background: var(--neutral);
  position: relative; transition: background .15s; flex: none; }
.switch .knob::after { content: ""; position: absolute; top: 2px; left: 2px; width: 16px; height: 16px;
  border-radius: 50%; background: #fff; transition: left .15s; }
.switch.on .knob { background: var(--accent); }
.switch.on .knob::after { left: 18px; }
/* Progress */
.progress { height: 6px; border-radius: 3px; background: var(--divider); overflow: hidden;
  margin: 8px 0 6px; }
.progress > div { height: 100%; background: var(--accent); transition: width .15s linear; }
.status-line { font-size: 14px; color: var(--text-2); }
/* Chips and badges */
.chip { display: inline-flex; align-items: center; gap: 6px; padding: 0 10px; border-radius: 12px;
  font-size: 13px; line-height: 22px; font-weight: 500; white-space: nowrap; }
.chip.ok   { background: var(--accent-lightest); color: var(--accent-dark); }
.chip.warn { background: var(--warn-bg); color: var(--warn-dark); }
.chip.err  { background: var(--danger-bg); color: var(--danger-dark); }
.chip.info { background: var(--primary-lightest); color: var(--primary); }
.chip.neutral { background: var(--divider); color: var(--text-2); }
/* Tables */
table.data { width: 100%; border-collapse: collapse; font-size: 14px; }
table.data th { text-align: left; font-size: 12px; font-weight: 600; letter-spacing: .06em;
  text-transform: uppercase; color: var(--muted); padding: 10px 14px;
  border-bottom: 1px solid var(--border); position: sticky; top: 0; background: var(--surface); }
table.data td { padding: 9px 14px; border-bottom: 1px solid var(--divider);
  font-variant-numeric: tabular-nums; }
table.data tr.click { cursor: pointer; }
table.data tr.click:hover td { background: var(--surface-2); }
table.data tr.sel td { background: var(--primary-lightest); }
table.data tr.sel td:first-child { box-shadow: inset 3px 0 0 var(--primary); }
.empty { padding: 32px 20px; text-align: center; color: var(--muted); font-size: 14px; }
.scroll { overflow: auto; }
/* Key-value list */
.kv { display: grid; grid-template-columns: auto 1fr; gap: 6px 16px; font-size: 14px; }
.kv dt { color: var(--muted); }
.kv dd { margin: 0; font-variant-numeric: tabular-nums; color: var(--heading); text-align: right; }
.callout { display: flex; gap: 12px; padding: 12px 16px; border-radius: var(--radius-md);
  font-size: 14px; line-height: 20px; border-left: 4px solid; }
.callout.warn { background: var(--warn-bg); border-color: var(--warn); color: var(--warn-dark); }
.callout.info { background: var(--primary-lightest); border-color: var(--primary); color: var(--primary-darker); }
.callout.ok { background: var(--accent-lightest); border-color: var(--accent); color: var(--accent-dark); }
.spinner { width: 16px; height: 16px; border: 2px solid var(--border); border-top-color: var(--primary);
  border-radius: 50%; animation: spin .8s linear infinite; flex: none; }
@keyframes spin { to { transform: rotate(360deg); } }
/* Dark viewports for image data */
.viewport { background: var(--viewer-bg); border-radius: var(--radius-md); overflow: hidden;
  color: var(--viewer-fg); position: relative; }
.vp-bar { display: flex; align-items: center; gap: 16px; padding: 8px 14px; font-size: 13px;
  border-top: 1px solid rgba(255,255,255,.08); font-variant-numeric: tabular-nums; color: var(--viewer-dim); }
.vp-bar b { color: #fff; font-weight: 500; }
.vp-bar .rec { color: var(--viewer-rec); font-weight: 600; }
.toolbar { display: flex; align-items: center; gap: 8px; padding: 8px 10px;
  border-bottom: 1px solid rgba(255,255,255,.08); }
.toolbar .tb { height: 32px; padding: 0 12px; border-radius: var(--radius-sm); border: 1px solid rgba(255,255,255,.15);
  background: transparent; color: var(--viewer-fg); font: 500 14px/20px var(--font); cursor: pointer;
  display: inline-flex; align-items: center; gap: 6px; white-space: nowrap; }
.toolbar > span { white-space: nowrap; }
.toolbar .tb svg { width: 16px; height: 16px; }
.toolbar .tb:hover { background: rgba(255,255,255,.08); }
.toolbar .tb.on { background: var(--viewer-on); border-color: var(--viewer-on); color: #fff; }
.toolbar .tb.rec.on { background: var(--danger); border-color: var(--danger); }
.toolbar .sep { width: 1px; height: 20px; background: rgba(255,255,255,.15); margin: 0 4px; }
/* KPI tiles */
.tiles { display: grid; grid-template-columns: repeat(auto-fill, minmax(210px, 1fr)); gap: 16px; }
.tile { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-md);
  padding: 14px 16px 10px; }
.tile .lbl { font-size: 12px; font-weight: 600; letter-spacing: .06em; text-transform: uppercase;
  color: var(--muted); display: flex; justify-content: space-between; align-items: center; }
.tile .val { font-size: 28px; line-height: 36px; font-weight: 600; color: var(--heading);
  font-variant-numeric: tabular-nums; margin-top: 4px; }
.tile .val small { font-size: 15px; font-weight: 500; color: var(--muted); margin-left: 4px; }
.tile img { width: 100%; height: 40px; display: block; margin-top: 6px; }
.tile.warn { border-color: var(--warn); box-shadow: inset 0 3px 0 var(--warn); }
.tile.err { border-color: var(--danger); box-shadow: inset 0 3px 0 var(--danger); }
.stat-strip { display: grid; grid-template-columns: repeat(4, 1fr); gap: 1px; background: var(--divider); }
.stat-strip > div { background: var(--surface); padding: 10px 16px; }
.stat-strip .k { font-size: 12px; color: var(--muted); text-transform: uppercase; letter-spacing: .06em;
  font-weight: 600; }
.stat-strip .v { font-size: 20px; font-weight: 600; color: var(--heading); font-variant-numeric: tabular-nums; }
.layout-sidebar > .statusbar { grid-column: 2; }
.statusbar { display: flex; gap: 24px; align-items: center; padding: 0 16px;
  border-top: 1px solid var(--border); background: var(--surface); font-size: 12px;
  color: var(--muted); }
.statusbar .right { margin-left: auto; }

/* Wordmark for themes without a logo */
.wordmark { display: flex; align-items: center; gap: 10px; color: var(--primary); font-size: 20px; white-space: nowrap;
  font-weight: 600; line-height: 26px; }
.wordmark svg { width: 30px; height: 30px; flex: none; }

/* Theme switcher in the header */
.theme-switch { display: flex; align-items: center; gap: 10px; font-size: 13px; color: var(--muted); }
.theme-switch .seg button { padding: 4px 12px; font-size: 13px; }

/* Layout helpers */
.at-row { display: flex; min-width: 0; }
.at-col { display: flex; flex-direction: column; min-width: 0; }
.at-grid { display: grid; }

/* Checkbox and radio */
.at-check, .at-radio { display: flex; align-items: center; gap: 10px; cursor: pointer; font-size: 15px;
  padding: 4px 0; color: var(--text); }
.at-box { width: 18px; height: 18px; border-radius: 3px; border: 2px solid var(--neutral); flex: none;
  display: flex; align-items: center; justify-content: center; color: transparent; font-size: 12px;
  font-weight: 700; transition: all .12s; }
.at-check.on .at-box { background: var(--primary); border-color: var(--primary); color: var(--on-primary); }
.at-dot { width: 18px; height: 18px; border-radius: 50%; border: 2px solid var(--neutral); flex: none;
  position: relative; transition: border-color .12s; }
.at-radio.on .at-dot { border-color: var(--primary); }
.at-radio.on .at-dot::after { content: ""; position: absolute; inset: 3px; border-radius: 50%;
  background: var(--primary); }
.at-radios.inline { display: flex; gap: 20px; flex-wrap: wrap; }

/* Number input */
.at-num { display: flex; align-items: stretch; height: 38px; border: 1px solid var(--border);
  border-radius: var(--radius-sm); background: var(--surface); overflow: hidden; }
.at-num:focus-within { border-color: var(--primary); box-shadow: 0 0 0 3px var(--primary-lightest); }
.at-num-field { flex: 1; min-width: 0; border: 0; outline: none; padding: 0 10px; font: 500 15px var(--font);
  color: var(--text); text-align: right; font-variant-numeric: tabular-nums; background: none;
  user-select: text; -webkit-user-select: text; }
.at-num-unit { display: flex; align-items: center; padding-right: 10px; color: var(--muted); font-size: 14px; }
.at-num-btn { width: 34px; border: 0; background: var(--surface-2); color: var(--primary); font-size: 18px;
  cursor: pointer; flex: none; }
.at-num-btn:hover { background: var(--primary-lightest); }

/* Tabs */
.at-tabbar { display: flex; gap: 4px; border-bottom: 1px solid var(--border); margin-bottom: 16px; }
.at-tab { border: 0; background: none; padding: 10px 14px; font: 500 15px var(--font); color: var(--muted);
  cursor: pointer; border-bottom: 2px solid transparent; margin-bottom: -1px; }
.at-tab:hover { color: var(--text); }
.at-tab.active { color: var(--primary); border-bottom-color: var(--primary); }
.at-pane.hidden { display: none; }

/* Modal */
.at-backdrop { position: fixed; inset: 0; z-index: 900; background: rgba(10, 20, 30, .45);
  display: flex; align-items: center; justify-content: center; opacity: 0; pointer-events: none;
  transition: opacity .15s; }
.at-backdrop.open { opacity: 1; pointer-events: auto; }
.at-modal { background: var(--surface); border-radius: var(--radius-lg); box-shadow: 0 20px 48px rgba(0,0,0,.25);
  transform: translateY(8px); transition: transform .15s; max-height: calc(100vh - 48px); display: flex;
  flex-direction: column; outline: none; }
.at-backdrop.open .at-modal { transform: none; }
.at-modal-head { display: flex; justify-content: space-between; align-items: center; padding: 16px 20px;
  font-size: 18px; font-weight: 600; color: var(--heading); border-bottom: 1px solid var(--divider); }
.at-modal-body { padding: 20px; overflow: auto; }
.at-modal-foot { display: flex; justify-content: flex-end; gap: 12px; padding: 14px 20px;
  border-top: 1px solid var(--divider); }
.at-x { border: 0; background: none; font-size: 24px; line-height: 1; color: var(--muted); cursor: pointer; }

/* Tooltip */
.at-tip { position: relative; display: inline-flex; }
.at-tip::after { content: attr(data-tip); position: absolute; left: 50%; bottom: calc(100% + 8px);
  transform: translateX(-50%) translateY(4px); background: var(--heading); color: var(--surface); font-size: 13px;
  line-height: 18px; padding: 5px 9px; border-radius: var(--radius-sm); white-space: nowrap; opacity: 0;
  pointer-events: none; transition: all .12s; z-index: 950; }
.at-tip.bottom::after { bottom: auto; top: calc(100% + 8px); transform: translateX(-50%) translateY(-4px); }
.at-tip:hover::after { opacity: 1; transform: translateX(-50%); }

/* Toasts */
.at-toasts { position: fixed; right: 24px; bottom: 40px; z-index: 1000; display: flex; flex-direction: column;
  gap: 10px; pointer-events: none; }
.at-toasts > div { display: flex; flex-direction: column; gap: 10px; align-items: flex-end; }
.at-toast { min-width: 240px; max-width: 420px; padding: 12px 16px; border-radius: var(--radius-md);
  background: var(--surface); box-shadow: 0 8px 24px rgba(0,0,0,.18); border-left: 4px solid var(--primary);
  font-size: 14px; color: var(--text); animation: at-in .2s ease-out; }
.at-toast.ok { border-left-color: var(--accent); }
.at-toast.warn { border-left-color: var(--warn); }
.at-toast.err { border-left-color: var(--danger); }
@keyframes at-in { from { opacity: 0; transform: translateY(8px); } }

/* Widget contract: disabled wrapper and validation */
.at-w { display: contents; }
.at-disabled { pointer-events: none; }
.at-disabled > * { opacity: .45; filter: grayscale(.4); }
.field-error { font-size: 12px; line-height: 16px; color: var(--danger); margin-top: 4px; font-weight: 500; }
.field.invalid .input, .field.invalid .at-num { border-color: var(--danger); }
.field.invalid .input:focus { box-shadow: 0 0 0 3px var(--danger-bg); }

/* Light / dark toggle in the header */
.mode-toggle { width: 36px; height: 32px; border: 1px solid var(--border); border-radius: var(--radius-sm);
  background: var(--surface); color: var(--text-2); cursor: pointer; display: inline-flex;
  align-items: center; justify-content: center; }
.mode-toggle:hover { background: var(--surface-2); }
.mode-toggle svg { width: 18px; height: 18px; }

/* Menus */
.at-menu { position: relative; display: inline-block; outline: none; }
.at-menu-btn { display: inline-flex; align-items: center; gap: 8px; height: 32px; padding: 0 10px;
  border: 1px solid var(--border); border-radius: var(--radius-sm); background: var(--surface);
  color: var(--text); font: 500 14px var(--font); cursor: pointer; }
.at-menu-btn svg { width: 16px; height: 16px; }
.at-menu-btn .at-caret { font-size: 10px; color: var(--muted); }
.at-menu-list { position: absolute; top: calc(100% + 4px); left: 0; min-width: 220px; z-index: 800;
  background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-md);
  box-shadow: 0 10px 28px rgba(0,0,0,.16); padding: 4px; display: none; }
.at-menu:focus-within .at-menu-list { display: block; }
.at-menu-item { display: flex; justify-content: space-between; gap: 24px; width: 100%; border: 0;
  background: none; padding: 7px 10px; border-radius: var(--radius-sm); font: 400 14px var(--font);
  color: var(--text); cursor: pointer; text-align: left; }
.at-menu-item:hover { background: var(--primary-lightest); color: var(--primary-darker); }
.at-menu-sep { height: 1px; background: var(--divider); margin: 4px 6px; }
.at-kbd { color: var(--muted); font-size: 12px; font-variant-numeric: tabular-nums; }
.header > .at-row, .header > .row { flex: none; }
.at-pre { margin: 0; padding: 10px 12px; background: var(--surface-2); border: 1px solid var(--divider);
  border-radius: var(--radius-sm); font: 12px/18px ui-monospace, Menlo, monospace; color: var(--text);
  max-height: 220px; overflow: auto; white-space: pre-wrap; user-select: text; -webkit-user-select: text; }

/* Data table */
.at-datatable { display: flex; flex-direction: column; min-width: 0; }
.at-table-search { padding: 0 0 10px; }
.at-table-scroll { overflow: auto; border: 1px solid var(--border); border-radius: var(--radius-sm); }
.at-table th, .at-table td { white-space: nowrap; }
.at-table th.sortable { cursor: pointer; user-select: none; }
.at-table th.sortable:hover { color: var(--text); }
.at-sort { color: var(--primary); font-size: 10px; }
.at-table .al-right { text-align: right; }
.at-table .al-center { text-align: center; }
.at-empty-row { text-align: center; color: var(--muted); padding: 24px !important; }
.at-table-foot { font-size: 12px; color: var(--muted); padding: 6px 2px 0; }

/* Tree */
.at-tree { font-size: 14px; padding: 4px 0; }
.at-trow { display: flex; align-items: center; gap: 6px; padding: 5px 10px; cursor: pointer;
  border-left: 3px solid transparent; white-space: nowrap; color: var(--text); }
.at-trow:hover { background: var(--surface-2); }
.at-trow.sel { background: var(--primary-lightest); border-left-color: var(--primary); color: var(--primary-darker);
  font-weight: 500; }
.at-trow svg { width: 16px; height: 16px; color: var(--primary); flex: none; }
.at-tcaret { width: 14px; color: var(--muted); transition: transform .12s; display: inline-block; flex: none;
  text-align: center; }
.at-caret-sp { width: 14px; flex: none; }
.at-tnode.closed > .at-trow .at-tcaret { transform: rotate(-90deg); }
.at-tnode.closed > .at-tkids { display: none; }
.at-tlabel { overflow: hidden; text-overflow: ellipsis; }
.at-tbadge { margin-left: auto; color: var(--muted); font-size: 12px; padding-left: 12px; }

/* Accordion */
.at-accordion { border: 1px solid var(--border); border-radius: var(--radius-md); overflow: hidden; }
.at-acc + .at-acc { border-top: 1px solid var(--divider); }
.at-acc summary { list-style: none; display: flex; justify-content: space-between; align-items: center;
  padding: 12px 16px; cursor: pointer; font-weight: 500; color: var(--heading); background: var(--surface); }
.at-acc summary::-webkit-details-marker { display: none; }
.at-acc summary:hover { background: var(--surface-2); }
.at-acc-caret { color: var(--muted); transition: transform .15s; transform: rotate(-90deg); }
.at-acc[open] .at-acc-caret { transform: none; }
.at-acc-body { padding: 4px 16px 16px; background: var(--surface); }

/* Splitter */
.at-split { display: flex; min-height: 0; min-width: 0; }
.at-split.v { flex-direction: column; }
.at-split > .at-pane1 { flex: 0 0 auto; min-width: 0; min-height: 0; overflow: auto; }
.at-split > .at-pane2 { flex: 1 1 0; min-width: 0; min-height: 0; overflow: auto; }
.at-gutter { flex: none; background: var(--divider); position: relative; touch-action: none; }
.at-split.h > .at-gutter { width: 6px; cursor: col-resize; margin: 0 6px; border-radius: 3px; }
.at-split.v > .at-gutter { height: 6px; cursor: row-resize; margin: 6px 0; border-radius: 3px; }
.at-gutter:hover, .at-split.dragging > .at-gutter { background: var(--primary-light); }
.at-split.dragging { user-select: none; }
.at-split.dragging iframe, .at-split.dragging canvas { pointer-events: none; }

/* Context menu */
.at-ctx { position: fixed; display: none; }
.at-ctx.open { display: block; }
.at-ctx-host { display: contents; }

/* Instruments */
.at-unit { font-size: .6em; color: var(--muted); margin-left: 4px; font-weight: 500; }
.at-inst-label { font-size: 12px; font-weight: 600; letter-spacing: .06em; text-transform: uppercase;
  color: var(--muted); text-align: center; margin-top: 2px; }
.at-knob { display: inline-flex; flex-direction: column; align-items: center; cursor: ns-resize;
  touch-action: none; user-select: none; }
.at-knob svg { display: block; overflow: visible; }
.at-knob-val { font-size: 18px; font-weight: 600; color: var(--heading); font-variant-numeric: tabular-nums;
  margin-top: -6px; }
.at-gauge { display: inline-flex; flex-direction: column; align-items: center; }
.at-g-val { font-size: 24px; font-weight: 600; color: var(--heading); font-variant-numeric: tabular-nums;
  margin-top: -18px; }
.at-g-val.warn { color: var(--warn-dark); } .at-g-val.alarm { color: var(--danger); }
.at-lamp { display: inline-flex; align-items: center; gap: 10px; font-size: 14px; color: var(--text); }
.at-lamp-dot { width: 14px; height: 14px; border-radius: 50%; flex: none; background: var(--neutral); }
.at-lamp-dot.ok { background: var(--accent); box-shadow: 0 0 0 4px var(--accent-lightest), 0 0 8px var(--accent); }
.at-lamp-dot.warn { background: var(--warn); box-shadow: 0 0 0 4px var(--warn-bg), 0 0 8px var(--warn); }
.at-lamp-dot.err { background: var(--danger); box-shadow: 0 0 0 4px var(--danger-bg), 0 0 10px var(--danger);
  animation: at-blink 1s steps(2, start) infinite; }
.at-lamp-dot.info { background: var(--primary); box-shadow: 0 0 0 4px var(--primary-lightest); }
@keyframes at-blink { to { opacity: .25; } }
.at-readout { background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius-md);
  padding: 12px 16px 10px; min-width: 160px; }
.at-readout.warn { border-color: var(--warn); box-shadow: inset 0 3px 0 var(--warn); }
.at-readout.alarm { border-color: var(--danger); box-shadow: inset 0 3px 0 var(--danger); }
.at-ro-label { font-size: 12px; font-weight: 600; letter-spacing: .06em; text-transform: uppercase; color: var(--muted); }
.at-ro-val { font-size: 34px; line-height: 42px; font-weight: 600; color: var(--heading);
  font-variant-numeric: tabular-nums; }
.at-readout.alarm .at-ro-val { color: var(--danger); }
.at-ro-spark { width: 100%; height: 32px; display: block; margin-top: 4px; opacity: .8; }
.at-levelmeter { display: inline-flex; flex-direction: column; align-items: center; gap: 6px; }
.at-lm-bar { background: var(--divider); border-radius: 4px; overflow: hidden; position: relative; }
.at-levelmeter.v .at-lm-bar { width: 18px; display: flex; flex-direction: column; justify-content: flex-end; }
.at-levelmeter.h .at-lm-bar { height: 14px; }
.at-lm-fill { transition: height .2s, width .2s; background-position: bottom left; }
.at-levelmeter.v .at-lm-fill { width: 100%; }
.at-levelmeter.h .at-lm-fill { height: 100%; }

/* Oscilloscope */
.at-scope .toolbar { flex-wrap: wrap; }
.at-scope-lbl { font-size: 12px; color: var(--viewer-dim); margin: 0 2px 0 8px; }
.at-scope-sel { width: auto; padding: 3px 26px 3px 8px; font-size: 13px; background-color: transparent;
  color: var(--viewer-fg); border-color: rgba(255,255,255,.18); }
.at-scope input[type=range] { background: rgba(255,255,255,.18); }

/* Wizard */
.at-wizard { display: grid; grid-template-columns: 260px minmax(0, 1fr); gap: 20px; align-items: start; }
.at-steps { padding: 8px 0; }
.at-step { display: flex; gap: 12px; padding: 10px 16px; cursor: pointer; position: relative; }
.at-step:not(:last-child)::after { content: ""; position: absolute; left: 31px; top: 42px; bottom: -6px;
  width: 2px; background: var(--divider); }
.at-step.done:not(:last-child)::after { background: var(--accent-light); }
.at-step .num { width: 32px; height: 32px; border-radius: 50%; flex: none; display: flex; align-items: center;
  justify-content: center; font-weight: 600; font-size: 14px; border: 2px solid var(--border);
  color: var(--muted); background: var(--surface); z-index: 1; }
.at-step.done .num { background: var(--accent); border-color: var(--accent); color: var(--on-accent); }
.at-step.current .num { border-color: var(--primary); color: var(--primary); box-shadow: 0 0 0 4px var(--primary-lightest); }
.at-step.current { background: var(--primary-lightest); }
.at-step .st { font-size: 14px; font-weight: 500; color: var(--heading); line-height: 18px; margin-top: 2px; }
.at-step .ss { font-size: 12px; color: var(--muted); line-height: 16px; }
.at-step.locked { cursor: default; } .at-step.locked .st { color: var(--muted); }
.at-wizard-foot { display: flex; align-items: center; gap: 12px; padding: 14px 20px; border-top: 1px solid var(--divider); }

/* Sortable list */
.at-sortable { display: flex; flex-direction: column; gap: 6px; }
.at-sort-item { display: flex; align-items: center; gap: 10px; padding: 8px 12px; background: var(--surface);
  border: 1px solid var(--border); border-radius: var(--radius-md); transition: transform .15s; }
.at-sort-item.dragging { transition: none; z-index: 5; position: relative; box-shadow: 0 8px 20px rgba(0,0,0,.18);
  border-color: var(--primary-light); }
.at-sort-handle { cursor: grab; color: var(--muted); font-size: 16px; touch-action: none; user-select: none; padding: 0 2px; }
.at-sort-item.dragging .at-sort-handle { cursor: grabbing; }
.at-narrow { max-width: 560px; }

/* Compact header (topnav, single) */
.header.compact { height: auto; min-height: 76px; padding: 12px 32px; }
.header.compact h1 { font-size: 22px; line-height: 28px; margin: 0; }
.header.compact .crumbs { display: none; }
.header.compact .lede { font-size: 14px; }
.header .at-menus { display: flex; gap: 4px; }

/* Top navigation */
.topnav { height: 56px; flex: none; display: flex; align-items: center; gap: 20px; padding: 0 24px;
  background: var(--surface); border-bottom: 1px solid var(--border); }
.tn-logo { display: flex; align-items: center; }
.tn-logo .logo { max-height: 38px; width: auto; max-width: 180px; }
.tn-logo .wordmark { font-size: 18px; }
.tn-logo .wordmark svg { width: 24px; height: 24px; }
.tn-links { display: flex; gap: 2px; height: 100%; }
.tn-item { display: flex; align-items: center; gap: 8px; padding: 0 12px; cursor: pointer; font-size: 15px;
  color: var(--text-2); border-bottom: 2px solid transparent; white-space: nowrap; }
.tn-item svg { width: 17px; height: 17px; }
.tn-item:hover { color: var(--heading); background: var(--surface-2); }
.tn-item.active { color: var(--primary); border-bottom-color: var(--primary); font-weight: 500; }

/* Menu bar, toolbar and page tabs (classic desktop program) */
.menubar { height: 36px; flex: none; display: flex; align-items: center; gap: 2px; padding: 0 8px;
  background: var(--surface-2); border-bottom: 1px solid var(--border); }
.menubar .mb-title { font-weight: 600; color: var(--heading); padding: 0 12px 0 6px; font-size: 14px; }
.menubar .at-menu-btn { border-color: transparent; background: transparent; height: 28px; font-weight: 400; }
.menubar .at-menu-btn:hover, .menubar .at-menu:focus-within .at-menu-btn { background: var(--surface); border-color: var(--border); }
.menubar .at-menu-btn .at-caret { display: none; }
.menubar .theme-switch .seg button { padding: 2px 10px; font-size: 12px; }
.menubar .mode-toggle { height: 26px; width: 30px; }
.at-apptoolbar { flex: none; display: flex; align-items: center; gap: 6px; padding: 6px 12px;
  background: var(--surface); border-bottom: 1px solid var(--border); }
.at-apptoolbar .btn { height: 32px; font-size: 14px; padding: 4px 10px; }
.mb-tabs { flex: none; display: flex; gap: 2px; padding: 4px 12px 0; background: var(--surface);
  border-bottom: 1px solid var(--border); }
.mb-tab { display: inline-flex; align-items: center; gap: 7px; border: 1px solid transparent; border-bottom: 0;
  background: none; padding: 6px 14px; font: 400 14px var(--font); color: var(--text-2); cursor: pointer;
  border-radius: var(--radius-md) var(--radius-md) 0 0; margin-bottom: -1px; }
.mb-tab svg { width: 15px; height: 15px; }
.mb-tab:hover { color: var(--heading); }
.mb-tab.active { background: var(--surface-2); border-color: var(--border); color: var(--heading); font-weight: 500; }
.layout-menubar > .main > .content { padding: 20px 24px 24px; }

.at-menus { display: flex; gap: 4px; align-items: center; }
.switcher { flex: none; gap: 10px; }
select.input.compact-select { width: auto; height: 30px; padding: 0 28px 0 10px; font-size: 13px; line-height: 28px; }
.menubar select.input.compact-select { height: 26px; line-height: 24px; font-size: 12px; background-color: var(--surface); }
.topnav .tn-links { min-width: 0; overflow-x: auto; scrollbar-width: none; }
.topnav .tn-links::-webkit-scrollbar { display: none; }
"""
