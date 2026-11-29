using Test, Atelier, HTTP
using Atelier: Observable, TOKENS, logo_uri, font_face_css, DOM, Bonito

@testset "Atelier" begin
    @testset "themes" begin
        for t in (theme_neutral(), theme_uzl(), theme_tuhh())
            @test keys(t.palette) == TOKENS
            @test all(v -> occursin(r"^#[0-9A-Fa-f]{6}$", v), values(t.palette))
            @test length(css_vars(t)) == length(TOKENS) + 1
            @test length(t.signal_colormap) == 7
            @test logo_uri(t) === nothing
        end
        @test occursin("@font-face", font_face_css(theme_uzl()))
        @test isempty(font_face_css(theme_neutral()))
        @test_throws ErrorException AtelierTheme("x", "X"; palette = (primary = "#000000",),
                                                 series = String[], signal_colormap = String[])
        t = with_logo(theme_neutral(), joinpath(@__DIR__, "..", "assets", "fonts", "OFL-SourceSans3.md"))
        @test startswith(logo_uri(t), "data:image/png;base64,")
    end

    @testset "dark variants" begin
        @test Atelier.mix("#000000", "#FFFFFF", 0.5) == "#808080"
        @test Atelier.mix("#123456", "#ABCDEF", 0) == "#123456"
        for t in (theme_neutral(), theme_uzl(), theme_tuhh())
            d = dark(t)
            @test keys(d.palette) == TOKENS
            @test d.id == t.id * "-dark" && Atelier.isdark(d) && !Atelier.isdark(t)
            @test d.palette.surface != t.palette.surface
            @test d.palette.logo_bg == d.palette.surface                 # no logo: wordmark on dark
            @test dark(with_logo(t, "x.png")).palette.logo_bg == t.palette.logo_bg
        end
        @test theme_neutral().palette.on_primary == "#FFFFFF"
    end

    @testset "contract" begin
        x = Observable(3)
        err = validation(v -> v > 0 || "must be positive", x)
        err2 = validation(v -> iseven(v) ? nothing : "must be even", x)
        ok = allvalid(err, err2)
        @test err[] == "" && err2[] == "must be even" && !ok[]
        x[] = 4
        @test ok[]
        x[] = -2
        @test err[] == "must be positive" && !ok[]
        el = DOM.p("x")
        @test disable(el, false) === el
        @test disable(el, true) !== el
    end

    @testset "desktop helpers" begin
        @test Atelier.applescript_str("a \"b\" \\") == "\"a \\\"b\\\" \\\\\""
        @test Atelier.powershell_str("it's") == "'it''s'"
        label = shortcut_label("Mod+Shift+s")
        @test label == (Sys.isapple() ? "⌘⇧S" : "Ctrl+Shift+S")
        @test shortcut_label("Escape") == "Escape"
        @test Atelier.dialog_output(`false`) === nothing
        @test Atelier.dialog_output(`printf "a\n\nb\n"`) == ["a", "b"]
        if Sys.isapple()                 # the dialog scripts compile (running them would open dialogs)
            for script in (Atelier.mac_open_script("Open \"x\"", ["csv", "txt"], true),
                           Atelier.mac_open_script("Open", nothing, false),
                           Atelier.mac_folder_script("Folder"), Atelier.mac_save_script("Save", "a b.csv"))
                out = tempname() * ".scpt"
                @test success(pipeline(`osacompile -o $out -e $script`; stderr = devnull))
            end
        end
        f = FileData("x.csv", UInt8[1, 2, 3], nothing)
        @test occursin("3 bytes", sprint(show, f))
    end

    @testset "pages render" begin
        function all_widgets(session, ctx)
            P = palette(ctx)
            n = Observable(3); x = Observable(0.5); b = Observable(true); s = Observable("a")
            lo, hi = Observable(2), Observable(5); open = Observable(false); t = Toasts()
            toast!(t, "hello"; seconds = 0.1)
            locked = Observable(true)
            return column(
                field("validated", textinput(s; disabled = locked); error = validation(v -> v == "a" || "not a", s)),
                row(slider(session, n, 1:1:8; disabled = true), range_slider(session, lo, hi, 0:1:10), wrap = true),
                grid(numberinput(session, x; min = 0, max = 1, step = 0.1, unit = "V"),
                     numberinput(session, n; min = 1, max = 8), checkbox(b, "on"),
                     radio(s, ["a" => "A", "b" => "B"]; inline = true),
                     segmented(s, ["a" => "A", "b" => "B"]), switch(b, "switch"),
                     select(s, ["a" => "A", "b" => "B"]), textinput(s), progressbar(x); cols = 3),
                tabs(["One" => panel("p", body(kv([("k", "v")]), chip("ok", "ok"))), "Two" => DOM.p("two")]),
                hovertip(button("Open", open), "tip"), modal(open, "Title", DOM.p("body")),
                DOM.img(; src = sparkline_uri(rand(20); color = P.primary)),
                DOM.img(; src = bmp_datauri(rand(8, 8))), toast_area(t),
                keymap(session, "Mod+S" => open, "Escape" => () -> nothing),
                menu("File", ["Open" => (open, "Mod+O"), :sep, "Quit" => () -> nothing]),
                openbutton(session, ctx, "Open", f -> nothing; types = ["csv"], multiple = true),
                savebutton(session, ctx, "Save", () -> ("a.txt", "hello")),
                splitter(tree([TreeNode("a", "A"; badge = 2, children = [TreeNode("b", "B"; icon = :file)])], s;
                              collapsed = ["a"]),
                         datatable(Observable([(x = i, y = string(i)) for i in 1:20]),
                                   [Column("X", r -> r.x; align = :right), Column("Y", r -> r.y; sortable = false)];
                                   menu_items = r -> ["Show" => () -> nothing], limit = 5);
                         direction = :vertical, height = 400),
                accordion(["One" => DOM.p("1"), "Two" => DOM.p("2")]; exclusive = true, open = ["One"]),
                contextmenu(DOM.span("right-click"), ["A" => () -> nothing, :sep, "B" => () -> nothing]))
        end
        app = AtelierApp([AtelierPage("w", "Test", "Widgets", "All widgets.", :grid, all_widgets),
                          AtelierPage("e", "Test", "Error", "Fails.", :warn, (s, c) -> error("boom"))];
                         title = "Test", themes = [theme_neutral(), dark(theme_uzl()), theme_tuhh()],
                         header = (session, ctx) -> menu("App", ["About" => () -> nothing]))
        for native in (false, true)
            server = serve(app; port = Atelier.free_port(), native)
            try
                for path in ("/", "/w", "/e")
                    r = HTTP.get(Bonito.online_url(server, path))
                    @test r.status == 200
                    @test occursin("This view failed to load", String(r.body)) == (path == "/e")
                end
            finally
                close(server)
            end
        end
    end
end
