module main


fn case_loop_slice(round int) {
	v := mk(round)[0..1]
	for _ in 0 .. 3 {
		cb := fn [v] () int {
			return v.len
		}
		check(cb() == 1, 1)
	}
}
