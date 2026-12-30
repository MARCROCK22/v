module main


fn case_y_view(round int) {
	text := 'r${round}'.to_owned()
	r := &text
	view := *r
	for _ in 0 .. 3 {
		cb := fn [view] () int {
			return view.len
		}
		check(cb() == 2, 1)
	}
	check(text == 'r${round}', 1)
}
