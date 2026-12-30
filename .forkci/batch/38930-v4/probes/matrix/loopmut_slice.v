module main


fn case_loopmut_slice(round int) {
	mut v := mk(round)[0..1]
	for _ in 0 .. 3 {
		cb := fn [mut v] () int {
			return v.len
		}
		check(cb() == 1, 1)
	}
}
