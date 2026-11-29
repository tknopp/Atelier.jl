# App shell: sidebar navigation with grouped pages, header, status bar, theme switcher, one
# route per page, and a native window through Webviews.

"""
    AtelierPage(id, group, title, lede, icon, build)

One view of a `AtelierApp`. `build(session, ctx::ViewContext)` returns its DOM; it runs again
whenever the page is shown or the theme changes.
"""
struct AtelierPage
    id::String
    group::String
    title::String
    lede::String
    icon::Symbol
    build::Function
end

"""
Per-window state handed to every page.

- `store`: state that survives switching pages and themes (logs, selections, wizard progress)
- `cleanup`: callbacks run when the current view is left (stops live loops)
- `goto`: id of the page to show; pages may set it to hand over to another page
- `theme`: active theme; read it while building (`palette(ctx)`, `makie_theme(ctx.theme[])`)
- `native`: true in a native window (`run_window`), false in a browser; decides between system
  dialogs and upload/download
"""
struct ViewContext
    store::Dict{Symbol, Any}
    cleanup::Vector{Function}
    goto::Observable{String}
    theme::Observable{AtelierTheme}
    native::Bool
end

"""Color tokens of the active theme."""
palette(ctx::ViewContext) = ctx.theme[].palette

"""Flag that turns false when the view is left; live loops poll it."""
function live_flag(ctx::ViewContext)
    alive = Ref(true)
    push!(ctx.cleanup, () -> alive[] = false)
    return alive
end

generating_output() = ccall(:jl_generating_output, Cint, ()) == 1

"""Run `f()` every `dt` seconds while the view is shown and the window is open."""
function live_loop(f, session, ctx::ViewContext, dt)
    alive = live_flag(ctx)
    generating_output() && return alive          # no background tasks while precompiling
    @async begin
        Bonito.wait_for_ready(session; timeout = 60) == :success || return
        while alive[] && isopen(session)
            try
                f()
            catch e
                @error "live update failed" exception = (e, catch_backtrace())
                break
            end
            sleep(dt)
        end
    end
    return alive
end

"""
    AtelierApp(pages; title, subtitle = "", themes = [theme_neutral()], dark_mode = true,
               css = "", status = "", version = "", header = nothing)

- `themes`: the first one is active at start; with more than one, the header shows a switcher
- `dark_mode`: show a light/dark toggle; the dark variants are derived with `dark(theme)`
- `css`: additional page CSS of the app, may use the theme variables (`var(--primary)` …)
- `status`: text in the sidebar foot, e.g. the connected device
- `header`: optional `(session, ctx) -> DOM` shown in the header, e.g. menus and a `keymap`
  with app-wide shortcuts
"""
struct AtelierApp
    pages::Vector{AtelierPage}
    title::String
    subtitle::String
    themes::Vector{AtelierTheme}
    dark_mode::Bool
    css::String
    status::String
    version::String
    header::Union{Nothing, Function}
end

AtelierApp(pages; title, subtitle = "", themes = [theme_neutral()], dark_mode = true, css = "",
           status = "", version = "", header = nothing) =
    AtelierApp(collect(AtelierPage, pages), title, subtitle, collect(AtelierTheme, themes), dark_mode,
               css, status, version, header)

page(app::AtelierApp, id) = app.pages[something(findfirst(p -> p.id == id, app.pages), 1)]

function nav_item(p::AtelierPage, current::Observable{String})
    return DOM.div(icon(p.icon), DOM.span(p.title);
        class = map(c -> c == p.id ? "nav-item active" : "nav-item", current),
        onclick = js"event => $(current).notify($(p.id))")
end

function sidebar(app::AtelierApp, current, theme)
    groups = unique(p.group for p in app.pages)
    nav = [DOM.div(DOM.div(g; class = "nav-section"),
                   (nav_item(p, current) for p in app.pages if p.group == g)...) for g in groups]
    logo = map(theme) do t
        uri = logo_uri(t)
        uri === nothing ? DOM.div(icon(:wave), DOM.span(app.title); class = "wordmark") :
                          DOM.img(; src = uri, alt = t.label, class = "logo")
    end
    return DOM.div(
        DOM.div(logo; class = "logo-box"),
        DOM.div(DOM.div(app.title; class = "brand-title"),
                DOM.div(app.subtitle; class = "brand-sub"); class = "brand"),
        nav...,
        DOM.div(; class = "spacer"),
        isempty(app.status) ? DOM.span() : DOM.div(DOM.span(; class = "dot"), app.status; class = "device");
        class = "sidebar")
