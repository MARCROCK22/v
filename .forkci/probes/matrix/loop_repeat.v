module main


fn case_loop_repeat(round int) {
	v := 'r'.repeat(2)
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return v.len
		}
		check(cb() == 2, 1)
	}
}
