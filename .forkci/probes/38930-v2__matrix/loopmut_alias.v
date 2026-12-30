module main


fn case_loopmut_alias(round int) {
	mut v := Text('r${round}')
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return v.len
		}
		check(cb() == 2, 1)
	}
}
