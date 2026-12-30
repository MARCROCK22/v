module main


fn case_x_stored(round int) {
	text := 'r${round}'
	mut fs := []fn () int{}
	for _ in 0 .. 3 {
		fs << fn [text] () int {
			return text.len
		}
	}
	mut n := 0
	for f in fs {
		n += f()
	}
	check(n == 6 && text == 'r${round}', 1)
}
