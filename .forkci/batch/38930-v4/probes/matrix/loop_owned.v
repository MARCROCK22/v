module main


fn case_loop_owned(round int) {
	v := 'r${round}'.to_owned()
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return v.len
		}
		check(cb() == 2, 1)
	}
}
