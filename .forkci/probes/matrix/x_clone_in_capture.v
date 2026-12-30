module main


fn case_x_clone_in_capture(round int) {
	text := 'r${round}'.to_owned()
	for _ in 0 .. 3 {
		copy := text.clone()
		cb := fn [copy] () int {
			return copy.len
		}
		check(cb() == 2, 1)
	}
	check(text == 'r${round}', 1)
}
