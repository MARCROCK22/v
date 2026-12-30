module main


fn case_twice_sumstr(round int) {
	v := Value('s${round}')
	a := fn [v] () int {
		return (v as string).len
	}
	b := fn [v] () int {
		return (v as string).len
	}
	check(a() + b() == 2 * 2, 1)
}
