module main


fn case_once_slice(round int) {
	v := mk(round)[0..1]
	cb := fn [v] () int {
		return v.len
	}
	check(cb() == 1, 1)
}