end

"""The `Bonito.App` of a `AtelierApp`, starting on page `start`."""
function app_view(app::AtelierApp, start = first(app.pages).id; native = false)
    return App(title = app.title) do session
        theme_id = Observable(first(app.themes).id)
        darkmode = Observable(false)
        variants = Dict((t.id, d) => d ? dark(t) : t for t in app.themes for d in (false, true))
        theme = map((id, d) -> variants[(id, d)], theme_id, darkmode)
        ctx = ViewContext(Dict{Symbol, Any}(), Function[], Observable(page(app, start).id), theme, native)
        current = ctx.goto
        content = map(current, theme) do id, _
            foreach(f -> f(), ctx.cleanup)
            empty!(ctx.cleanup)
            p = page(app, id)
            try
                p.build(session, ctx)
            catch e
                @error "building page $id failed" exception = (e, catch_backtrace())
                DOM.div(DOM.div("This view failed to load: $(sprint(showerror, e))"; class = "callout warn"))
            end
        end
        on(session.on_close) do _
            foreach(f -> f(), ctx.cleanup)
        end
        # Escape closes the topmost open modal, wherever the focus is.
        evaljs(session, js"""document.addEventListener('keydown', e => {
            if (e.key !== 'Escape') return;
            const open = document.querySelectorAll('.at-backdrop.open');
            if (open.length) { e.preventDefault(); open[open.length - 1].querySelector('.at-x').click(); } })""")
        # Inline variables on <html> override the :root defaults of the first theme.
        onjs(session, map(t -> [[k, v] for (k, v) in css_vars(t)], theme),
             js"vars => { const s = document.documentElement.style; for (const [k, v] of vars) s.setProperty(k, v); }")

        pg = map(id -> page(app, id), current)
        toggle = !app.dark_mode ? DOM.span() :
            DOM.button(map(d -> d ? icon(:sun) : icon(:moon), darkmode); class = "mode-toggle",
                       title = "Light / dark", onclick = js"event => $(darkmode).notify(!$(darkmode).value)")
        switcher = DOM.div(length(app.themes) < 2 ? DOM.span() :
                               DOM.span(DOM.span("Theme"), segmented(theme_id, [t.id => t.label for t in app.themes]);
                                        class = "theme-switch"),
                           toggle; class = "row")
        extra = app.header === nothing ? DOM.span() : app.header(session, ctx)
        header = DOM.div(
            DOM.div(DOM.div(map(p -> p.group, pg), DOM.span("/"), map(p -> p.title, pg); class = "crumbs"),
                    DOM.h1(map(p -> p.title, pg)),
                    DOM.p(map(p -> p.lede, pg); class = "lede"); class = "titles"),
            extra, switcher; class = "header")
        statusbar = DOM.div(DOM.span("Backend: Julia $(Base.VERSION)"), DOM.span(map(p -> p.title, pg)),
                            DOM.span(app.version; class = "right"); class = "statusbar")
        css = join((font_face_css(t) for t in app.themes), "\n") * "\n" *
              css_root(first(app.themes)) * "\n" * KIT_CSS * "\n" * app.css
        return DOM.div(
            DOM.style(css),
            DOM.div(sidebar(app, current, theme),
                    DOM.div(header, DOM.div(content; class = "content"); class = "main"),
                    statusbar; class = "app"))
    end
end

"""
Server with the app at `/` and each page directly at `/<id>`. `native = true` tells the pages
that a native window shows them (system dialogs instead of upload/download).
"""
function serve(app::AtelierApp; host = "127.0.0.1", port = 8080, native = false)
    server = Bonito.Server(app_view(app; native), host, port)
    for p in app.pages
        Bonito.route!(server, "/" * p.id => app_view(app, p.id; native))
    end
    return server
end

function free_port()
    port, sock = listenany(ip"127.0.0.1", 49152)
    close(sock)
    return Int(port)
end

"""Open the app in a native window (system web view); blocks until the window is closed."""
function run_window(app::AtelierApp; size = (1440, 900))
    server = serve(app; port = free_port(), native = true)
    try
        win = Webview(size; title = app.title)
        navigate!(win, Bonito.online_url(server, "/"))
        run(win)
    finally
        close(server)
    end
    return nothing
end
