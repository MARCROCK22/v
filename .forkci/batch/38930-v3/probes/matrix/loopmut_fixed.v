module main


fn case_loopmut_fixed(round int) {
	mut v := ['a${round}', 'b${round}']!
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return v[1].len
		}
		check(cb() == 2, 1)
	}
}
