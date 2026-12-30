module main


fn case_z_smartcast(round int) {
	v := Value('s${round}')
	if v is string {
		for _ in 0 .. 3 {
			cb := fn [v] () int {
				return v.len
			}
			check(cb() == 2, 1)
		}
	}
}
