module main


fn case_twice_slice(round int) {
	v := mk(round)[0..1]
	a := fn [v] () int {
		return v.len
	}
	b := fn [v] () int {
		return v.len
	}
	check(a() + b() == 2 * 1, 1)
}
