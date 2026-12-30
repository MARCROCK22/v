module main


fn case_y_mixed(round int) {
	a := 'a${round}'
	b := 'b${round}'.to_owned()
	cb := fn [a, b] () int {
		return a.len + b.len
	}
	check(cb() == 4, 1)
	check(a == 'a${round}', 1)
}
