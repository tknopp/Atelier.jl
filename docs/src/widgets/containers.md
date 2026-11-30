# Layout and containers

![Tabs, dialog, notifications and tooltips](../assets/screens/gallery-containers.jpg)

```julia
column(
    row(button("A", a), button("B", b); gap = 8),
    grid(panel("One", body(…)), panel("Two", body(…)); minwidth = 300),
    tabs(["Overview" => DOM.p("…"), "Log" => log_view]),
    accordion(["Summary" => kv([("Grid", "21³")]), "Notes" => notes]),
    splitter(left, right; initial = 0.3))
```

A dialog is shown while its Observable is true; notifications go through a `Toasts` queue:

```julia
open = Observable(false); t = Toasts()
button("Start …", open)
modal(open, "Start measurement", DOM.p("This takes 8 minutes.");
      actions = button("Start", start; class = "at-btn primary"))
on(_ -> toast!(t, "Measurement started"; kind = "ok"), start)
toast_area(t)
```

![A dialog](../assets/screens/containers-modal.jpg)

```@docs
row
column
grid
panel
body
field
kv
chip
tabs
accordion
splitter
modal
hovertip
Toasts
toast!
toast_area
```
