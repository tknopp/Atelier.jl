# Apps and pages

```
AtelierApp                      one application
├── title, subtitle, layout, themes, css, status, header, menus, toolbar
└── pages::Vector{AtelierPage}
        AtelierPage(id, group, title, lede, icon, build)
                                └─ build(session, ctx) -> DOM
```

## The shell

`AtelierApp` provides the frame every page lives in: a sidebar with the pages grouped by
`group`, a header with breadcrumbs, title and the page's `lede`, the theme switcher and a status
bar. Each page is also reachable directly at `/<id>`.

![A page in the shell](../assets/screens/gallery-data.jpg)

## Layouts

The frame is chosen with `layout`; pages, themes and widgets stay the same.

```julia
AtelierApp(pages; title = "My Lab", layout = :menubar,
           menus   = (session, ctx) -> [menu("File", ["Open …" => open_file, "Save" => (save, "Mod+S")]),
                                        menu("Help", ["About" => about])],
           toolbar = (session, ctx) -> row(button("Run", run; ic = :play), button("Stop", stop; ic = :pause)))
```

| `:sidebar` | `:topnav` |
|:---:|:---:|
| ![](../assets/screens/layout-sidebar.jpg) | ![](../assets/screens/layout-topnav.jpg) |
| **`:menubar`** | **`:single`** |
| ![](../assets/screens/layout-menubar.jpg) | ![](../assets/screens/layout-single.jpg) |

- `:sidebar`: navigation column on the left, for instrument software with many views.
- `:topnav`: navigation bar at the top, as on a web site; menus sit in the title row.
- `:menubar`: the classic desktop program with menu bar, toolbar and page tabs. A *View* menu
  listing the pages is added before the last menu (usually *Help*).
- `:single`: one page without navigation, for tools and dashboards.

`ctx.layout` tells a page or the toolbar which frame it is in; `with_layout(app, :topnav)` gives
the same app in another frame. For demos, `layout_switch = true` adds buttons that reload the app
in another layout (`?layout=menubar` in the URL).

Without any frame, `atelier_style(theme)` brings the Atelier styles into an arbitrary Bonito app,
so that the widgets can be used on their own:

```julia
App() do session
    DOM.div(atelier_style(theme_uzl()), panel("Gain", body(knob(Observable(0.5)))))
end
```

## Building a page

`build(session, ctx)` runs whenever the page is shown and returns DOM: Atelier widgets, layout
helpers (`row`, `column`, `grid`, `panel`), Makie figures (`figbox`) or plain `DOM.div` and
friends from Bonito. It runs again when the theme changes, so that plots pick up the new colors.

## The context

`ctx::ViewContext` carries what a page needs beyond its own state:

| Field | Purpose |
|---|---|
| `ctx.store` | `Dict` for state that survives leaving the page and switching themes (logs, selections, wizard progress) |
| `ctx.theme[]` | the active `AtelierTheme`; `palette(ctx)` gives its colors |
| `ctx.goto` | `Observable` with the id of the shown page; set it to hand over to another page |
| `ctx.cleanup` | functions run when the page is left |
| `ctx.native` | `true` in a native window, `false` in a browser |
| `ctx.layout` | the frame: `:sidebar`, `:topnav`, `:menubar` or `:single` |

State created inside `build` is fresh every time the page is shown. Keep anything that should
persist in the store:

```julia
log = get!(() -> Observable(String[]), ctx.store, :log)
```

## Live data

`live_loop(f, session, ctx, dt)` calls `f()` every `dt` seconds while the page is shown and the
window is open. Update Observables in it; widgets and plots follow.

```julia
temp = Observable(24.0)
live_loop(session, ctx, 0.5) do
    temp[] = read_sensor()
end
gauge(temp; min = 15, max = 60, unit = "°C", warn = 38, alarm = 44)
```

## Header content

`AtelierApp(…; header = (session, ctx) -> DOM)` adds app-wide content to the header, for example
a `menu` and a `keymap` with shortcuts that work on every page.
