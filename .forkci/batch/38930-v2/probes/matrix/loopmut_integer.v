module main


fn case_loopmut_integer(round int) {
	mut v := 2
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return v
		}
		check(cb() == 2, 1)
	}
}
