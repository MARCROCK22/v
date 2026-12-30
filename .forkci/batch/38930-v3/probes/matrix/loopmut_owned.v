module main


fn case_loopmut_owned(round int) {
	mut v := 'r${round}'.to_owned()
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return v.len
		}
		check(cb() == 2, 1)
	}
}
