module main


fn case_x_guard(round int) {
	m := {
		'k': 'v${round}'
	}
	if text := m['k'] {
		for _ in 0 .. 3 {
			cb := fn [text] () int {
				return text.len
			}
			check(cb() == 2, 1)
		}
	}
	check(m['k'] == 'v${round}', 1)
}
