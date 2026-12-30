module main


fn case_loop_integer(round int) {
	v := 2
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return v
		}
		check(cb() == 2, 1)
	}
}
