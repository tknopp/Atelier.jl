# Widget gallery: every Atelier widget on three pages, with all built-in themes.
#
#     julia --project=examples examples/gallery.jl            # native window
#     julia --project=examples examples/gallery.jl --browser  # http://127.0.0.1:8080

using Atelier, WGLMakie
using Atelier: DOM, Observable

function inputs(session, ctx)
    gain = Observable(12); freq = Observable(2.5); avg = Observable(4)
    lo, hi = Observable(20), Observable(80)
    mode = Observable("cont"); window = Observable("hann"); name = Observable("")
    filt = Observable(true); log = Observable(false); live = Observable(true)
    return grid(
        panel("Numbers", body(
            field("Gain", numberinput(session, gain; min = 0, max = 40, unit = "dB")),
            field("Drive frequency", numberinput(session, freq; min = 0.5, max = 25, step = 0.1, unit = "kHz")),
            field("Averages", slider(session, avg, 1:1:32); value = avg),
            field("Window", range_slider(session, lo, hi, 0:1:100); value = map((l, h) -> "$l – $h %", lo, hi)))),
        panel("Choices", body(
            field("Acquisition", segmented(mode, ["single" => "Single", "cont" => "Continuous", "trig" => "Triggered"]; block = true)),
            field("Window function", radio(window, ["rect" => "Rectangular", "hann" => "Hann", "flat" => "Flat top"])),
            field("Same value as drop-down", select(session, window, ["rect" => "Rectangular", "hann" => "Hann", "flat" => "Flat top"])))),
        panel("Toggles & text", body(
            column(checkbox(filt, "Low-pass filter"), checkbox(log, "Log to file"), switch(live, "Live preview"); gap = 6),
            field("Operator", textinput(name; placeholder = "Your name")),
            DOM.div(map((n, f) -> "Hello $(isempty(n) ? "…" : n), filter $(f ? "on" : "off")", name, filt);
                    class = "callout info")));
        minwidth = 300)
end

function containers(session, ctx)
    open = Observable(false); confirm = Observable(false); t = Toasts()
    on(_ -> toast!(t, "Measurement started"; kind = "ok"), confirm)
    on(confirm) do _
        open[] = false
    end
    say(kind, msg) = (o = Observable(false); on(_ -> toast!(t, msg; kind), o); o)
    return column(
        panel("Tabs", body(tabs([
            "Overview" => DOM.p("Panes stay in the page and are only hidden, so plots keep their state."),
            "Parameters" => kv([("Grid", "21³"), ("Averages", "10"), ("Duration", "8 min")]),
            "Log" => DOM.div(chip("done", "ok"), " ", chip("running", "info"), " ", chip("warning", "warn"), " ", chip("failed", "err"))]))),
        grid(
            panel("Dialog", body(row(button("Start measurement …", open; class = "btn primary", ic = :play)))),
            panel("Notifications", body(row(button("Info", say("info", "Calibration loaded")),
                                            button("Success", say("ok", "Scan finished")),
                                            button("Warning", say("warn", "Coil temperature 38 °C")),
                                            button("Error", say("err", "Interlock open")); wrap = true))),
            panel("Tooltips", body(row(hovertip(button("Hover me", Observable(false)), "Tooltips work on any element"),
                                       hovertip(DOM.span(icon(:warn); class = "ico"), "Below"; placement = "bottom"))));
            minwidth = 300),
        modal(open, "Start measurement", DOM.p("The robot moves through 9261 positions. This takes about 8 minutes."),
              DOM.div("Make sure the bore is empty."; class = "callout warn");
              actions = DOM.div(button("Cancel", open), button("Start", confirm; class = "btn primary"); class = "row")),
        toast_area(t); gap = 24)
end

function plots(session, ctx)
    T = ctx.theme[]
    k = Observable(3)
    fig = with_theme(makie_theme(T)) do
        f = Figure()
        ax = Axis(f[1, 1]; title = "Harmonics", xlabel = "t (ms)", ylabel = "V")
        for (i, a) in enumerate((1.0, 0.6, 0.35))
            lines!(ax, 0:0.01:4, map(k -> a .* sin.(i * k .* (0:0.01:4)), k); linewidth = 2)
        end
        f
    end
    img = with_theme(viewer_theme(T)) do
        f = Figure()
        ax = Axis(f[1, 1]; title = "Signed signal", aspect = DataAspect())
        heatmap!(ax, [sin(x / 6) * cos(y / 9) for x in 1:64, y in 1:64]; colormap = T.signal_colormap)
        f
    end
    return grid(
        panel("Makie on a light panel", body(field("k", slider(session, k, 1:1:8); value = k), figbox(fig; height = "320px"))),
        panel("Viewer theme", DOM.div(figbox(img; height = "380px"); class = "viewport")),
        panel("Without WebGL", body(column(
            (DOM.img(; src = sparkline_uri(cumsum(randn(60)); color = c), style = "width: 100%; height: 40px")
             for c in T.series[1:4])...))); minwidth = 340)
end

const GALLERY = AtelierApp([
        AtelierPage("inputs", "Widgets", "Inputs", "Numbers, choices, toggles and text, all bound to Observables.", :grid, inputs),
        AtelierPage("containers", "Widgets", "Containers", "Tabs, dialogs, notifications and tooltips.", :steps, containers),
        AtelierPage("plots", "Graphics", "Plots", "Makie figures and light-weight graphics follow the theme.", :wave, plots)];
    title = "Atelier", subtitle = "Widget gallery", themes = [theme_neutral(), theme_uzl(), theme_tuhh()],
    version = "Atelier v$(pkgversion(Atelier))")

if abspath(PROGRAM_FILE) == @__FILE__
    if "--browser" in ARGS
        server = serve(GALLERY; port = 8080)
        println("Gallery at http://127.0.0.1:8080")
        wait(server)
    else
        run_window(GALLERY)
    end
end
