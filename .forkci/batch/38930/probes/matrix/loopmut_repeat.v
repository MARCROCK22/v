module main


fn case_loopmut_repeat(round int) {
	mut v := 'r'.repeat(2)
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return v.len
		}
		check(cb() == 2, 1)
	}
}
