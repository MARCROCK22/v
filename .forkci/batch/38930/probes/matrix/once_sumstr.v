module main


fn case_once_sumstr(round int) {
	v := Value('s${round}')
	cb := fn [v] () int {
		return (v as string).len
	}
	check(cb() == 2, 1)
}
